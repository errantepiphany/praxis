-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

local Class = require("praxis.lang.Class")
local Object = require("praxis.lang.Object")

---The context a TCP filter hook receives.
---
---Each hook call gets a fresh instance, so edits a script makes to it are
---discarded after the hook returns.
---@class praxis.filter.tcp.TcpFilterContext : praxis.lang.Object
---@field remote_addr string
---@field local_addr string
---@field sni? string
---@field upstream_addr? string
---@field lb_selection? praxis.filter.tcp.TcpLoadSelection
---@field cluster? string
---@field connect_time number fractional Unix-epoch seconds
---@field bytes_in integer
---@field bytes_out integer
---@overload fun(fields?: praxis.filter.tcp.TcpFilterContext.Init): praxis.filter.tcp.TcpFilterContext
local TcpFilterContext = Class("praxis.filter.tcp.TcpFilterContext", Object)

---Fields accepted by the `TcpFilterContext` constructor.
---@class praxis.filter.tcp.TcpFilterContext.Init
---@field remote_addr? string
---@field local_addr? string
---@field sni? string
---@field upstream_addr? string
---@field lb_selection? praxis.filter.tcp.TcpLoadSelection
---@field cluster? string
---@field connect_time? number
---@field bytes_in? integer
---@field bytes_out? integer

---Creates a TCP filter context, filling in empty addresses and zero counters.
---@param fields? praxis.filter.tcp.TcpFilterContext.Init
function TcpFilterContext:__init(fields)
  Object.__init(self)
  fields = fields or {}
  self.remote_addr = fields.remote_addr or ""
  self.local_addr = fields.local_addr or ""
  self.sni = fields.sni
  self.upstream_addr = fields.upstream_addr
  self.lb_selection = fields.lb_selection
  self.cluster = fields.cluster
  self.connect_time = fields.connect_time or 0
  self.bytes_in = fields.bytes_in or 0
  self.bytes_out = fields.bytes_out or 0
end

return TcpFilterContext
