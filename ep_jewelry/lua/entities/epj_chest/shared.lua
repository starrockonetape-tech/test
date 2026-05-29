--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ep_jewelry/lua/entities/epj_chest/shared.lua
	trace: addons/ep_jewelry/lua/entities/epj_chest/cl_init.lua:3: in main chunk
]]

ENT.Type = "anim"
ENT.Base = "base_gmodentity"
ENT.Category = "[EP] Jewelry"
ENT.PrintName = "Shop"
ENT.Author = "Evan Pole"
ENT.Spawnable = true
ENT.AutomaticFrameAdvance = true


function ENT:Think()
	self:NextThink(CurTime())
	return true
end