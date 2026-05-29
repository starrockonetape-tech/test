--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_yeastbeast/lua/entities/zyb_yeast/shared.lua
	trace: addons/zeros_yeastbeast/lua/entities/zyb_yeast/cl_init.lua:6: in main chunk
]]

/*
    Addon id: 8bd4ed2c-510f-4d53-987d-80e5314f63a3
    Version: 1.1.8 (stable)
*/

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.Model = "models/zerochain/props_yeastbeast/yb_yeast.mdl"
ENT.Spawnable = true
ENT.AdminSpawnable = false
ENT.PrintName = "Yeast"
ENT.Category = "Zeros YeastBeast"
ENT.RenderGroup = RENDERGROUP_OPAQUE
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- e1ff5a3a8996b87361e1bd771139b6e4f8358d0fb8ab8f8d0a702b65ea02060b
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- e1ff5a3a8996b87361e1bd771139b6e4f8358d0fb8ab8f8d0a702b65ea02060b

function ENT:SetupDataTables()
	self:NetworkVar("Int", 0, "YeastAmount")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

	if (SERVER) then
		self:SetYeastAmount(zyb.config.YeastBlock.Amount)
	end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 2c8e057e01593f9363520e635781489050fdd7a0c40f298e1fd04f46a701b6e2
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 80c85496b94ade228d7f4fe1ff854926b332c8f91b045e7029515f4760873b04
