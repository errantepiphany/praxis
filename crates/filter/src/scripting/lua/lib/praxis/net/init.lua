-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

---The `praxis.net` module: IP address, socket address, and URI value types.
---@class praxis.net
---@field IpAddr praxis.net.IpAddr
---@field SocketAddr praxis.net.SocketAddr
---@field Uri praxis.net.Uri
local net = {}

net.IpAddr = require("praxis.net.IpAddr") --[[@as praxis.net.IpAddr]]
net.SocketAddr = require("praxis.net.SocketAddr") --[[@as praxis.net.SocketAddr]]
net.Uri = require("praxis.net.Uri") --[[@as praxis.net.Uri]]

return net
