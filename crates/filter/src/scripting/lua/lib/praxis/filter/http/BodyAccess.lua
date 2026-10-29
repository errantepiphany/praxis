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
---@overload fun(kind?: string, requirement?: string): praxis.filter.http.BodyAccess
local BodyAccess = Class("praxis.filter.http.BodyAccess", Object)

BodyAccess.NONE = "none"

BodyAccess.READ_ONLY = "read_only"

BodyAccess.READ_WRITE = "read_write"

BodyAccess.OPTIONAL = "optional"

BodyAccess.REQUIRED = "required"

---Creates a body access declaration.
---
---Prefer the static constructors.
---@param kind? "none"|"read_only"|"read_write" body access kind
---@param requirement? "optional"|"required" whether the body must be present
function BodyAccess:__init(kind, requirement)
  Object.__init(self)
  self.kind = kind
  if kind == BodyAccess.NONE then
    self.requirement = nil
  else
    self.requirement = requirement or BodyAccess.OPTIONAL
  end
end

---Declares that the filter does not receive the body.
---@return praxis.filter.http.BodyAccess
function BodyAccess.none()
  return BodyAccess(BodyAccess.NONE)
end

---Declares that the filter reads the body without changing it.
---@param requirement? "optional"|"required" whether the body must be present
---@return praxis.filter.http.BodyAccess
function BodyAccess.read_only(requirement)
  return BodyAccess(BodyAccess.READ_ONLY, requirement)
end

---Declares that the filter may read and modify the body.
---@param requirement? "optional"|"required" whether the body must be present
---@return praxis.filter.http.BodyAccess
function BodyAccess.read_write(requirement)
  return BodyAccess(BodyAccess.READ_WRITE, requirement)
end

return BodyAccess
