--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_mining/lua/entities/mining_crusher/shared.lua
	trace: addons/lyg_mining/lua/entities/mining_crusher/cl_init.lua:1: in main chunk
]]

ENT.Type = "anim"
ENT.Base = "base_anim"

ENT.PrintName = "Crusher"
ENT.Author = "Evan Pole"
ENT.Category = "[EP] Mining"

ENT.Spawnable = true
ENT.AdminSpawnable = true
ENT.AutomaticFrameAdvance = true

function ENT:Think()
	self:NextThink(CurTime())
	return true
end