-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

local Class = require("praxis.lang.Class")
local Object = require("praxis.lang.Object")

---The request head passed to an HTTP filter hook.
---@class praxis.filter.http.Request : praxis.lang.Object
---@field headers praxis.filter.http.HeaderMap
---@field method string
---@field uri praxis.net.Uri
---@overload fun(headers?: praxis.filter.http.HeaderMap, method?: string, uri?: praxis.net.Uri): praxis.filter.http.Request
local Request = Class("praxis.filter.http.Request", Object)

---Creates a request handle.
---@param headers praxis.filter.http.HeaderMap request headers
---@param method string request method
---@param uri praxis.net.Uri request URI
function Request:__init(headers, method, uri)
  Object.__init(self)
  self.headers = headers
  self.method = method
  self.uri = uri
end

return Request
