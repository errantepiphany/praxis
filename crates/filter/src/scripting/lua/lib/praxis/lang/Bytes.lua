-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

local Class = require("praxis.lang.Class")
local Object = require("praxis.lang.Object")

---A byte string wrapper passed to body hooks.
---
---`data` is nil when there is no body; an empty body is `""`.
---@class praxis.lang.Bytes : praxis.lang.Object
---@field data? string
---@overload fun(fields?: praxis.lang.Bytes.Init): praxis.lang.Bytes
local Bytes = Class("praxis.lang.Bytes", Object)

---Fields accepted by the `Bytes` constructor.
---@class praxis.lang.Bytes.Init
---@field data? string

---Creates a byte string from a fields table.
---@param fields? praxis.lang.Bytes.Init
function Bytes:__init(fields)
  Object.__init(self)
  fields = fields or {}
  self.data = fields.data
end

---Returns whether the data is nil or empty.
---@return boolean
function Bytes:is_empty()
  return self.data == nil or self.data == ""
end

---Returns whether the data is nil.
---@return boolean
function Bytes:is_nil()
  return self.data == nil
end

---Returns whether the data is valid UTF-8.
---@return boolean
function Bytes:is_utf8()
  if self.data == nil then
    return false
  end
  return utf8.len(self.data) ~= nil
end

---Returns the UTF-8 character count, or -1 when the data is nil or invalid
---UTF-8.
---@return integer
function Bytes:utf8_len()
  if self.data == nil then
    return -1
  end
  return utf8.len(self.data) or -1
end

---Returns the byte length, or -1 when the data is nil.
---@return integer
function Bytes:len()
  if self.data == nil then
    return -1
  end
  return #self.data
end

return Bytes
