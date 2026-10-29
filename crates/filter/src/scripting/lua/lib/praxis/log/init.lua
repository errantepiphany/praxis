-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

---The `praxis.log` module: leveled logging plus value inspection through a
---shared default logger.
---
---The level functions accept a format string and its arguments, or any other
---value, which is inspected instead.
---@class praxis.log
---@field Log praxis.log.Log
local log = {}

log.Log = require("praxis.log.Log") --[[@as praxis.log.Log]]

local default_log = log.Log()

---Formats `o` for logging.
---@param o any
---@param depth? integer field recursion depth, defaults to 1
function log.inspect(o, depth)
  return default_log:inspect(o, depth)
end

---Logs at the error level.
---@param o any format string or value to inspect
---@param ... any format arguments
function log.error(o, ...)
  default_log:error(o, ...)
end

---Logs at the warn level.
---@param o any format string or value to inspect
---@param ... any format arguments
function log.warn(o, ...)
  default_log:warn(o, ...)
end

---Logs at the info level.
---@param o any format string or value to inspect
---@param ... any format arguments
function log.info(o, ...)
  default_log:info(o, ...)
end

---Logs at the debug level.
---@param o any format string or value to inspect
---@param ... any format arguments
function log.debug(o, ...)
  default_log:debug(o, ...)
end

---Logs at the trace level.
---@param o any format string or value to inspect
---@param ... any format arguments
function log.trace(o, ...)
  default_log:trace(o, ...)
end

return log
