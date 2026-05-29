--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_bunker/lua/entities/lygbunker_mine_rock/shared.lua
	trace: addons/lyg_bunker/lua/entities/lygbunker_mine_rock/cl_init.lua:1: in main chunk
]]

ENT.Type = "anim"
ENT.Base = "base_gmodentity"
ENT.Category = "[LYG] Bunker Mine"
ENT.PrintName = "Rocher Métal"
ENT.Author = ""
ENT.Spawnable = true

function ENT:SetupDataTables()
	self:NetworkVar("Int", 0, "health")
end