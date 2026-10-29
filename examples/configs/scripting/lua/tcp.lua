-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

local log = praxis.log.Log("tcp.lua")
log:info("Lua TCP example (loaded from source_files)")

local continue = praxis.filter.FilterAction.continue()

local filter = praxis.filter.tcp.get()

function filter:on_connect(ctx)
  log:info(
    "on_connect -> remote: %s, local: %s, sni: %s, upstream: %s, cluster: %s, connect_time: %s",
    ctx.remote_addr,
    ctx.local_addr,
    ctx.sni,
    ctx.upstream_addr,
    ctx.cluster,
    ctx.connect_time
  )
  return continue
end

function filter:on_disconnect(ctx)
  log:info("on_disconnect -> remote: %s, bytes_in: %s, bytes_out: %s", ctx.remote_addr, ctx.bytes_in, ctx.bytes_out)
  return continue
end
