--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/svmod/lua/weapons/sv_spikestrip_spawner/shared.lua
	trace: addons/svmod/lua/weapons/sv_spikestrip_spawner/cl_init.lua:1: in main chunk
]]

SWEP.Category        = "SVMod"
SWEP.PrintName       = "Spike Strip"
SWEP.Instructions    = "Left click to deploy spike strips, Right click to collect them."
SWEP.ViewModel       = "models/weapons/v_bugbait.mdl"
SWEP.WorldModel      = "models/weapons/v_bugbait.mdl"
SWEP.HoldType        = "normal"
SWEP.UseHands        = true
SWEP.Spawnable       = true
SWEP.AdminOnly       = true
SWEP.Slot            = 2
SWEP.SlotPos         = 2
SWEP.DrawAmmo        = false
SWEP.UseLimit        = 3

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

SWEP.Sequence        = 0
SWEP.ShowViewModel   = true
SWEP.ShowWorldModel  = false

function SWEP:Initialize()
	self:SetWeaponHoldType(self.HoldType)
end

