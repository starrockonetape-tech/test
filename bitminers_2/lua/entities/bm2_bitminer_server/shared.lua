--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/bitminers_2/lua/entities/bm2_bitminer_server/shared.lua
	trace: addons/bitminers_2/lua/entities/bm2_bitminer_server/cl_init.lua:1: in main chunk
]]

ENT.Type = "anim"
ENT.Base = "base_gmodentity"

ENT.PrintName = "Bitminer Server"
ENT.Spawnable = true
ENT.Category = "Bitminers 2"

function ENT:SetupDataTables()
	self:NetworkVar( "Bool", 1, "ShouldAnimate" )

end
