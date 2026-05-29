--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/entities/lyg_cp_tank/shared.lua
	trace: addons/lyg_complexe/lua/entities/lyg_cp_tank/cl_init.lua:1: in main chunk
]]

ENT.Type = "anim"
ENT.Base = "base_gmodentity"

ENT.PrintName = "Cuve de Stockage Pétrole"
ENT.Author = "Evan P"
ENT.Category = "[LYG] Complexe"

ENT.Spawnable = true
ENT.AdminOnly = true

function ENT:SetupDataTables()
    self:NetworkVar("String", 0, "OwnerSID")
end
