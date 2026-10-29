-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

local Class = require("praxis.lang.Class")
local Object = require("praxis.lang.Object")

---The base UDP filter. Scripts register a subclass or set hook functions
---directly on the instance returned by `praxis.filter.udp.get()`.
---
---Neither hook returns a value. Raising a Lua error in `on_select` discards
---the datagram; an error in `on_close` is logged.
---@class praxis.filter.udp.UdpFilter : praxis.lang.Object
---@overload fun(): praxis.filter.udp.UdpFilter
local UdpFilter = Class("praxis.filter.udp.UdpFilter", Object)

---Creates a UDP filter with the default hook implementations.
function UdpFilter:__init()
  Object.__init(self)
end

---Called when an upstream association closes.
---@param event praxis.filter.udp.UdpCloseEvent
function UdpFilter:on_close(event) ---@diagnostic disable-line: unused-local
  self:get_log():trace("default on_close")
end

---Called before an upstream is selected for a datagram.
---@param ctx praxis.filter.udp.UdpFilterContext
function UdpFilter:on_select(ctx) ---@diagnostic disable-line: unused-local
  self:get_log():trace("default on_select")
end

return UdpFilter
