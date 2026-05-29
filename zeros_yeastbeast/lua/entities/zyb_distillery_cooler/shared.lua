--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_yeastbeast/lua/entities/zyb_distillery_cooler/shared.lua
	trace: addons/zeros_yeastbeast/lua/entities/zyb_distillery_cooler/cl_init.lua:6: in main chunk
]]

/*
    Addon id: 8bd4ed2c-510f-4d53-987d-80e5314f63a3
    Version: 1.1.8 (stable)
*/

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.AutomaticFrameAdvance = true
ENT.Model = "models/zerochain/props_yeastbeast/yb_distillery_cooler.mdl"
ENT.Spawnable = false
ENT.AdminSpawnable = false
ENT.PrintName = "Cooler"
ENT.Category = "Zeros YeastBeast"
ENT.RenderGroup = RENDERGROUP_BOTH
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 2c8e057e01593f9363520e635781489050fdd7a0c40f298e1fd04f46a701b6e2

function ENT:SetupDataTables()
    self:NetworkVar("Int", 0, "YeastStewSteam")
    self:NetworkVar("Int", 1, "WeakMoonShine")
    self:NetworkVar("Int", 2, "Water")
    self:NetworkVar("Int", 3, "WaterTemperatur")
    self:NetworkVar("Bool", 0, "DeflowWater")

    if (SERVER) then
        self:SetYeastStewSteam(0)
        self:SetWeakMoonShine(0)
        self:SetWater(zyb.config.Cooler.WaterAmount / 2)
        self:SetWaterTemperatur(0)
        self:SetDeflowWater(false)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 2c8e057e01593f9363520e635781489050fdd7a0c40f298e1fd04f46a701b6e2

    end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- fffa2277bd964baf87a9249f9eba06e573e6425ca8b6fb8e5822a029936abbf1

function ENT:OnWaterValve(ply)
    local trace = ply:GetEyeTrace()
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- fffa2277bd964baf87a9249f9eba06e573e6425ca8b6fb8e5822a029936abbf1

    if zyb.f.InDistance(self:LocalToWorld(Vector(15, 0, 60)), trace.HitPos, 15) then
        return true
    else
        return false
    end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- e1ff5a3a8996b87361e1bd771139b6e4f8358d0fb8ab8f8d0a702b65ea02060b
