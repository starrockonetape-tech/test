--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_yeastbeast/lua/entities/zyb_palette/shared.lua
	trace: addons/zeros_yeastbeast/lua/entities/zyb_palette/cl_init.lua:6: in main chunk
]]

/*
    Addon id: 8bd4ed2c-510f-4d53-987d-80e5314f63a3
    Version: 1.1.8 (stable)
*/

ENT.Type = "anim"
ENT.Base = "base_entity"
ENT.RenderGroup = RENDERGROUP_BOTH
ENT.Spawnable = true
ENT.AdminSpawnable = false
ENT.PrintName = "Transport Palette"
ENT.Author = "ClemensProduction aka Zerochain"
ENT.Information = "info"
ENT.Category = "Zeros YeastBeast"
ENT.Model = "models/props_junk/wood_pallet001a.mdl"
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 80c85496b94ade228d7f4fe1ff854926b332c8f91b045e7029515f4760873b04

function ENT:SetupDataTables()
	self:NetworkVar("Int", 0, "CrateCount")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- e1ff5a3a8996b87361e1bd771139b6e4f8358d0fb8ab8f8d0a702b65ea02060b
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 80c85496b94ade228d7f4fe1ff854926b332c8f91b045e7029515f4760873b04

	if (SERVER) then
		self:SetCrateCount(0)
	end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
