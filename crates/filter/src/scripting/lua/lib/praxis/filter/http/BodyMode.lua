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
---@overload fun(fields?: praxis.filter.http.BodyMode.Init): praxis.filter.http.BodyMode
local BodyMode = Class("praxis.filter.http.BodyMode", Object)

---Fields accepted by the `BodyMode` constructor.
---@class praxis.filter.http.BodyMode.Init
---@field kind? string
---@field max_bytes? integer

BodyMode.STREAM = "stream"

BodyMode.STREAM_BUFFER = "stream_buffer"

BodyMode.SIZE_LIMIT = "size_limit"

---Creates a body mode from a fields table, validating `max_bytes`.
---
---Prefer the static constructors.
---@param fields? praxis.filter.http.BodyMode.Init
function BodyMode:__init(fields)
  Object.__init(self)
  fields = fields or {}
  local kind = fields.kind
  local max_bytes = fields.max_bytes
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
  return BodyMode({ kind = BodyMode.STREAM })
end

---Streams body chunks while buffering up to `max_bytes` bytes.
---@param max_bytes? integer non-negative buffer limit; unlimited when omitted
---@return praxis.filter.http.BodyMode
function BodyMode.stream_buffer(max_bytes)
  return BodyMode({ kind = BodyMode.STREAM_BUFFER, max_bytes = max_bytes })
end

---Streams body chunks after enforcing a `max_bytes` size limit.
---@param max_bytes integer non-negative size limit
---@return praxis.filter.http.BodyMode
function BodyMode.size_limit(max_bytes)
  return BodyMode({ kind = BodyMode.SIZE_LIMIT, max_bytes = max_bytes })
end

return BodyMode
