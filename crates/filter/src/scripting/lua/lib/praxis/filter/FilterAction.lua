-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

local Class = require("praxis.lang.Class")
local Object = require("praxis.lang.Object")

---The action a filter hook returns to steer request or connection handling.
---
---Build one with the static constructors (`continue`, `reject`,
---`terminal_response`, `streaming_terminal_response`, `release`, `body_done`)
---rather than calling the constructor directly. A hook that returns nothing
---is treated as `continue`.
---@class praxis.filter.FilterAction : praxis.lang.Object
---@field kind string
---@field value any
---@field CONTINUE "continue"
---@field REJECT "reject"
---@field TERMINAL_RESPONSE "terminal_response"
---@field STREAMING_TERMINAL_RESPONSE "streaming_terminal_response"
---@field RELEASE "release"
---@field BODY_DONE "body_done"
---@overload fun(fields?: praxis.filter.FilterAction.Init): praxis.filter.FilterAction
local FilterAction = Class("praxis.filter.FilterAction", Object)

---Fields accepted by the `FilterAction` constructor.
---@class praxis.filter.FilterAction.Init
---@field kind? string
---@field value? any

FilterAction.CONTINUE = "continue"

FilterAction.REJECT = "reject"

FilterAction.TERMINAL_RESPONSE = "terminal_response"

FilterAction.STREAMING_TERMINAL_RESPONSE = "streaming_terminal_response"

FilterAction.RELEASE = "release"

FilterAction.BODY_DONE = "body_done"

---Creates a filter action from a fields table.
---
---Prefer the static constructors; they set `kind` for you.
---@param fields? praxis.filter.FilterAction.Init
function FilterAction:__init(fields)
  Object.__init(self)
  fields = fields or {}
  self.kind = fields.kind
  self.value = fields.value
end

---Lets the pipeline proceed to the next filter.
---@return praxis.filter.FilterAction
function FilterAction.continue()
  return FilterAction({ kind = FilterAction.CONTINUE })
end

---Rejects the request with an HTTP status code.
---@param rejection integer HTTP status code, 100 through 599
---@return praxis.filter.FilterAction
function FilterAction.reject(rejection)
  return FilterAction({ kind = FilterAction.REJECT, value = rejection })
end

---Stops the request and returns `response` as the terminal response.
---@param response praxis.filter.http.Response
---@return praxis.filter.FilterAction
function FilterAction.terminal_response(response)
  return FilterAction({ kind = FilterAction.TERMINAL_RESPONSE, value = response })
end

---Stops the request and returns `response` as a streamed terminal response.
---@param response praxis.filter.http.Response
---@return praxis.filter.FilterAction
function FilterAction.streaming_terminal_response(response)
  return FilterAction({ kind = FilterAction.STREAMING_TERMINAL_RESPONSE, value = response })
end

---Releases the request or connection without further filter processing.
---@return praxis.filter.FilterAction
function FilterAction.release()
  return FilterAction({ kind = FilterAction.RELEASE })
end

---Signals that the current body chunk is the last one.
---@return praxis.filter.FilterAction
function FilterAction.body_done()
  return FilterAction({ kind = FilterAction.BODY_DONE })
end

return FilterAction
