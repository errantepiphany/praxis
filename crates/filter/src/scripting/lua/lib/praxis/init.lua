-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

---The top-level `praxis` namespace exposed as a global to every script.
---
---It groups the libraries a filter script uses: `filter` for hooks and
---actions, `lang` for classes and utilities, `log` for leveled logging, and
---`net` for address and URI helpers.
---@class praxis
---@field filter praxis.filter
---@field lang praxis.lang
---@field log praxis.log
---@field net praxis.net
local praxis = {}

praxis.filter = require("praxis.filter")
praxis.lang = require("praxis.lang")
praxis.log = require("praxis.log")
praxis.net = require("praxis.net")

return praxis
