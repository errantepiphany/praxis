// SPDX-License-Identifier: Apache-2.0
// Copyright (c) 2026 Praxis Contributors

//! Lua HTTP, TCP, and UDP filters.

/// Log target for events emitted by Lua scripts.
///
/// Expands to this module's path (`praxis_filter::scripting::lua`).
/// See [`util::wire_logging`] for the handlers that emit to it.
const LOG_TARGET: &str = module_path!();

mod http_filter;
mod tcp_filter;
#[cfg(feature = "udp-proxy")]
mod udp_filter;
mod util;

#[cfg(test)]
#[expect(clippy::allow_attributes, reason = "blanket test suppressions")]
#[allow(
    clippy::unwrap_used,
    clippy::expect_used,
    clippy::indexing_slicing,
    clippy::panic,
    reason = "tests"
)]
mod tests;

#[cfg(feature = "udp-proxy")]
pub use self::udp_filter::LuaUdpFilter;
pub use self::{http_filter::LuaHttpFilter, tcp_filter::LuaTcpFilter};
