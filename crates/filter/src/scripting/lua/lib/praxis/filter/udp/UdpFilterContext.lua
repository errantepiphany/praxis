-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

local Class = require("praxis.lang.Class")
local Object = require("praxis.lang.Object")

---The context a UDP filter's `on_select` hook receives.
---
---Each hook call gets a fresh instance, so edits a script makes to it are
---discarded after the hook returns.
---@class praxis.filter.udp.UdpFilterContext : praxis.lang.Object
---@field cluster? string
---@field local praxis.net.SocketAddr
---@field remote praxis.net.SocketAddr
---@field upstream? string
---@overload fun(fields?: praxis.filter.udp.UdpFilterContext.Init): praxis.filter.udp.UdpFilterContext
local UdpFilterContext = Class("praxis.filter.udp.UdpFilterContext", Object)

---Fields accepted by the `UdpFilterContext` constructor.
---@class praxis.filter.udp.UdpFilterContext.Init
---@field cluster? string
---@field local? praxis.net.SocketAddr
---@field remote? praxis.net.SocketAddr
---@field upstream? string

---Creates a UDP filter context.
---@param fields? praxis.filter.udp.UdpFilterContext.Init
function UdpFilterContext:__init(fields)
  Object.__init(self)
  fields = fields or {}
  self.cluster = fields.cluster
  self["local"] = fields["local"] -- local is a lua keyword
  self.remote = fields.remote
  self.upstream = fields.upstream
end

return UdpFilterContext
