--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_gendarmerie/lua/entities/gen_camera/shared.lua
	trace: addons/lyg_gendarmerie/lua/entities/gen_camera/cl_init.lua:1: in main chunk
]]

ENT.Type = "anim"
ENT.Base = "base_gmodentity"

ENT.PrintName = "Caméra de surveillance"
ENT.Author			= "Evan P"
ENT.Contact			= "Steam"
ENT.Category		= "[LYG] Gendarmerie"
ENT.Spawnable = true
ENT.AdminOnly = true

ENT.RenderGroup = RENDERGROUP_OPAQUE

function ENT:SetupDataTables()
    self:NetworkVar("String", 0, "CameraName")
    self:NetworkVar("Int", 0, "CameraID")
    self:NetworkVar("Int", 1, "CameraHealth")
    self:NetworkVar("Bool", 0, "CameraDisabled")
end
