--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_printer/lua/entities/ep_printer/shared.lua
	trace: addons/lyg_printer/lua/entities/ep_printer/cl_init.lua:1: in main chunk
]]

ENT.Type = "anim"
ENT.Base = "base_anim"

ENT.PrintName = "Printer"
ENT.Author = "Evan Pole"
ENT.Category = "[EP] Printer"

ENT.Spawnable = true
ENT.AdminSpawnable = true
ENT.AutomaticFrameAdvance = true

function ENT:Think()
	self:NextThink(CurTime())
	return true
end