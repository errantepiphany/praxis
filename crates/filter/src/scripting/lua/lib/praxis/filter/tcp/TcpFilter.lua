-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

local Class = require("praxis.lang.Class")
local FilterAction = require("praxis.filter.FilterAction")
local Object = require("praxis.lang.Object")

---The base TCP filter. Scripts register a subclass or set hook functions
---directly on the instance returned by `praxis.filter.tcp.get()`.
---
---Both hooks default to `continue`.
---@class praxis.filter.tcp.TcpFilter : praxis.lang.Object
---@overload fun(): praxis.filter.tcp.TcpFilter
local TcpFilter = Class("praxis.filter.tcp.TcpFilter", Object)

---Creates a TCP filter with the default hook implementations.
function TcpFilter:__init()
  Object.__init(self)
end

---Called when a downstream client connects.
---@param ctx praxis.filter.tcp.TcpFilterContext
---@return praxis.filter.FilterAction
function TcpFilter:on_connect(ctx) ---@diagnostic disable-line: unused-local
  self:get_log():trace("default on_connect returning continue")
  return FilterAction.continue()
end

---Called when a downstream client disconnects. The returned action is
---ignored.
---@param ctx praxis.filter.tcp.TcpFilterContext
---@return praxis.filter.FilterAction
function TcpFilter:on_disconnect(ctx) ---@diagnostic disable-line: unused-local
  self:get_log():trace("default on_disconnect returning continue")
  return FilterAction.continue()
end

return TcpFilter
