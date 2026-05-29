--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_bunker/lua/weapons/weapon_bunker_pioche/shared.lua
	trace: [C]
]]

if CLIENT then
	SWEP.PrintName = "Pioche Bunker" -- For english translate this to Pickaxe
	SWEP.Slot = 1
	SWEP.SlotPos = 5
	SWEP.DrawAmmo = false
	SWEP.DrawCrosshair = false
end

-- Variables that are used on both client and server
SWEP.Author = ""
SWEP.Instructions = "Clic gauche pour détruire les rochers" -- For english translate this to Left click to destroy rocks
SWEP.Contact = ""
SWEP.Purpose = ""
SWEP.ViewModelFOV = 62
SWEP.ViewModelFlip = false
SWEP.ViewModel = Model("models/weapons/hl2meleepack/v_pickaxe.mdl")
SWEP.WorldModel = Model("models/weapons/hl2meleepack/w_pickaxe.mdl")
SWEP.HoldType = "melee"
SWEP.UseHands = true
SWEP.Spawnable = true
SWEP.AdminOnly = true
SWEP.Category = "[LYG] Bunker"
SWEP.Sound = Sound("physics/wood/wood_box_impact_hard3.wav")
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Automatic = false
SWEP.Primary.ClipSize = -1
SWEP.Primary.Damage = 1
SWEP.Primary.Delay = 0.5
SWEP.Primary.Ammo = ""

--[[-------------------------------------------------------
Name: SWEP:Initialize()
Desc: Called when the weapon is first loaded
---------------------------------------------------------]]
function SWEP:Initialize()
	self:SendWeaponAnim(ACT_VM_HOLSTER)
end

function SWEP:DoHitEffects()
	local owner = self:GetOwner()

	local trace = owner:GetEyeTraceNoCursor()

	if (trace.Hit or trace.HitWorld) and owner:GetShootPos():DistToSqr(trace.HitPos) <= 4096 then
		self:SendWeaponAnim(ACT_VM_HITCENTER)
		self:EmitSound("weapons/crossbow/hitbod2.wav")
	else
		self:SendWeaponAnim(ACT_VM_MISSCENTER)
		self:EmitSound("npc/vort/claw_swing2.wav")
	end
end

function SWEP:DoAnimations(idle)
	if (not idle) then
		self:GetOwner():SetAnimation(PLAYER_ATTACK1)
	end
end

--[[-------------------------------------------------------
Name: SWEP:PrimaryAttack()
Desc: +attack1 has been pressed
---------------------------------------------------------]]
function SWEP:PrimaryAttack()
	self:SetNextPrimaryFire(CurTime() + self.Primary.Delay)
	self:DoAnimations()
	self:DoHitEffects()

	if SERVER then
		local owner = self:GetOwner()

		if owner.LagCompensation then
			owner:LagCompensation(true)
		end

		local trace = owner:GetEyeTraceNoCursor()

		if (owner:GetShootPos():DistToSqr(trace.HitPos) <= 4096) and IsValid(trace.Entity) then
			owner:FireBullets({
				Spread = Vector(0, 0, 0),
				Damage = 1,
				Tracer = 0,
				Force = 1,
				Num = 1,
				Src = owner:GetShootPos(),
				Dir = owner:GetAimVector()
			})
		end

		if owner.LagCompensation then
			owner:LagCompensation(false)
		end
	end
end

function SWEP:Holster()
	return true
end

function SWEP:Think()
end

function SWEP:DrawHUD()
end

function SWEP:SecondaryAttack()
end