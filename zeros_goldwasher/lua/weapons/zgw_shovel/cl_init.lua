--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_goldwasher/lua/weapons/zgw_shovel/cl_init.lua
	trace: [C]
]]

/*
    Addon id: fc93877c-2829-457a-90c5-e9b83cb3a3e8
    Version: v1.1.5 (stable)
*/

include("shared.lua")
function SWEP:Initialize()
	zgw.Shovel.Initialize(self)
end

function SWEP:SecondaryAttack()
	zgw.Shovel.Secondary(self)
end

function SWEP:PrimaryAttack()
	zgw.Shovel.Primary(self)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- d5a7cae7b897b1e9d0f3b6278267dcf9f15fb8cba7ce26619ff3d9508fdf84f3

function SWEP:Deploy()
	zgw.Shovel.Deploy(self)
end

function SWEP:Holster(swep)
	zgw.Shovel.Holster(self)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 5fe487fb9242d8a4bfe4f2ad5f94c9c56743e3fe3d6b5657e9bee3dfa78c803e
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 4facbe9c2c330f6d4909153c5b13d5893553aa25685283361b572adeedc27bc2

function SWEP:Reload()
	zgw.Shovel.Reload(self)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

function SWEP:DrawHUD()
	zgw.Shovel.DrawHUD(self)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 4facbe9c2c330f6d4909153c5b13d5893553aa25685283361b572adeedc27bc2

function SWEP:Think()
	zgw.Shovel.Think(self)
end
