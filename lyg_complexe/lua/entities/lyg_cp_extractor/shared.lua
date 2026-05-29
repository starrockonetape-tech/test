--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/entities/lyg_cp_extractor/shared.lua
	trace: addons/lyg_complexe/lua/entities/lyg_cp_extractor/cl_init.lua:1: in main chunk
]]

ENT.Type = "anim"
ENT.Base = "base_gmodentity"

ENT.PrintName = "Extracteur de Pétrole"
ENT.Author = "Evan P"
ENT.Category = "[LYG] Complexe"

ENT.Spawnable = true
ENT.AdminOnly = true

function ENT:SetupDataTables()
    self:NetworkVar("Int", 0, "Barrels")
    self:NetworkVar("Int", 1, "MaxBarrels")
    self:NetworkVar("Int", 2, "Health")
    self:NetworkVar("Int", 3, "MaxHealth")
    self:NetworkVar("String", 0, "OwnerSID")
    self:NetworkVar("Bool", 0, "Producing")
    self:NetworkVar("Bool", 1, "Overheating")
    self:NetworkVar("Float", 0, "NextBarrelTime")
    self:NetworkVar("Float", 1, "Temperature")
end
