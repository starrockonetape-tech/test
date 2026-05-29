--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_googles/lua/weapons/hitman_googles/shared.lua
	trace: [C]
]]

AddCSLuaFile()
local BaseClass = baseclass.Get("bobs_scoped_base")

-- Variables that are used on both client and server
SWEP.Gun = "hitman_googles" -- must be the name of your swep
SWEP.Category = "[LYG] DJTB Items"
SWEP.Author = "DJTB"
SWEP.Contact = ""
SWEP.Purpose = ""
SWEP.Instructions = "Tueur à gages"
SWEP.MuzzleAttachment = "1" -- Should be "1" for CSS models or "muzzle" for hl2 models
SWEP.ShellEjectAttachment = "2" -- Should be "2" for CSS models or "1" for hl2 models
SWEP.PrintName = "Jumelles" -- Weapon name (Shown on HUD)	
SWEP.Slot = 4 -- Slot in the weapon selection menu
SWEP.SlotPos = 35 -- Position in the slot
SWEP.DrawAmmo = true -- Should draw the default HL2 ammo counter
SWEP.DrawWeaponInfoBox = false -- Should draw the weapon info box
SWEP.BounceWeaponIcon = false -- Should the weapon icon bounce?
SWEP.DrawCrosshair = false -- Set false if you want no crosshair from hip
SWEP.Weight = 50 -- Rank relative ot other weapons. bigger is better
SWEP.AutoSwitchTo = true -- Auto switch to if we pick it up
SWEP.AutoSwitchFrom = true -- Auto switch from if you pick up a better weapon
SWEP.XHair = false -- Used for returning crosshair after scope. Must be the same as DrawCrosshair
SWEP.HoldType = "camera"
SWEP.ViewModelFOV = 70
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/v_invisib.mdl" -- Weapon view model
SWEP.WorldModel = "models/weapons/w_binos.mdl" -- Weapon world model
SWEP.Base = "bobs_scoped_base"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.Primary.ClipSize		= -1
SWEP.Primary.DefaultClip	= -1
SWEP.Primary.Automatic		= true
SWEP.Primary.Ammo			= "none"
SWEP.Secondary.ScopeZoom = 5
SWEP.Secondary.UseParabolic = false -- Choose your scope type, 
SWEP.Secondary.UseACOG = false
SWEP.Secondary.UseMilDot = true
SWEP.Secondary.UseSVD = false
SWEP.Secondary.UseElcan = false
SWEP.Secondary.UseGreenDuplex = false
SWEP.data = {} --The starting firemode
SWEP.data.ironsights = 1
SWEP.ScopeScale = 1
-- enter iron sight info and bone mod info below
SWEP.IronSightsPos = Vector(-3.589, -8.867, -4.124)
SWEP.IronSightsAng = Vector(50.353, 17.884, -19.428)
SWEP.SightsPos = Vector(-3.589, -8.867, -4.124)
SWEP.SightsAng = Vector(50.353, 17.884, -19.428)
SWEP.RunSightsPos = Vector(0, 0, 0)
SWEP.RunSightsAng = Vector(-21.994, 0, 0)

SWEP.ViewModelBoneMods = {
	["l-ring-low"] = {
		scale = Vector(1, 1, 1),
		pos = Vector(0, 0, 0),
		angle = Angle(-19.507, 0, 0)
	},
	["r-index-mid"] = {
		scale = Vector(1, 1, 1),
		pos = Vector(0, 0, 0),
		angle = Angle(-71.792, 0, 0)
	},
	["r-middle-low"] = {
		scale = Vector(1, 1, 1),
		pos = Vector(0, 0, 0),
		angle = Angle(-21.483, 1.309, 0)
	},
	["l-upperarm-movement"] = {
		scale = Vector(1, 1, 1),
		pos = Vector(0, 0, -0.88),
		angle = Angle(0, 0, 0)
	},
	["Da Machete"] = {
		scale = Vector(1, 1, 1),
		pos = Vector(0, 0.263, -1.826),
		angle = Angle(0, 0, 0)
	},
	["r-ring-low"] = {
		scale = Vector(1, 1, 1),
		pos = Vector(0, 0, 0),
		angle = Angle(-17.507, 0, 0)
	},
	["r-pinky-mid"] = {
		scale = Vector(1, 1, 1),
		pos = Vector(0, 0, 0),
		angle = Angle(-47.32, 0, 0)
	},
	["r-ring-mid"] = {
		scale = Vector(1, 1, 1),
		pos = Vector(0, 0, 0),
		angle = Angle(-54.065, 0, 0)
	},
	["r-index-low"] = {
		scale = Vector(1, 1, 1),
		pos = Vector(0, 0, 0),
		angle = Angle(-49.646, 0, 0)
	},
	["r-thumb-tip"] = {
		scale = Vector(1, 1, 1),
		pos = Vector(0, 0, 0),
		angle = Angle(-17.666, 0, 0)
	},
	["r-upperarm-movement"] = {
		scale = Vector(1, 1, 1),
		pos = Vector(7.394, 2.101, -9.54),
		angle = Angle(-10.502, -12.632, 68.194)
	},
	["r-pinky-low"] = {
		scale = Vector(1, 1, 1),
		pos = Vector(0, 0, 0),
		angle = Angle(-21.526, 0, 0)
	},
	["r-middle-mid"] = {
		scale = Vector(1, 1, 1),
		pos = Vector(0, 0, 0),
		angle = Angle(-37.065, 0, 0)
	},
	["r-thumb-mid"] = {
		scale = Vector(1, 1, 1),
		pos = Vector(0, 0, 0),
		angle = Angle(-4.816, 18.775, -30.143)
	},
	["l-index-low"] = {
		scale = Vector(1, 1, 1),
		pos = Vector(0, 0, 0),
		angle = Angle(-49.646, 0, 0)
	},
	["r-thumb-low"] = {
		scale = Vector(1, 1, 1),
		pos = Vector(0, 0, 0),
		angle = Angle(-0.982, 0, 0)
	}
}

SWEP.VElements = {
	["binos"] = {
		type = "Model",
		model = "models/weapons/binos.mdl",
		bone = "r-thumb-low",
		rel = "",
		pos = Vector(3.907, -0.109, -1.125),
		angle = Angle(-2.829, 27.281, 105.791),
		size = Vector(0.5, 0.5, 0.5),
		color = Color(255, 255, 255, 255),
		surpresslightning = false,
		material = "",
		skin = 0,
		bodygroup = {}
	}
}

SWEP.NextShoot = 0

function SWEP:Initialize()
	BaseClass.Initialize(self)
	if CLIENT then
		self.WepSelectIcon = surface.GetTextureID("weapons/swep")
	end
end

function SWEP:PrimaryAttack()
	if not IsFirstTimePredicted() then return end

	local owner = self:GetOwner()

	if not owner:IsPlayer() or not owner:hasHit() or self.NextShoot > CurTime() then return end

	local tr = owner:GetEyeTrace()

	if not IsValid(tr.Entity) or not tr.Entity:IsPlayer() then return end

	self:SetNextPrimaryFire(CurTime() + 20)
	self.NextShoot = CurTime() + 20

	if SERVER then return end

	local trEntTbl = {tr.Entity}

	if owner:getHitTarget() == tr.Entity then
		chat.AddText(color_white, "[Jumelles] ", color_green, "Cible repérée ! Elle est marquée pendant 10 secondes.")

		hook.Add("PreDrawHalos", "hitman_googles", function()
			halo.Add(trEntTbl, color_green, 2, 2, 5)
		end)

		timer.Simple(10, function()
			hook.Remove("PreDrawHalos", "hitman_googles")
		end)

		return
	end

	chat.AddText(color_white, "[Jumelles] ", color_red, "Cet individu n'est pas votre cible ! Réessayez dans 20 secondes.")

	hook.Add("PreDrawHalos", "hitman_googles", function()
		halo.Add(trEntTbl, color_red, 2, 2, 5)
	end)

	timer.Simple(3, function()
		hook.Remove("PreDrawHalos", "hitman_googles")
	end)
end