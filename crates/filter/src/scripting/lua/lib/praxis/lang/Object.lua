-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

local Class = require("praxis.lang.Class")
local Inspect = require("praxis.lang.Inspect")

---The root class for every Praxis value type.
---
---It supplies logging, class-name lookup, and table/string conversion.
---@class praxis.lang.Object
---@field __log? praxis.log.Log
---@overload fun(): praxis.lang.Object
local Object = Class("praxis.lang.Object")

-- It's always a good practice for subclasses to call their parent's init function
-- ParentClass.__init(self, <any args>)
---Initializes a new object. Subclasses call their parent's `__init` here.
function Object:__init() end

---Returns the object's class name.
---@return string
function Object:get_class_name()
  return Class.name(self) --[[@as string]]
end

---Returns the object's logger, creating it on first use.
---@return praxis.log.Log
function Object:get_log()
  if not self.__log then
    self.__log = require("praxis.log.Log")(self:get_class_name())
  end
  return self.__log
end

---Returns a plain table of the object's fields, dropping private fields,
---metatables, and functions.
---@param depth? integer recursion depth; unbounded when omitted
---@return table
function Object:to_table(depth)
  depth = depth or math.huge

  ---Collects a table's public fields into a new table.
  ---@param source any value to collect
  ---@param seen table<any, boolean> tables already on the current path
  ---@param remaining number recursion levels left
  ---@return table
  local function collect(source, seen, remaining)
    if type(source) ~= "table" or seen[source] or remaining < 0 then
      return {}
    end
    seen[source] = true

    local fields = {}

    for key, value in pairs(source) do
      local kind = type(value)
      local internal = key == Inspect.METATABLE or (type(key) == "string" and key:sub(1, 2) == "__")
      if not internal and kind ~= "function" then
        if kind ~= "table" then
          fields[key] = value
        elseif remaining > 0 then
          fields[key] = collect(value, seen, remaining - 1)
        else
          fields[key] = {}
        end
      end
    end

    seen[source] = nil
    return fields
  end

  return collect(self, {}, depth - 1)
end

---Returns the object formatted as `ClassName{fields}`.
---@param depth? integer field recursion depth, defaults to 1
---@return string
function Object:to_string(depth)
  local c = self:get_class_name()
  -- local p = string.format("%p", self)

  depth = depth or 1
  local t = self:to_table(depth)
  local i = Inspect.inspect(t, { indent = "", newline = "", depth = depth })
  i = i:gsub("{...}", "{…}")

  -- return string.format("%s@%s%s", c, p, i)
  return string.format("%s%s", c, i)
end

---Returns the `to_string` representation, so `tostring(object)` and `pring(object)` works.
---@return string
function Object:__tostring()
  return self:to_string()
end

return Object
