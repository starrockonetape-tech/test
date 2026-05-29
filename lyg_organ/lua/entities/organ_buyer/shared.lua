--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_organ/lua/entities/organ_buyer/shared.lua
	trace: addons/lyg_organ/lua/entities/organ_buyer/cl_init.lua:1: in main chunk
]]

ENT.Base = "base_ai"
ENT.Type = "ai"
ENT.PrintName = "Organ Buyer"
ENT.Category = "[LYG] Organe"
ENT.Author = "DJTB"
ENT.Spawnable = true
ENT.AdminSpawnable = true
ENT.AutomaticFrameAdvance = true

function ENT:SetAutomaticFrameAdvance(bUsingAnim)
	self.AutomaticFrameAdvance = bUsingAnim
end
