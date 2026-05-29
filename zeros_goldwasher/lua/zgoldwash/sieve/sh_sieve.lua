--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_goldwasher/lua/zgoldwash/sieve/sh_sieve.lua
	trace: addons/zeros_goldwasher/lua/autorun/zgw_load.lua:34: in function 'LoadFiles'
	addons/zeros_goldwasher/lua/autorun/zgw_load.lua:76: in function 'Initialize'
	addons/zeros_goldwasher/lua/autorun/zgw_load.lua:125: in function <addons/zeros_goldwasher/lua/autorun/zgw_load.lua:95>
]]

/*
    Addon id: fc93877c-2829-457a-90c5-e9b83cb3a3e8
    Version: v1.1.5 (stable)
*/

zgw = zgw or {}
zgw.Sieve = zgw.Sieve or {}
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- b7ef7eb9f43b248071d1526b297611893613fab832ee148f25ac2c954adb953a
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 39350e8cd2ff69783bd74a83de8053cb76fb3be04aefe386381d80776547757a

function zgw.Sieve.HasWater(swep)
    local HasWater = true
    if zgw.config.Sieve.NeedsWater == true then
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- d5a7cae7b897b1e9d0f3b6278267dcf9f15fb8cba7ce26619ff3d9508fdf84f3
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 39350e8cd2ff69783bd74a83de8053cb76fb3be04aefe386381d80776547757a

        HasWater = false
        local ply = swep:GetOwner()
        HasWater = ply:WaterLevel() > 0
    end
    return HasWater
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 4facbe9c2c330f6d4909153c5b13d5893553aa25685283361b572adeedc27bc2
