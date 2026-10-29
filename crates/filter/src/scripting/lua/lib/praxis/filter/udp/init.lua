-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

---The `praxis.filter.udp` module: UDP filter types and the registry a script
---uses to register its filter.
---@class praxis.filter.udp
---@field UdpCloseEvent praxis.filter.udp.UdpCloseEvent
---@field UdpFilter praxis.filter.udp.UdpFilter
---@field UdpFilterContext praxis.filter.udp.UdpFilterContext
---@field _filter? praxis.filter.udp.UdpFilter
local udp = {}

udp.UdpCloseEvent = require("praxis.filter.udp.UdpCloseEvent") --[[@as praxis.filter.udp.UdpCloseEvent]]
udp.UdpFilter = require("praxis.filter.udp.UdpFilter") --[[@as praxis.filter.udp.UdpFilter]]
udp.UdpFilterContext = require("praxis.filter.udp.UdpFilterContext") --[[@as praxis.filter.udp.UdpFilterContext]]

---Registers `filter` as the filter whose hooks the pipeline calls.
---
---Passing nil unregisters the filter; the pipeline then behaves as an empty
---filter.
---@param filter? praxis.filter.udp.UdpFilter
udp.set = function(filter)
  udp._filter = filter
end

-- Set a default UDP filter.
udp.set(udp.UdpFilter())

---Returns the registered filter.
---@return praxis.filter.udp.UdpFilter
udp.get = function()
  return udp._filter
end

return udp
