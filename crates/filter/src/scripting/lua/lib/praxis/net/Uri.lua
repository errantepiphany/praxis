-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

local Class = require("praxis.lang.Class")
local Object = require("praxis.lang.Object")

---The request URI split into its parts.
---
---`host` keeps an IPv6 literal's brackets and `port` is nil when the
---authority names none.
---@class praxis.net.Uri : praxis.lang.Object
---@field scheme? string
---@field host? string
---@field port? integer
---@field path? string
---@field query? string
---@overload fun(scheme?: string, host?: string, port?: integer, path?: string, query?: string): praxis.net.Uri
local Uri = Class("praxis.net.Uri", Object)

---Creates a URI.
---@param scheme? string URI scheme
---@param host? string authority host, keeping an IPv6 literal's brackets
---@param port? integer authority port; nil when the authority names none
---@param path? string URI path
---@param query? string URI query, without the leading `?`
function Uri:__init(scheme, host, port, path, query)
  Object.__init(self)
  self.scheme = scheme
  self.host = host
  self.port = port
  self.path = path
  self.query = query
end

---Decodes percent-encoding and `+` in one query component.
---@param input string encoded component
---@return string
local function decode_component(input)
  return (input:gsub("%+", " "):gsub("%%(%x%x)", function(hex)
    return string.char(tonumber(hex, 16))
  end))
end

---Returns the query parsed into decoded names mapped to one-based value lists.
---
---Repeated names collect every value in order. Returns an empty table when the
---URI has no query.
---@return table<string, string[]>
function Uri:query_values()
  local values = {}
  if self.query == nil then
    return values
  end
  for pair in self.query:gmatch("[^&]+") do
    local name, value = pair:match("^([^=]*)=(.*)$")
    if name == nil then
      name = pair
      value = ""
    end
    local decoded_name = decode_component(name)
    local list = values[decoded_name]
    if list == nil then
      list = {}
      values[decoded_name] = list
    end
    list[#list + 1] = decode_component(value)
  end
  return values
end

return Uri
