--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_goldwasher/lua/zgoldwash/shovel/cl_shovel.lua
	trace: addons/zeros_goldwasher/lua/autorun/zgw_load.lua:48: in function 'LoadFiles'
	addons/zeros_goldwasher/lua/autorun/zgw_load.lua:77: in function 'Initialize'
	addons/zeros_goldwasher/lua/autorun/zgw_load.lua:125: in function <addons/zeros_goldwasher/lua/autorun/zgw_load.lua:95>
]]

/*
    Addon id: fc93877c-2829-457a-90c5-e9b83cb3a3e8
    Version: v1.1.5 (stable)
*/

if SERVER then return end
zgw = zgw or {}
zgw.Shovel = zgw.Shovel or {}

function zgw.Shovel.Initialize(swep)
    swep:SetHoldType(swep.HoldType)
    swep.Wait = 1
end

function zgw.Shovel.Secondary(swep) end

function zgw.Shovel.Deploy(swep) end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 5fe487fb9242d8a4bfe4f2ad5f94c9c56743e3fe3d6b5657e9bee3dfa78c803e
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function zgw.Shovel.Holster(swep)
end

function zgw.Shovel.DrawHUD(swep)
end

function zgw.Shovel.Think(swep)
end

function zgw.Shovel.Reload(swep)
end

function zgw.Shovel.Primary(swep)
    if not IsValid(swep) then return end
    if swep:GetNextPrimaryFire() > CurTime() then return end
    if not IsFirstTimePredicted() then return end

    if CurTime() < (swep.Wait or 1) then
        return
    end

    swep.Wait = CurTime() + 0.9
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- d5a7cae7b897b1e9d0f3b6278267dcf9f15fb8cba7ce26619ff3d9508fdf84f3

    if IsValid(swep:GetOwner()) then
        swep:GetOwner():SetAnimation(PLAYER_ATTACK1)
    end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 39350e8cd2ff69783bd74a83de8053cb76fb3be04aefe386381d80776547757a
