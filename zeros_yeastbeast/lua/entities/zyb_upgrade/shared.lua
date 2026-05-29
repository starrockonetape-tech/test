--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_yeastbeast/lua/entities/zyb_upgrade/shared.lua
	trace: addons/zeros_yeastbeast/lua/entities/zyb_upgrade/cl_init.lua:6: in main chunk
]]

/*
    Addon id: 8bd4ed2c-510f-4d53-987d-80e5314f63a3
    Version: 1.1.8 (stable)
*/

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.Model = "models/zerochain/props_yeastbeast/yb_distillery_filter.mdl"
ENT.Spawnable = false
ENT.AdminSpawnable = false
ENT.PrintName = "Upgrade - Speed"
ENT.Category = "Zeros YeastBeast"
ENT.RenderGroup = RENDERGROUP_TRANSLUCENT
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- fffa2277bd964baf87a9249f9eba06e573e6425ca8b6fb8e5822a029936abbf1

function ENT:SetupDataTables()
    self:NetworkVar("Int", 0, "UpgradeID")
    self:NetworkVar("Bool", 0, "IsDirty")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 80c85496b94ade228d7f4fe1ff854926b332c8f91b045e7029515f4760873b04

                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

    if (SERVER) then
        self:SetIsDirty(false)
        self:SetUpgradeID(1)
    end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 80c85496b94ade228d7f4fe1ff854926b332c8f91b045e7029515f4760873b04
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478
