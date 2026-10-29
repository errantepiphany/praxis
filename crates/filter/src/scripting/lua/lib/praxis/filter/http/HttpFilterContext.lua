-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

local BodyMode = require("praxis.filter.http.BodyMode")
local Bytes = require("praxis.lang.Bytes")
local Class = require("praxis.lang.Class")
local Object = require("praxis.lang.Object")

---A `{ name, value }` header pair, one-based inside pair arrays.
---@alias praxis.filter.http.HeaderPair { [1]: string, [2]: string }

---The context an HTTP filter hook receives.
---
---Each hook call gets a fresh instance, so edits a script makes to it are
---discarded after the hook returns.
---@class praxis.filter.http.HttpFilterContext : praxis.lang.Object
---@field buffered_request_body praxis.lang.Bytes
---@field client_addr? praxis.net.IpAddr
---@field cluster? string
---@field extra_request_headers praxis.filter.http.HeaderPair[]
---@field request_headers_to_remove string[]
---@field request_headers_to_set praxis.filter.http.HeaderPair[]
---@field request_body_mode praxis.filter.http.BodyMode
---@field request_body_bytes integer
---@field request? praxis.filter.http.Request
---@field response_body_mode praxis.filter.http.BodyMode
---@field response_body_bytes integer
---@field response? praxis.filter.http.Response
---@overload fun(fields?: praxis.filter.http.HttpFilterContext.Init): praxis.filter.http.HttpFilterContext
local HttpFilterContext = Class("praxis.filter.http.HttpFilterContext", Object)

---Fields accepted by the `HttpFilterContext` constructor.
---@class praxis.filter.http.HttpFilterContext.Init
---@field buffered_request_body? praxis.lang.Bytes
---@field client_addr? praxis.net.IpAddr
---@field cluster? string
---@field extra_request_headers? praxis.filter.http.HeaderPair[]
---@field request_headers_to_remove? string[]
---@field request_headers_to_set? praxis.filter.http.HeaderPair[]
---@field request_body_mode? praxis.filter.http.BodyMode
---@field request_body_bytes? integer
---@field request? praxis.filter.http.Request
---@field response_body_mode? praxis.filter.http.BodyMode
---@field response_body_bytes? integer
---@field response? praxis.filter.http.Response

---Creates an HTTP filter context, filling in default body state.
---@param fields? praxis.filter.http.HttpFilterContext.Init
function HttpFilterContext:__init(fields)
  Object.__init(self)
  fields = fields or {}
  self.buffered_request_body = fields.buffered_request_body or Bytes({ data = "" })
  self.client_addr = fields.client_addr
  self.cluster = fields.cluster
  self.extra_request_headers = fields.extra_request_headers or {}
  self.request_headers_to_remove = fields.request_headers_to_remove or {}
  self.request_headers_to_set = fields.request_headers_to_set or {}
  self.request_body_mode = fields.request_body_mode or BodyMode.stream()
  self.request_body_bytes = fields.request_body_bytes or 0
  self.request = fields.request
  self.response_body_mode = fields.response_body_mode or BodyMode.stream()
  self.response_body_bytes = fields.response_body_bytes or 0
  self.response = fields.response
end

return HttpFilterContext
