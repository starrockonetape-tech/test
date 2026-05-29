--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/enchanced-sweps/lua/weapons/dsr_taser.lua
	trace: [C]
]]

AddCSLuaFile()

SWEP.PrintName = "Taser" -- change the name
SWEP.Author = "Brickwall"
SWEP.Instructions = "Left click to tase a player"

SWEP.Category = "Enhanced SWEPs" -- change the name


SWEP.Slot = 1
SWEP.SlotPos = 1

SWEP.Spawnable = true

SWEP.ViewModel = Model("models/sterling/c_enhanced_taser.mdl") -- just change the model 
SWEP.WorldModel = Model("models/sterling/w_enhanced_taser.mdl")
SWEP.ViewModelFOV = 85
SWEP.UseHands = true

SWEP.Primary.Sound = Sound("Weapon_Deagle.Single")
SWEP.Primary.Recoil = 5.1
SWEP.Primary.Damage = 25
SWEP.Primary.NumShots = 1
SWEP.Primary.Cone = 0.01
SWEP.Primary.ClipSize = 1
SWEP.Primary.Delay = 0.3
SWEP.Primary.DefaultClip = 999
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "stungun"

SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1
SWEP.Secondary.Automatic = true
SWEP.Secondary.Ammo = "none"

SWEP.DrawAmmo = true
SWEP.Base = "weapon_base"

game.AddAmmoType({
	name = "stungun",
	dmgtype = DMG_GENERIC,
	tracer = TRACER_NONE,
	plydmg = 0,
	npcdmg = 0,
	force = 0,
	minsplash = 0,
	maxsplash = 0
})

if CLIENT then
	language.Add("stungun_ammo", "Stungun Cartridge")
end

sound.Add({
	name = "bes_taser",
	channel = CHAN_STATIC,
	volume = 1,
	level = 80,
	pitch = {95, 110},
	sound = "ambient/energy/electric_loop.wav"
})

function SWEP:Initialize()
	self:SetWeaponHoldType("pistol")
end

function SWEP:PrimaryAttack()
	if self:Clip1() <= 0 then return end
	self:SendWeaponAnim(ACT_VM_PRIMARYATTACK_1)
	self:TakePrimaryAmmo(1)

	self.Owner:LagCompensation(true)
	local tr = util.TraceLine(util.GetPlayerTrace(self.Owner))
	self.Owner:LagCompensation(false)

	local effectdata = EffectData()
	effectdata:SetOrigin(tr.HitPos)
	effectdata:SetStart(self.Owner:GetShootPos())
	effectdata:SetAttachment(1)
	effectdata:SetEntity(self)
	util.Effect("ToolTracer", effectdata)

	self:EmitSound("npc/turret_floor/shoot1.wav", 100, 100)

	if not IsValid(tr.Entity) or not tr.Entity:IsPlayer() or tr.Entity:GetNWBool("BES_TASERED") or tr.Entity:GetPos():DistToSqr(self:GetPos()) > 400000 then return end
	local UserID = tr.Entity:UserID()

	timer.Create("BES_TIMER_TASER_" .. UserID, 1, 0, function()
		if (tr.Entity and IsValid(tr.Entity) and tr.Entity:IsPlayer() and tr.Entity:GetNWBool("BES_TASERED")) then
			tr.Entity:DoCustomAnimEvent(PLAYERANIMEVENT_CUSTOM_GESTURE, table.Random({117, 119, 124}))
		else
			timer.Remove("BES_TIMER_TASER_" .. UserID)
		end
	end)

	if SERVER then
		tr.Entity:EmitSound("bes_taser")
		tr.Entity:SetNWBool("BES_TASERED", true)
		tr.Entity:AddFlags(FL_FROZEN)
		tr.Entity:SetMoveType(MOVETYPE_NONE)

		net.Start("BES_TASERED")
		net.Send(tr.Entity)

		timer.Simple(10, function()
			if (tr.Entity and IsValid(tr.Entity) and tr.Entity:IsPlayer() and tr.Entity:GetNWBool("BES_TASERED")) then
				tr.Entity:RemoveFlags(FL_FROZEN)
				tr.Entity:SetMoveType(MOVETYPE_WALK)

				tr.Entity:SetNWBool("BES_TASERED", false)
				tr.Entity:StopSound("bes_taser")
			end
		end)
	end
end

function SWEP:SecondaryAttack() end

function SWEP:Reload()
	self:DefaultReload(ACT_VM_RELOAD)
end