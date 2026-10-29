-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

local Class = require("praxis.lang.Class")
local Object = require("praxis.lang.Object")

---An IP address as its textual form, without brackets for IPv6.
---@class praxis.net.IpAddr : praxis.lang.Object
---@field address string
---@overload fun(address: string): praxis.net.IpAddr
local IpAddr = Class("praxis.net.IpAddr", Object)

---Creates an IP address, validating the address string.
---@param address string textual address, without brackets for IPv6
function IpAddr:__init(address)
  Object.__init(self)
  if type(address) ~= "string" then
    local emsg = string.format("address must be a string but received %s", type(address))
    self:get_log():error(emsg)
    error(emsg)
  end
  self.address = address
end

---Returns "v4" or "v6" based on whether the address contains a colon.
---@return "v4"|"v6"
function IpAddr:version()
  return self.address:find(":", 1, true) and "v6" or "v4"
end

---Returns whether the address is IPv4.
---@return boolean
function IpAddr:is_v4()
  return self:version() == "v4"
end

---Returns whether the address is IPv6.
---@return boolean
function IpAddr:is_v6()
  return self:version() == "v6"
end

return IpAddr
