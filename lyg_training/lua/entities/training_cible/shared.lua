--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_training/lua/entities/training_cible/shared.lua
	trace: addons/lyg_training/lua/entities/training_cible/cl_init.lua:1: in main chunk
]]

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.PrintName = "Target"
ENT.Author = "Evan Pole"
ENT.Category = "[LYG] Training Système"
ENT.Spawnable = true
ENT.AdminSpawnable = true

function ENT:SetupDataTables()
	self:NetworkVar("Int", 0, "Value")
end