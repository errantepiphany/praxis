-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

local Class = require("praxis.lang.Class")
local Inspect = require("praxis.lang.Inspect")
local Object = require("praxis.lang.Object")

local CLASS_NAME = "praxis.log.Log"

---Writes one line to standard output when no host logging impl is wired.
---@param log_level string level label, such as "ERROR"
---@param log_name string logger name
---@param log_msg string message
local function print_impl(log_level, log_name, log_msg)
  print(os.date("!%Y-%m-%dT%H:%M:%SZ"), log_level, CLASS_NAME, log_msg, string.format('log="%s"', log_name))
end

---A named logger with trace through error levels.
---
---The host wires `error_impl`, `warn_impl`, `info_impl`, `debug_impl`, and
---`trace_impl` to its tracing subsystem; without them, messages go to
---standard output.
---@class praxis.log.Log : praxis.lang.Object
---@field name string
---@field error_impl? fun(log_name: string, msg: string)
---@field warn_impl? fun(log_name: string, msg: string)
---@field info_impl? fun(log_name: string, msg: string)
---@field debug_impl? fun(log_name: string, msg: string)
---@field trace_impl? fun(log_name: string, msg: string)
---@overload fun(name?: string): praxis.log.Log
local Log = Class(CLASS_NAME, Object)

---Creates a logger, defaulting its name to `praxis.log.Log`.
---@param name? string logger name
function Log:__init(name)
  Object.__init(self)
  self.name = name or CLASS_NAME
end

---Formats `o` for logging.
---@param o any value to inspect
---@param depth? integer field recursion depth, defaults to 1
---@return string
function Log:inspect(o, depth)
  if Class.is_a(o, Object) then
    ---@cast o praxis.lang.Object
    return o:to_string(depth)
  else
    local options = { indent = "", newline = "", depth = depth or 1 }
    return Inspect.inspect(o, options)
  end
end

---Logs at the error level.
---@param o any format string or value to inspect
---@param ... any format arguments
function Log:error(o, ...)
  local msg = type(o) == "string" and string.format(o, ...) or self:inspect(o)
  if Log.error_impl then
    Log.error_impl(self.name, msg)
  else
    print_impl("ERROR", self.name, msg)
  end
end

---Logs at the warn level.
---@param o any format string or value to inspect
---@param ... any format arguments
function Log:warn(o, ...)
  local msg = type(o) == "string" and string.format(o, ...) or self:inspect(o)
  if Log.warn_impl then
    Log.warn_impl(self.name, msg)
  else
    print_impl("WARN", self.name, msg)
  end
end

---Logs at the info level.
---@param o any format string or value to inspect
---@param ... any format arguments
function Log:info(o, ...)
  local msg = type(o) == "string" and string.format(o, ...) or self:inspect(o)
  if Log.info_impl then
    Log.info_impl(self.name, msg)
  else
    print_impl("INFO", self.name, msg)
  end
end

---Logs at the debug level.
---@param o any format string or value to inspect
---@param ... any format arguments
function Log:debug(o, ...)
  local msg = type(o) == "string" and string.format(o, ...) or self:inspect(o)
  if Log.debug_impl then
    Log.debug_impl(self.name, msg)
  else
    print_impl("DEBUG", self.name, msg)
  end
end

---Logs at the trace level.
---@param o any format string or value to inspect
---@param ... any format arguments
function Log:trace(o, ...)
  local msg = type(o) == "string" and string.format(o, ...) or self:inspect(o)
  if Log.trace_impl then
    Log.trace_impl(self.name, msg)
  else
    print_impl("TRACE", self.name, msg)
  end
end

return Log
