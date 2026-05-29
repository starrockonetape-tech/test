--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/enchanced-sweps/lua/weapons/dsr_medkit.lua
	trace: [C]
]]


AddCSLuaFile()

SWEP.PrintName = "Med Kit" -- change the name
SWEP.Author = "Brickwall"
SWEP.Instructions = "Left click to heal others, right click to self heal"

SWEP.Category = "Enhanced SWEPs" -- change the name


SWEP.Slot = 4
SWEP.SlotPos = 0

SWEP.Spawnable = true

SWEP.ViewModel = Model("models/sterling/c_enhanced_firstaidkit.mdl") -- just change the model 
SWEP.WorldModel = Model("models/sterling/w_enhanced_firstaidkit.mdl")
SWEP.ViewModelFOV = 85
SWEP.UseHands = true

SWEP.Primary.Recoil = 0
SWEP.Primary.ClipSize = -1
SWEP.Primary.DefaultClip = 1
SWEP.Primary.Automatic = false
SWEP.Primary.Delay = 0.1
SWEP.Primary.Ammo = "none"

SWEP.Secondary.Recoil = 0
SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = 1
SWEP.Secondary.Automatic = false
SWEP.Secondary.Delay = 0.3
SWEP.Secondary.Ammo = "none"

SWEP.DrawAmmo = false
SWEP.Base = "weapon_base"

function SWEP:Initialize()
	self:SetWeaponHoldType("pistol")
	self.stickRange = 90
end

function SWEP:SetupDataTables()
	self:NetworkVar( "Int", 0, "HealTime" )
	self:NetworkVar( "Entity", 0, "Target" )
end

function SWEP:PrimaryAttack()
	if (self:GetHealTime() > 0 or IsValid(self:GetTarget())) then return end

	self:SetNextPrimaryFire(CurTime() + .1)
	self:SetNextSecondaryFire(CurTime() + .1)

	local ent = self.Owner:getEyeSightHitEntity(100, 90, function(p)
		return p ~= self.Owner and p:IsPlayer() and p:Alive() and p:IsSolid()
	end)

	if not IsValid(ent) or not ent:IsPlayer() or ent:Health() >= ent:GetMaxHealth() then return end

	self:SendWeaponAnim(ACT_VM_PRIMARYATTACK)

	self:SetHealTime(CurTime() + 4)
	self:SetTarget(ent)
end

function SWEP:ResetHealing()
	self:SetTarget(nil)
	self:SetHealTime(0)
end

function SWEP:FinishHealing()
	if CLIENT then return end

	self:SetHealTime(0)

	local victim = self:GetTarget()
	self:SetTarget(nil)

	if not IsValid(victim) then return end

	if victim == self.Owner then
		victim:SetHealth(math.min(victim:Health() + math.random(5, 13), victim:GetMaxHealth()))
		return
	end
	victim:SetHealth(math.min(victim:Health() + math.random(18, 23), victim:GetMaxHealth()))
end

function SWEP:SecondaryAttack()
	if (self:GetHealTime() > 0 or IsValid(self:GetTarget())) then return end

	if (self.Owner:Health() >= self.Owner:GetMaxHealth()) then return end

	self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)
	self:SetNextPrimaryFire(CurTime() + .1)
	self:SetNextSecondaryFire(CurTime() + .1)

	self:SetHealTime(CurTime() + 4)
	self:SetTarget(self.Owner)
end

function SWEP:Think()
	if (self:GetHealTime() ~= 0 and self:GetTarget() and CurTime() >= self:GetHealTime()) then
		self:FinishHealing()
	end

	if (self:GetHealTime() ~= 0 and self:GetTarget()) then
		if (IsValid(self:GetTarget()) and self:GetTarget() ~= self.Owner) then
			self.Owner:LagCompensation(true)
			local trace = util.QuickTrace(self.Owner:EyePos(), self.Owner:GetAimVector() * 90, {self.Owner})
			self.Owner:LagCompensation(false)
			local ent = trace.Entity

			if (ent ~= self:GetTarget()) then
				self:ResetHealing()
			end
		elseif (not IsValid(self:GetTarget())) then
			self:ResetHealing()
		end
	end
end