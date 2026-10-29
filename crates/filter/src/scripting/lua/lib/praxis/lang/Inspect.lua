-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

---The bundled `inspect.lua` library, re-exported as `praxis.lang.Inspect`.
---
---It renders Lua values as human-readable strings. `KEY` marks a table's keys
---and `METATABLE` marks its metatable in the output.
---@class praxis.lang.Inspect
---@field _VERSION string
---@field _URL string
---@field _DESCRIPTION string
---@field _LICENSE string
---@field KEY any
---@field METATABLE any
---@field Options table
---@field inspect fun(value: any, options?: table): string
---@type praxis.lang.Inspect
return require("ext.inspect")
