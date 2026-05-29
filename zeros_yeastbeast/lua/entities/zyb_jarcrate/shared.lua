--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_yeastbeast/lua/entities/zyb_jarcrate/shared.lua
	trace: addons/zeros_yeastbeast/lua/entities/zyb_jarcrate/cl_init.lua:6: in main chunk
]]

/*
    Addon id: 8bd4ed2c-510f-4d53-987d-80e5314f63a3
    Version: 1.1.8 (stable)
*/

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.Model = "models/zerochain/props_yeastbeast/yb_jarcrate.mdl"
ENT.Spawnable = true
ENT.AdminSpawnable = false
ENT.PrintName = "Jar Crate"
ENT.Category = "Zeros YeastBeast"
ENT.RenderGroup = RENDERGROUP_TRANSLUCENT
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- fffa2277bd964baf87a9249f9eba06e573e6425ca8b6fb8e5822a029936abbf1
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

function ENT:SetupDataTables()
    self:NetworkVar("Int", 0, "JarCount")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 2c8e057e01593f9363520e635781489050fdd7a0c40f298e1fd04f46a701b6e2

    if SERVER then
        self:SetJarCount(0)
    end
end

function ENT:OnCollectButton(ply)
    local trace = ply:GetEyeTrace()
    if zyb.f.InDistance(self:LocalToWorld(Vector(0, 11, 9)), trace.HitPos, 3) then
        return true
    else
        return false
    end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- e1ff5a3a8996b87361e1bd771139b6e4f8358d0fb8ab8f8d0a702b65ea02060b

function ENT:OnExtractButton(ply)
    local trace = ply:GetEyeTrace()
    if zyb.f.InDistance(self:LocalToWorld(Vector(0, 11, 3)), trace.HitPos, 3) then
        return true
    else
        return false
    end
end
