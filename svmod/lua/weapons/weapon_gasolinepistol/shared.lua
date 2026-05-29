--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/svmod/lua/weapons/weapon_gasolinepistol/shared.lua
	trace: addons/svmod/lua/weapons/weapon_gasolinepistol/cl_init.lua:1: in main chunk
]]

SWEP.PrintName = "Filler pistol"
SWEP.Category = "SVMod"
SWEP.Author = "TomLaVachette"
SWEP.Contact = "From workshop page only!"
SWEP.Instructions = ""

SWEP.ViewModel = "models/kaesar/kaesar_weapons/c_petrolgun.mdl"
SWEP.ViewModelFOV = 80
SWEP.WorldModel = "models/kaesar/kaesar_weapons/w_petrolgun.mdl"
SWEP.UseHands = true
SWEP.HoldType = "slam"

SWEP.Spawnable = false

SWEP.Primary = {
	ClipSize = -1,
	DefaultClip = -1,
	Automatic = false,
	Ammo = "none"
}

SWEP.Secondary = {
	ClipSize = -1,
	DefaultClip = -1,
	Automatic = false,
	Ammo = "none"
}