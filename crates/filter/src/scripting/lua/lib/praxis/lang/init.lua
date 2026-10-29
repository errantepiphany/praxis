-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

---The `praxis.lang` module: the class system, the base object, byte strings,
---and value inspection.
---@class praxis.lang
---@field Bytes praxis.lang.Bytes
---@field Class praxis.lang.Class
---@field Inspect praxis.lang.Inspect
---@field Object praxis.lang.Object
---@field inspect fun(value: any, options?: table): string
local lang = {}

lang.Bytes = require("praxis.lang.Bytes") --[[@as praxis.lang.Bytes]]
lang.Class = require("praxis.lang.Class")
lang.Inspect = require("praxis.lang.Inspect")
lang.Object = require("praxis.lang.Object") --[[@as praxis.lang.Object]]

lang.inspect = lang.Inspect.inspect

return lang
