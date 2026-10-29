-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

local Class = require("praxis.lang.Class")
local Object = require("praxis.lang.Object")

---The response head passed to an HTTP filter hook; nil before a response
---exists.
---@class praxis.filter.http.Response : praxis.lang.Object
---@field headers praxis.filter.http.HeaderMap
---@field status integer
---@overload fun(headers?: praxis.filter.http.HeaderMap, status?: integer): praxis.filter.http.Response
local Response = Class("praxis.filter.http.Response", Object)

---Creates a response handle.
---@param headers praxis.filter.http.HeaderMap response headers
---@param status integer response status code
function Response:__init(headers, status)
  Object.__init(self)
  self.headers = headers
  self.status = status
end

return Response
