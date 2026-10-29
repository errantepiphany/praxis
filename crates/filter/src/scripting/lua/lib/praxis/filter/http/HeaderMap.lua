-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

local Class = require("praxis.lang.Class")
local Object = require("praxis.lang.Object")

---A read-only view of an HTTP header map.
---
---Header names are case-insensitive. A header that appears once is stored as
---a string; a header that repeats is stored as a one-based list of strings.
---@class praxis.filter.http.HeaderMap : praxis.lang.Object
---@field headers table<string, string|string[]>
---@overload fun(fields?: praxis.filter.http.HeaderMap.Init): praxis.filter.http.HeaderMap
local HeaderMap = Class("praxis.filter.http.HeaderMap", Object)

---Fields accepted by the `HeaderMap` constructor.
---@class praxis.filter.http.HeaderMap.Init
---@field headers? table<string, string|string[]>

---Creates a header map from a fields table.
---@param fields? praxis.filter.http.HeaderMap.Init
function HeaderMap:__init(fields)
  Object.__init(self)
  fields = fields or {}
  self.headers = fields.headers or {}
end

---Returns the value of header `name`, or nil when it is absent.
---
---A repeated header returns its one-based list of values.
---@param name string case-insensitive header name
---@return string|string[]|nil
function HeaderMap:get(name)
  if type(name) ~= "string" then
    return nil
  end
  return self.headers[string.lower(name)]
end

---Returns every value of header `name` as a one-based list.
---@param name string case-insensitive header name
---@return string[]
function HeaderMap:get_all(name)
  local value = self:get(name)
  if value == nil then
    return {}
  end
  if type(value) == "table" then
    return value
  end
  return { value }
end

---Returns whether header `name` is present.
---@param name string case-insensitive header name
---@return boolean
function HeaderMap:contains(name)
  return self:get(name) ~= nil
end

return HeaderMap
