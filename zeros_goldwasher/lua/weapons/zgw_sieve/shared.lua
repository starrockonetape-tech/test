--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_goldwasher/lua/weapons/zgw_sieve/shared.lua
	trace: addons/zeros_goldwasher/lua/weapons/zgw_sieve/cl_init.lua:6: in main chunk
]]

/*
    Addon id: fc93877c-2829-457a-90c5-e9b83cb3a3e8
    Version: v1.1.5 (stable)
*/

SWEP.PrintName = "Sieve Pan"
SWEP.Author = "Zero"
SWEP.Instructions = "Left Mouse Button to wash dirt. Right Mouse Button to collect dirt. Reload to drop gold."
SWEP.Contact = ""
SWEP.Purpose = "Used to wash dirt."
SWEP.AdminSpawnable = false
SWEP.Spawnable = true
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 39350e8cd2ff69783bd74a83de8053cb76fb3be04aefe386381d80776547757a
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 5fe487fb9242d8a4bfe4f2ad5f94c9c56743e3fe3d6b5657e9bee3dfa78c803e

SWEP.AutomaticFrameAdvance = true
SWEP.ViewModelFOV = 90
SWEP.ViewModel = "models/zerochain/props_goldwash/zgw_v_sieve.mdl"
SWEP.WorldModel = "models/zerochain/props_goldwash/zgw_w_sieve.mdl"
SWEP.UseHands = true

SWEP.AutoSwitchTo = false
SWEP.AutoSwitchFrom = false
SWEP.Slot = 3
SWEP.SlotPos = 15
SWEP.HoldType = "duel"
SWEP.FiresUnderwater = true
SWEP.Weight = 1
SWEP.DrawCrosshair = true
SWEP.Category = "Zeros GoldWasher"
SWEP.DrawAmmo = false
SWEP.base = "weapon_base"
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

SWEP.Primary.ClipSize = -1
SWEP.Primary.DefaultClip = -1
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "none"
SWEP.Primary.Recoil = 1
SWEP.Primary.Delay = 0.25

SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1
SWEP.Secondary.Automatic = false
SWEP.Secondary.Ammo = "none"
SWEP.Secondary.Recoil = 1
SWEP.Secondary.Delay = 1
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

SWEP.DisableDuplicator = true

if CLIENT then
	SWEP.WepSelectIcon = surface.GetTextureID("zerochain/zgw/vgui/zgw_vgui_sieve")
	SWEP.BounceWeaponIcon = false
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 5fe487fb9242d8a4bfe4f2ad5f94c9c56743e3fe3d6b5657e9bee3dfa78c803e


function SWEP:SetupDataTables()
	self:NetworkVar("Int", 0, "Dirt")
	self:NetworkVar("Int", 1, "GoldRatio")
	self:NetworkVar("Int", 2, "Gold")

	if SERVER then
		self:SetDirt(0)
		self:SetGoldRatio(0)
		self:SetGold(0)
	end
end
