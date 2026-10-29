// SPDX-License-Identifier: Apache-2.0
// Copyright (c) 2026 Praxis Contributors

//! [`LuaUdpFilter`] implementation and [`UdpFilter`] trait impl.
//!
//! Gated behind the experimental `scripting` and `udp-proxy` cargo features.

use std::{net::SocketAddr, path::PathBuf};

use mlua::{Lua, ObjectLike as _, Table};
use serde::Deserialize;
use tracing::warn;

use super::{
    LOG_TARGET,
    util::{self, lua_integer},
};
use crate::{
    factory::parse_filter_config,
    filter::FilterError,
    udp_filter::{UdpCloseEvent, UdpFilter, UdpFilterContext},
};

/// The filter's name, used in both config lookup and `UdpFilter::name`.
const LUA_UDP: &str = "lua_udp";

/// Deserialized YAML config for the Lua UDP filter.
///
/// At least one of `source_code` and `source_files` is required. The files run
/// in the configured order, then the inline code runs last. A relative
/// `source_files` path resolves against the process's working directory.
///
/// ```yaml
/// filter: lua_udp
/// source_code: <lua source code>
/// source_files:
///   - <path to a lua source file>
///   - <path to another lua source file>
/// ```
#[derive(Debug, Deserialize)]
#[serde(deny_unknown_fields)]
struct LuaUdpConfig {
    /// Inline Lua source code to evaluate after `source_files`.
    source_code: Option<String>,
    /// Paths to Lua source files to evaluate in order before `source_code`.
    #[serde(default)]
    source_files: Vec<PathBuf>,
}

/// Experimental Lua UDP filter (requires the `scripting` and `udp-proxy`
/// cargo features; intended for development and testing only).
///
/// Runs the configured script once, when the filter is built, then calls the
/// registered filter's `on_select` and `on_close` hooks. Each hook receives a
/// fresh `praxis.filter.udp.UdpFilterContext` or
/// `praxis.filter.udp.UdpCloseEvent`, so edits the script makes to it are
/// discarded. Neither hook returns a value: a Lua error in `on_select` fails
/// selection and discards the datagram, while an error in `on_close` is
/// logged. Scripts log via `praxis.log` and pretty-print values via
/// `praxis.lang.inspect`.
pub struct LuaUdpFilter {
    /// The Lua state the script ran in; owns the `filter` table.
    lua: Lua,
    /// The filter table `praxis.filter.udp.get()` returned after the script
    /// ran; hook lookups go through it and its metatable.
    filter: Table,
}

impl LuaUdpFilter {
    /// Builds the filter from parsed config: creates the Lua state, loads the
    /// embedded Lua library (`ext.*` and `praxis.*`), wires `praxis.log` into
    /// the Rust tracing macros, exposes `praxis` as a global, runs the script,
    /// and stores the table `praxis.filter.udp.get()` returns for later hook
    /// lookups.
    ///
    /// # Errors
    ///
    /// Returns [`FilterError`] if the config is invalid, API setup fails, the
    /// script fails to run, or `praxis.filter.udp` is missing or not a table.
    pub fn from_config(config: &serde_yaml::Value) -> Result<Box<dyn UdpFilter>, FilterError> {
        let config: LuaUdpConfig = parse_filter_config(LUA_UDP, config)?;
        let lua = util::build_lua(LUA_UDP, config.source_code.as_deref(), &config.source_files)?;
        let filter = util::get_registered_filter(&lua, "praxis.filter.udp")?;
        Ok(Box::new(Self { lua, filter }))
    }

    /// Builds a `praxis.filter.udp.UdpCloseEvent` and calls the script's
    /// `on_close` hook with it.
    ///
    /// # Errors
    ///
    /// Returns [`FilterError`] if looking up the hook, building the event, or
    /// calling the hook fails.
    fn call_on_close(&self, event: &UdpCloseEvent<'_>) -> Result<(), FilterError> {
        if !util::has_hook(&self.filter, "on_close")? {
            return Ok(());
        }
        let event = build_close_event(&self.lua, event)?;
        self.filter.call_method::<()>("on_close", event)?;
        Ok(())
    }
}

impl UdpFilter for LuaUdpFilter {
    /// Returns `"lua_udp"`.
    fn name(&self) -> &'static str {
        LUA_UDP
    }

    /// Calls the script's `on_close` hook with the close event. The trait
    /// returns nothing, so Lua failures are logged instead of propagated.
    fn on_close(&self, event: &UdpCloseEvent<'_>) {
        if let Err(error) = self.call_on_close(event) {
            warn!(target: LOG_TARGET, "{error}");
        }
    }

    /// Calls the script's `on_select` hook with the selection context.
    ///
    /// When the script's filter does not define `on_select`, the Lua objects
    /// are not built and selection continues.
    ///
    /// # Errors
    ///
    /// Returns [`FilterError`] if looking up the hook, building the context,
    /// or calling the hook fails. The pipeline then discards the datagram.
    fn on_select(&self, ctx: &mut UdpFilterContext<'_>) -> Result<(), FilterError> {
        if !util::has_hook(&self.filter, "on_select")? {
            return Ok(());
        }
        let context = build_udp_context(&self.lua, ctx)?;
        self.filter.call_method::<()>("on_select", context)?;
        Ok(())
    }
}

/// Builds a `praxis.net.SocketAddr` from a socket address.
///
/// # Errors
///
/// Returns [`mlua::Error`] if the constructor call fails.
fn build_socket_addr(lua: &Lua, addr: SocketAddr) -> mlua::Result<Table> {
    let init = util::require_module(lua, "praxis.net.SocketAddr")?;
    init.call((addr.ip().to_string(), i64::from(addr.port())))
}

/// Builds a `praxis.filter.udp.UdpFilterContext` from the selection context.
///
/// # Errors
///
/// Returns [`mlua::Error`] if constructing any field or the context fails.
pub(super) fn build_udp_context(lua: &Lua, ctx: &UdpFilterContext<'_>) -> mlua::Result<Table> {
    let fields = lua.create_table()?;
    fields.set("cluster", ctx.cluster)?;
    fields.set("local", build_socket_addr(lua, ctx.local)?)?;
    fields.set("remote", build_socket_addr(lua, ctx.remote)?)?;
    fields.set("upstream", ctx.upstream.as_deref())?;
    let init = util::require_module(lua, "praxis.filter.udp.UdpFilterContext")?;
    init.call(fields)
}

/// Builds a `praxis.filter.udp.UdpCloseEvent` from the close event.
///
/// # Errors
///
/// Returns [`mlua::Error`] if constructing any field or the event fails.
pub(super) fn build_close_event(lua: &Lua, event: &UdpCloseEvent<'_>) -> mlua::Result<Table> {
    let fields = lua.create_table()?;
    fields.set("bytes_down", lua_integer(event.bytes_down))?;
    fields.set("bytes_up", lua_integer(event.bytes_up))?;
    fields.set("cluster", event.cluster)?;
    fields.set("local", build_socket_addr(lua, event.local)?)?;
    fields.set("packets_down", lua_integer(event.packets_down))?;
    fields.set("packets_up", lua_integer(event.packets_up))?;
    fields.set("remote", build_socket_addr(lua, event.remote)?)?;
    fields.set("upstream", build_socket_addr(lua, event.upstream)?)?;
    let init = util::require_module(lua, "praxis.filter.udp.UdpCloseEvent")?;
    init.call(fields)
}
