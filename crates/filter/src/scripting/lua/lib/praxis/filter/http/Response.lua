-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

local Class = require("praxis.lang.Class")
local Object = require("praxis.lang.Object")

---The response head passed to an HTTP filter hook; nil before a response
---exists.
---@class praxis.filter.http.Response : praxis.lang.Object
---@field headers? praxis.filter.http.HeaderMap
---@field status? integer
---@overload fun(fields?: praxis.filter.http.Response.Init): praxis.filter.http.Response
local Response = Class("praxis.filter.http.Response", Object)

---Fields accepted by the `Response` constructor.
---@class praxis.filter.http.Response.Init
---@field headers? praxis.filter.http.HeaderMap
---@field status? integer

---Creates a response handle from a fields table.
---@param fields? praxis.filter.http.Response.Init
function Response:__init(fields)
  Object.__init(self)
  fields = fields or {}
  self.headers = fields.headers
  self.status = fields.status
end

return Response
