--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_goldwasher/lua/entities/zgw_bucket_follow/shared.lua
	trace: addons/zeros_goldwasher/lua/entities/zgw_bucket_follow/cl_init.lua:6: in main chunk
]]

/*
    Addon id: fc93877c-2829-457a-90c5-e9b83cb3a3e8
    Version: v1.1.5 (stable)
*/

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.AutomaticFrameAdvance = true
ENT.Model = "models/zerochain/props_goldwash/zgw_bucket_follow.mdl"
ENT.Spawnable = true
ENT.AdminSpawnable = false
ENT.PrintName = "Bucket - Follow"
ENT.Category = "Zeros GoldWasher"
ENT.RenderGroup = RENDERGROUP_OPAQUE
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function ENT:SetupDataTables()
    self:NetworkVar("Int", 1, "Dirt")
    self:NetworkVar("Int", 2, "GoldRatio")
    self:NetworkVar("Bool", 0, "Follow")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- d5a7cae7b897b1e9d0f3b6278267dcf9f15fb8cba7ce26619ff3d9508fdf84f3
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

    if (SERVER) then
        self:SetDirt(0)
        self:SetGoldRatio(0)
        self:SetFollow(false)
    end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
