-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

local Class = require("praxis.lang.Class")
local Object = require("praxis.lang.Object")

---The load-balancer selection made for a TCP connection.
---@class praxis.filter.tcp.TcpLoadSelection : praxis.lang.Object
---@field cluster? string
---@field endpoint? string
---@overload fun(cluster?: string, endpoint?: string): praxis.filter.tcp.TcpLoadSelection
local TcpLoadSelection = Class("praxis.filter.tcp.TcpLoadSelection", Object)

---Creates a load-balancer selection.
---@param cluster? string selected cluster
---@param endpoint? string selected endpoint
function TcpLoadSelection:__init(cluster, endpoint)
  Object.__init(self)
  self.cluster = cluster
  self.endpoint = endpoint
end

return TcpLoadSelection
