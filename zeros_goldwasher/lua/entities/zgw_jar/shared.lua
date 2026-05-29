--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_goldwasher/lua/entities/zgw_jar/shared.lua
	trace: addons/zeros_goldwasher/lua/entities/zgw_jar/cl_init.lua:6: in main chunk
]]

/*
    Addon id: fc93877c-2829-457a-90c5-e9b83cb3a3e8
    Version: v1.1.5 (stable)
*/

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.AutomaticFrameAdvance = true
ENT.Model = "models/zerochain/props_goldwash/zgw_jar.mdl"
ENT.Spawnable = false
ENT.AdminSpawnable = false
ENT.PrintName = "Jar"
ENT.Category = "Zeros GoldWasher"
ENT.RenderGroup = RENDERGROUP_TRANSLUCENT
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function ENT:SetupDataTables()
    self:NetworkVar("Int", 1, "Gold")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- b7ef7eb9f43b248071d1526b297611893613fab832ee148f25ac2c954adb953a
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 5fe487fb9242d8a4bfe4f2ad5f94c9c56743e3fe3d6b5657e9bee3dfa78c803e
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 39350e8cd2ff69783bd74a83de8053cb76fb3be04aefe386381d80776547757a

    if (SERVER) then
        self:SetGold(0)
    end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- d5a7cae7b897b1e9d0f3b6278267dcf9f15fb8cba7ce26619ff3d9508fdf84f3
