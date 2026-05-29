--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/svmod/lua/entities/sv_repair/shared.lua
	trace: addons/svmod/lua/entities/sv_repair/cl_init.lua:1: in main chunk
]]

ENT.Base = "base_ai"
ENT.Type = "ai"

ENT.PrintName		= "Repair"
ENT.Category		= "SVMod" 
ENT.Author 			= "Seefox"
ENT.Contact	= "From workshop page only!"
ENT.Instructions = "Use to repair the vehicle."

ENT.Spawnable		= true
ENT.AdminSpawnable		= true
ENT.AutomaticFrameAdvance = true

function ENT:SetAutomaticFrameAdvance(bUsingAnim)
	self.AutomaticFrameAdvance = bUsingAnim
end