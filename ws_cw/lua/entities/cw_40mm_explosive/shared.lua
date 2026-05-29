--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ws_cw/lua/entities/cw_40mm_explosive/shared.lua
	trace: addons/ws_cw/lua/entities/cw_40mm_explosive/cl_init.lua:1: in main chunk
]]

ENT.Type = "anim"
ENT.Base = "base_entity"
ENT.PrintName = "40MM HE grenade"
ENT.Author = "L337N008"
ENT.Information = "A 40MM grenade launched from an underslung grenade launcher M203"
ENT.Spawnable = false
ENT.AdminSpawnable = false 

function ENT:SetupDataTables()
	self:DTVar("Bool", 0, "Misfire")
end