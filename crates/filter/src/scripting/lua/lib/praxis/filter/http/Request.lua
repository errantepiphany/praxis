-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

local Class = require("praxis.lang.Class")
local Object = require("praxis.lang.Object")

---The request head passed to an HTTP filter hook.
---@class praxis.filter.http.Request : praxis.lang.Object
---@field headers? praxis.filter.http.HeaderMap
---@field method? string
---@field uri? praxis.net.Uri
---@overload fun(fields?: praxis.filter.http.Request.Init): praxis.filter.http.Request
local Request = Class("praxis.filter.http.Request", Object)

---Fields accepted by the `Request` constructor.
---@class praxis.filter.http.Request.Init
---@field headers? praxis.filter.http.HeaderMap
---@field method? string
---@field uri? praxis.net.Uri

---Creates a request handle from a fields table.
---@param fields? praxis.filter.http.Request.Init
function Request:__init(fields)
  Object.__init(self)
  fields = fields or {}
  self.headers = fields.headers
  self.method = fields.method
  self.uri = fields.uri
end

return Request
