--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_yeastbeast/lua/entities/zyb_jarpack/shared.lua
	trace: addons/zeros_yeastbeast/lua/entities/zyb_jarpack/cl_init.lua:6: in main chunk
]]

/*
    Addon id: 8bd4ed2c-510f-4d53-987d-80e5314f63a3
    Version: 1.1.8 (stable)
*/

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.Model = "models/zerochain/props_yeastbeast/yb_jarpack.mdl"
ENT.Spawnable = true
ENT.AdminSpawnable = false
ENT.PrintName = "JarPack"
ENT.Category = "Zeros YeastBeast"
ENT.RenderGroup = RENDERGROUP_TRANSLUCENT
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- fffa2277bd964baf87a9249f9eba06e573e6425ca8b6fb8e5822a029936abbf1
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- fffa2277bd964baf87a9249f9eba06e573e6425ca8b6fb8e5822a029936abbf1

function ENT:SetupDataTables()
    self:NetworkVar("Int", 0, "JarCount")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

    if (SERVER) then
        self:SetJarCount(6)
    end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
