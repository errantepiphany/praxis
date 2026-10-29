-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

local log = praxis.log.Log("udp.lua")
log:info("Lua UDP example (loaded from source_files)")

local filter = praxis.filter.udp.get()

function filter:on_select(ctx)
  log:info(
    "on_select -> local: %s, remote: %s, upstream: %s, cluster: %s",
    log:inspect(ctx["local"], 2), -- local is a lua keyword
    log:inspect(ctx.remote, 2),
    ctx.upstream, -- here, upstream is a string
    ctx.cluster
  )
end

function filter:on_close(event)
  log:info(
    "on_close -> local: %s, remote: %s, upstream: %s, cluster: %s, packets_up: %s, packets_down: %s, bytes_up: %s, bytes_down: %s",
    log:inspect(event["local"], 2), -- local is a lua keyword
    log:inspect(event.remote, 2),
    log:inspect(event.upstream, 2), -- here, upstream is a SocketAddr
    event.cluster,
    event.packets_up,
    event.packets_down,
    event.bytes_up,
    event.bytes_down
  )
end
