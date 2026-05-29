--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_inventory/lua/weapons/inventory.lua
	trace: [C]
]]

AddCSLuaFile()

SWEP.Category = "[LYG] Inventaire"
SWEP.Author = "DJTB"
SWEP.Contact = "Steam"
SWEP.Spawnable = true

SWEP.PrintName = "Sac à dos"
SWEP.Purpose = "Stocke armes et entités"
SWEP.Instructions = "Clic gauche : Récupère\nClic droit : Ouvre le sac"
SWEP.Slot = 5
SWEP.SlotPos = 1
SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true

-- Variables that are used on both client and server
SWEP.ViewModel = ""
SWEP.WorldModel = ""
SWEP.UseHands = true

SWEP.Primary.ClipSize = -1
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = ""

SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1
SWEP.Secondary.Automatic = false
SWEP.Secondary.Ammo = ""

SWEP.delay = CurTime()

function SWEP:Initialize()
	self:SetHoldType("normal")
end

function SWEP:Holster()
	return true
end

function SWEP:Think()
end

function SWEP:PrimaryAttack()
	if CLIENT then return end

	local ply = self:GetOwner()
	local ent = ply:GetEyeTrace().Entity
	if not IsValid(ent) then return end

	LYGInv.storeItem(ply, ent)

	self:SetNextPrimaryFire(CurTime() + 2)
end

function SWEP:SecondaryAttack()
	if not CLIENT or CurTime() < self.delay then return end

	net.Start("LYGInv::FetchInv")
	net.SendToServer()

	self.delay = CurTime() + 2
end
