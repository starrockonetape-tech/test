--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_goldwasher/lua/weapons/zgw_sieve/cl_init.lua
	trace: [C]
]]

/*
    Addon id: fc93877c-2829-457a-90c5-e9b83cb3a3e8
    Version: v1.1.5 (stable)
*/

include("shared.lua")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 5fe487fb9242d8a4bfe4f2ad5f94c9c56743e3fe3d6b5657e9bee3dfa78c803e

function SWEP:Initialize()
	zgw.Sieve.Initialize(self)
end

function SWEP:SecondaryAttack()
	zgw.Sieve.Secondary(self)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

function SWEP:PrimaryAttack()
	zgw.Sieve.Primary(self)
end

function SWEP:Deploy()
	zgw.Sieve.Deploy(self)
end

function SWEP:Holster(swep)
	zgw.Sieve.Holster(self)
end

function SWEP:Reload()
	zgw.Sieve.Reload(self)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 39350e8cd2ff69783bd74a83de8053cb76fb3be04aefe386381d80776547757a
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 5fe487fb9242d8a4bfe4f2ad5f94c9c56743e3fe3d6b5657e9bee3dfa78c803e

function SWEP:DrawHUD()
	zgw.Sieve.DrawHUD(self)
end

function SWEP:Think()
	zgw.Sieve.Think(self)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function SWEP:PostDrawViewModel(vm, weapon, ply)
	zgw.Sieve.PostDrawViewModel(vm, weapon, ply)
end
