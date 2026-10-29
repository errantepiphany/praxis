-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

local Class = require("praxis.lang.Class")
local Object = require("praxis.lang.Object")

---The load-balancer selection made for a TCP connection.
---@class praxis.filter.tcp.TcpLoadSelection : praxis.lang.Object
---@field cluster? string
---@field endpoint? string
---@overload fun(fields?: praxis.filter.tcp.TcpLoadSelection.Init): praxis.filter.tcp.TcpLoadSelection
local TcpLoadSelection = Class("praxis.filter.tcp.TcpLoadSelection", Object)

---Fields accepted by the `TcpLoadSelection` constructor.
---@class praxis.filter.tcp.TcpLoadSelection.Init
---@field cluster? string
---@field endpoint? string

---Creates a load-balancer selection from a fields table.
---@param fields? praxis.filter.tcp.TcpLoadSelection.Init
function TcpLoadSelection:__init(fields)
  Object.__init(self)
  fields = fields or {}
  self.cluster = fields.cluster
  self.endpoint = fields.endpoint
end

return TcpLoadSelection
