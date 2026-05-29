--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_yeastbeast/lua/entities/zyb_distillery_condenser/shared.lua
	trace: addons/zeros_yeastbeast/lua/entities/zyb_distillery_condenser/cl_init.lua:6: in main chunk
]]

/*
    Addon id: 8bd4ed2c-510f-4d53-987d-80e5314f63a3
    Version: 1.1.8 (stable)
*/

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.AutomaticFrameAdvance = true
ENT.Model = "models/zerochain/props_yeastbeast/yb_distillery_condenser.mdl"
ENT.Spawnable = false
ENT.AdminSpawnable = false
ENT.PrintName = "Condenser"
ENT.Category = "Zeros YeastBeast"
ENT.RenderGroup = RENDERGROUP_BOTH


                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function ENT:SetupDataTables()
    self:NetworkVar("Int", 0, "WeakMoonShine")
    self:NetworkVar("Int", 1, "MoonShine")
    self:NetworkVar("Bool", 0, "FillingJar")

    self:NetworkVar("Float", 0, "SpeedBoost")
    self:NetworkVar("Float", 1, "ProductionBoost")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- fffa2277bd964baf87a9249f9eba06e573e6425ca8b6fb8e5822a029936abbf1
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 80c85496b94ade228d7f4fe1ff854926b332c8f91b045e7029515f4760873b04


    if (SERVER) then
        self:SetWeakMoonShine(0)
        self:SetMoonShine(0)
        self:SetFillingJar(false)
        self:SetSpeedBoost(0)
        self:SetProductionBoost(0)
    end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function ENT:OnUpgradeMenu(ply)
    local trace = ply:GetEyeTrace()
    //debugoverlay.Sphere( self:LocalToWorld(Vector(15, 0, 69)), 1, 1, Color( 255, 255, 255 ),false )
    if zyb.f.InDistance(self:LocalToWorld(Vector(15, 0, 69)), trace.HitPos, 6) then
        return true
    else
        return false
    end
end
