-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

---The `praxis.filter.http` module: HTTP filter types and the registry a script
---uses to register its filter.
---@class praxis.filter.http
---@field BodyAccess praxis.filter.http.BodyAccess
---@field BodyMode praxis.filter.http.BodyMode
---@field HeaderMap praxis.filter.http.HeaderMap
---@field HttpFilter praxis.filter.http.HttpFilter
---@field HttpFilterContext praxis.filter.http.HttpFilterContext
---@field Request praxis.filter.http.Request
---@field Response praxis.filter.http.Response
---@field _filter? praxis.filter.http.HttpFilter
local http = {}

http.BodyAccess = require("praxis.filter.http.BodyAccess") --[[@as praxis.filter.http.BodyAccess]]
http.BodyMode = require("praxis.filter.http.BodyMode") --[[@as praxis.filter.http.BodyMode]]
http.HeaderMap = require("praxis.filter.http.HeaderMap") --[[@as praxis.filter.http.HeaderMap]]
http.HttpFilter = require("praxis.filter.http.HttpFilter") --[[@as praxis.filter.http.HttpFilter]]
http.HttpFilterContext = require("praxis.filter.http.HttpFilterContext") --[[@as praxis.filter.http.HttpFilterContext]]
http.Request = require("praxis.filter.http.Request") --[[@as praxis.filter.http.Request]]
http.Response = require("praxis.filter.http.Response") --[[@as praxis.filter.http.Response]]

---Registers `filter` as the filter whose hooks the pipeline calls.
---
---Passing nil unregisters the filter; the pipeline then behaves as an empty
---filter.
---@param filter? praxis.filter.http.HttpFilter
http.set = function(filter)
  http._filter = filter
end

-- Set a default HTTP filter.
http.set(http.HttpFilter())

---Returns the registered filter.
---@return praxis.filter.http.HttpFilter
http.get = function()
  return http._filter
end

return http
