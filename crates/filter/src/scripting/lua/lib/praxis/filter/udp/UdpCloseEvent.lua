-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

local Class = require("praxis.lang.Class")
local Object = require("praxis.lang.Object")

---The event a UDP filter's `on_close` hook receives when an upstream
---association closes.
---
---Each hook call gets a fresh instance, so edits a script makes to it are
---discarded after the hook returns.
---@class praxis.filter.udp.UdpCloseEvent : praxis.lang.Object
---@field bytes_down integer
---@field bytes_up integer
---@field cluster? string
---@field local praxis.net.SocketAddr
---@field packets_down integer
---@field packets_up integer
---@field remote praxis.net.SocketAddr
---@field upstream praxis.net.SocketAddr
---@overload fun(fields?: praxis.filter.udp.UdpCloseEvent.Init): praxis.filter.udp.UdpCloseEvent
local UdpCloseEvent = Class("praxis.filter.udp.UdpCloseEvent", Object)

---Fields accepted by the `UdpCloseEvent` constructor.
---@class praxis.filter.udp.UdpCloseEvent.Init
---@field bytes_down? integer
---@field bytes_up? integer
---@field cluster? string
---@field local? praxis.net.SocketAddr
---@field packets_down? integer
---@field packets_up? integer
---@field remote? praxis.net.SocketAddr
---@field upstream? praxis.net.SocketAddr

---Creates a UDP close event, filling in zero counters.
---@param fields? praxis.filter.udp.UdpCloseEvent.Init
function UdpCloseEvent:__init(fields)
  Object.__init(self)
  fields = fields or {}
  self.bytes_down = fields.bytes_down or 0
  self.bytes_up = fields.bytes_up or 0
  self.cluster = fields.cluster
  self["local"] = fields["local"] -- local is a lua keyword
  self.packets_down = fields.packets_down or 0
  self.packets_up = fields.packets_up or 0
  self.remote = fields.remote
  self.upstream = fields.upstream
end

return UdpCloseEvent
