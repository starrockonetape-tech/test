--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_goldwasher/lua/entities/zgw_lantern/shared.lua
	trace: addons/zeros_goldwasher/lua/entities/zgw_lantern/cl_init.lua:6: in main chunk
]]

/*
    Addon id: fc93877c-2829-457a-90c5-e9b83cb3a3e8
    Version: v1.1.5 (stable)
*/

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.AutomaticFrameAdvance = true
ENT.Model = "models/zerochain/props_goldwash/zgw_lantern.mdl"
ENT.Spawnable = true
ENT.AdminSpawnable = false
ENT.PrintName = "Lantern"
ENT.Category = "Zeros GoldWasher"
ENT.RenderGroup = RENDERGROUP_OPAQUE
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function ENT:SetupDataTables()
    self:NetworkVar("Int", 1, "Gold")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- b7ef7eb9f43b248071d1526b297611893613fab832ee148f25ac2c954adb953a

    if (SERVER) then
        self:SetGold(0)
    end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478
