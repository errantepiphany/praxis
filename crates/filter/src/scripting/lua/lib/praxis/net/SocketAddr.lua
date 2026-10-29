-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

local Class = require("praxis.lang.Class")
local IpAddr = require("praxis.net.IpAddr")
local Object = require("praxis.lang.Object")

---A socket address: an IP address and a port.
---@class praxis.net.SocketAddr : praxis.lang.Object
---@field address praxis.net.IpAddr
---@field port integer
---@overload fun(address: string|praxis.net.IpAddr, port: integer): praxis.net.SocketAddr
local SocketAddr = Class("praxis.net.SocketAddr", Object)

---Creates a socket address. A string address is wrapped in an `IpAddr`.
---@param address string|praxis.net.IpAddr textual address, or an existing `IpAddr`
---@param port integer port number
function SocketAddr:__init(address, port)
  Object.__init(self)
  if type(address) == "string" then
    address = IpAddr(address)
  end
  self.address = address
  self.port = port
end

return SocketAddr
