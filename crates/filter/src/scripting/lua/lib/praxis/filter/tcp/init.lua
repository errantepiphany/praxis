-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

---The `praxis.filter.tcp` module: TCP filter types and the registry a script
---uses to register its filter.
---@class praxis.filter.tcp
---@field TcpFilter praxis.filter.tcp.TcpFilter
---@field TcpFilterContext praxis.filter.tcp.TcpFilterContext
---@field TcpLoadSelection praxis.filter.tcp.TcpLoadSelection
---@field _filter? praxis.filter.tcp.TcpFilter
local tcp = {}

tcp.TcpFilter = require("praxis.filter.tcp.TcpFilter") --[[@as praxis.filter.tcp.TcpFilter]]
tcp.TcpFilterContext = require("praxis.filter.tcp.TcpFilterContext") --[[@as praxis.filter.tcp.TcpFilterContext]]
tcp.TcpLoadSelection = require("praxis.filter.tcp.TcpLoadSelection") --[[@as praxis.filter.tcp.TcpLoadSelection]]

---Registers `filter` as the filter whose hooks the pipeline calls.
---
---Passing nil unregisters the filter; the pipeline then behaves as an empty
---filter.
---@param filter? praxis.filter.tcp.TcpFilter
tcp.set = function(filter)
  tcp._filter = filter
end

-- Set a default TCP filter.
tcp.set(tcp.TcpFilter())

---Returns the registered filter.
---@return praxis.filter.tcp.TcpFilter
tcp.get = function()
  return tcp._filter
end

return tcp
