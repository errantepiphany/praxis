-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

---Filter hook support: the action a hook returns, plus the HTTP and TCP
---context and filter types a script registers.
---@class praxis.filter
---@field FilterAction praxis.filter.FilterAction
---@field http praxis.filter.http
---@field tcp praxis.filter.tcp
local filter = {}

filter.FilterAction = require("praxis.filter.FilterAction") --[[@as praxis.filter.FilterAction]]
filter.http = require("praxis.filter.http")
filter.tcp = require("praxis.filter.tcp")

return filter
