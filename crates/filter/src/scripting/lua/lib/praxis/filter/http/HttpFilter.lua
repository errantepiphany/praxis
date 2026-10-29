-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

local BodyAccess = require("praxis.filter.http.BodyAccess")
local BodyMode = require("praxis.filter.http.BodyMode")
local Class = require("praxis.lang.Class")
local FilterAction = require("praxis.filter.FilterAction")
local Object = require("praxis.lang.Object")

---The base HTTP filter. Scripts register a subclass or set hook functions
---directly on the instance returned by `praxis.filter.http.get()`.
---
---Every hook defaults to `continue`; the body access and mode methods default
---to `BodyAccess.none()` and `BodyMode.stream()`.
---@class praxis.filter.http.HttpFilter : praxis.lang.Object
---@overload fun(): praxis.filter.http.HttpFilter
local HttpFilter = Class("praxis.filter.http.HttpFilter", Object)

---Creates an HTTP filter with the default hook implementations.
function HttpFilter:__init()
  Object.__init(self)
end

---Returns how the filter wants the request body delivered.
---@return praxis.filter.http.BodyAccess
function HttpFilter:request_body_access()
  self:get_log():trace("default request_body_access returning none")
  return BodyAccess.none()
end

---Returns how the filter wants the request body streamed.
---@return praxis.filter.http.BodyMode
function HttpFilter:request_body_mode()
  self:get_log():trace("default request_body_mode returning stream")
  return BodyMode.stream()
end

---Called once per request, before the request body is read.
---@param ctx praxis.filter.http.HttpFilterContext
---@return praxis.filter.FilterAction
function HttpFilter:on_request(ctx) ---@diagnostic disable-line: unused-local
  self:get_log():trace("default on_request returning continue")
  return FilterAction.continue()
end

---Called for each request body chunk.
---@param ctx praxis.filter.http.HttpFilterContext
---@param body praxis.lang.Bytes the body chunk
---@param end_of_stream boolean whether this is the last chunk
---@return praxis.filter.FilterAction
function HttpFilter:on_request_body(ctx, body, end_of_stream) ---@diagnostic disable-line: unused-local
  self:get_log():trace("default on_request_body returning continue")
  return FilterAction.continue()
end

---Returns how the filter wants the response body delivered.
---@return praxis.filter.http.BodyAccess
function HttpFilter:response_body_access()
  self:get_log():trace("default response_body_access returning none")
  return BodyAccess.none()
end

---Returns how the filter wants the response body streamed.
---@return praxis.filter.http.BodyMode
function HttpFilter:response_body_mode()
  self:get_log():trace("deault response_body_mode returning stream")
  return BodyMode.stream()
end

---Called once per response, before the response body is read.
---@param ctx praxis.filter.http.HttpFilterContext
---@return praxis.filter.FilterAction
function HttpFilter:on_response(ctx) ---@diagnostic disable-line: unused-local
  self:get_log():trace("default on_response returning continue")
  return FilterAction.continue()
end

---Called for each response body chunk.
---@param ctx praxis.filter.http.HttpFilterContext
---@param body praxis.lang.Bytes the body chunk
---@param end_of_stream boolean whether this is the last chunk
---@return praxis.filter.FilterAction
function HttpFilter:on_response_body(ctx, body, end_of_stream) ---@diagnostic disable-line: unused-local
  self:get_log():trace("default on_response_body returning continue")
  return FilterAction.continue()
end

return HttpFilter
