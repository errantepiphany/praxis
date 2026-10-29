-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

local log = praxis.log.Log("http.lua")
log:info("Lua HTTP example (loaded from source_files)")

local read_only = praxis.filter.http.BodyAccess.read_only()
local stream_buffer = praxis.filter.http.BodyMode.stream_buffer()
local continue = praxis.filter.FilterAction.continue()

local filter = praxis.filter.http.get()

function filter:request_body_access()
  return read_only
end

function filter:request_body_mode()
  return stream_buffer
end

function filter:on_request(ctx)
  local request = ctx.request
  local uri = request.uri
  log:info(
    "on_request -> method: %s, uri[scheme: %s, host: %s, port: %s, path: %s, query: %s, query values: %s], cluster: %s, client addr: %s",
    request.method,
    uri.scheme,
    uri.host,
    uri.port,
    uri.path,
    uri.query,
    praxis.log.inspect(uri:query_values()),
    ctx.cluster,
    ctx.client_addr and ctx.client_addr.address or nil
  )
  return continue
end

function filter:on_request_body(ctx, body, end_of_stream)
  log:info(
    "on_request_body -> end_of_stream: %s, body length: %s, buffered length: %s, request bytes: %s",
    end_of_stream,
    body:len(),
    ctx.buffered_request_body:len(),
    ctx.request_body_bytes
  )
  return continue
end

function filter:response_body_access()
  return read_only
end

function filter:response_body_mode()
  return stream_buffer
end

function filter:on_response(ctx)
  local response = ctx.response
  log:info("on_response -> response status: %s", response.status)
  return continue
end

function filter:on_response_body(ctx, body, end_of_stream)
  log:info(
    "on_response_body -> end_of_stream: %s, body length: %s, response bytes: %s",
    end_of_stream,
    body:len(),
    ctx.response_body_bytes
  )
  -- if end_of_stream then print(body:data()) end
  return continue
end
