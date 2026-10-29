-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

local Class = require("praxis.lang.Class")
local Object = require("praxis.lang.Object")

---Declares how a filter wants the request or response body delivered.
---
---`stream` passes chunks as they arrive, `stream_buffer` buffers up to an
---optional byte limit, and `size_limit` requires a byte limit. Build one with
---`stream`, `stream_buffer`, or `size_limit`.
---@class praxis.filter.http.BodyMode : praxis.lang.Object
---@field kind? string
---@field max_bytes? integer
---@field STREAM "stream"
---@field STREAM_BUFFER "stream_buffer"
---@field SIZE_LIMIT "size_limit"
---@overload fun(kind?: string, max_bytes?: integer): praxis.filter.http.BodyMode
local BodyMode = Class("praxis.filter.http.BodyMode", Object)

BodyMode.STREAM = "stream"

BodyMode.STREAM_BUFFER = "stream_buffer"

BodyMode.SIZE_LIMIT = "size_limit"

---Creates a body mode, validating `max_bytes`.
---
---Prefer the static constructors.
---@param kind? "stream"|"stream_buffer"|"size_limit" body mode kind
---@param max_bytes? integer non-negative byte limit
function BodyMode:__init(kind, max_bytes)
  Object.__init(self)
  self.kind = kind
  if max_bytes ~= nil and (math.type(max_bytes) ~= "integer" or max_bytes < 0) then
    local emsg = string.format(
      "max_bytes must be a non-negative integer but received type: %s, math.type: %s",
      type(max_bytes),
      math.type(max_bytes)
    )
    self:get_log():error(emsg)
    error(emsg)
  end
  if kind == BodyMode.SIZE_LIMIT and max_bytes == nil then
    local emsg = string.format("size_limit requires a non-negative integer max_bytes")
    self:get_log():error(emsg)
    error(emsg)
  end
  self.max_bytes = max_bytes
end

---Streams body chunks without buffering them.
---@return praxis.filter.http.BodyMode
function BodyMode.stream()
  return BodyMode(BodyMode.STREAM)
end

---Streams body chunks while buffering up to `max_bytes` bytes.
---@param max_bytes? integer non-negative buffer limit; unlimited when omitted
---@return praxis.filter.http.BodyMode
function BodyMode.stream_buffer(max_bytes)
  return BodyMode(BodyMode.STREAM_BUFFER, max_bytes)
end

---Streams body chunks after enforcing a `max_bytes` size limit.
---@param max_bytes integer non-negative size limit
---@return praxis.filter.http.BodyMode
function BodyMode.size_limit(max_bytes)
  return BodyMode(BodyMode.SIZE_LIMIT, max_bytes)
end

return BodyMode
