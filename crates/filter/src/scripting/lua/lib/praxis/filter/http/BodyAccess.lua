-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Praxis Contributors

local Class = require("praxis.lang.Class")
local Object = require("praxis.lang.Object")

---Declares whether a filter receives a request or response body, and whether
---the body is required.
---
---Build one with `none`, `read_only`, or `read_write`. The requirement only
---matters for the read variants; it defaults to `optional`.
---@class praxis.filter.http.BodyAccess : praxis.lang.Object
---@field kind string
---@field requirement? string
---@field NONE "none"
---@field READ_ONLY "read_only"
---@field READ_WRITE "read_write"
---@field OPTIONAL "optional"
---@field REQUIRED "required"
---@overload fun(fields?: praxis.filter.http.BodyAccess.Init): praxis.filter.http.BodyAccess
local BodyAccess = Class("praxis.filter.http.BodyAccess", Object)

---Fields accepted by the `BodyAccess` constructor.
---@class praxis.filter.http.BodyAccess.Init
---@field kind? string
---@field requirement? string

BodyAccess.NONE = "none"

BodyAccess.READ_ONLY = "read_only"

BodyAccess.READ_WRITE = "read_write"

BodyAccess.OPTIONAL = "optional"

BodyAccess.REQUIRED = "required"

---Creates a body access declaration from a fields table.
---
---Prefer the static constructors.
---@param fields? praxis.filter.http.BodyAccess.Init
function BodyAccess:__init(fields)
  Object.__init(self)
  fields = fields or {}
  self.kind = fields.kind
  if fields.kind == BodyAccess.NONE then
    self.requirement = nil
  else
    self.requirement = fields.requirement or BodyAccess.OPTIONAL
  end
end

---Declares that the filter does not receive the body.
---@return praxis.filter.http.BodyAccess
function BodyAccess.none()
  return BodyAccess({ kind = BodyAccess.NONE })
end

---Declares that the filter reads the body without changing it.
---@param requirement? "optional"|"required" whether the body must be present
---@return praxis.filter.http.BodyAccess
function BodyAccess.read_only(requirement)
  return BodyAccess({ kind = BodyAccess.READ_ONLY, requirement = requirement })
end

---Declares that the filter may read and modify the body.
---@param requirement? "optional"|"required" whether the body must be present
---@return praxis.filter.http.BodyAccess
function BodyAccess.read_write(requirement)
  return BodyAccess({ kind = BodyAccess.READ_WRITE, requirement = requirement })
end

return BodyAccess
