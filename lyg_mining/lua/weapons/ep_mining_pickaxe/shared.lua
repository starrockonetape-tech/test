--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_mining/lua/weapons/ep_mining_pickaxe/shared.lua
	trace: [C]
]]

AddCSLuaFile()

SWEP.PrintName = "Pickaxe"
SWEP.Category = "[EP] Mining"
SWEP.Author = "Evan Pole"
SWEP.Purpose = ""

SWEP.Slot = 0
SWEP.SlotPos = 4

SWEP.Spawnable = true

SWEP.ViewModel = "models/jimmytxi/lpdrp/minerais/c_pioche.mdl"
SWEP.WorldModel = "models/jimmytxi/lpdrp/minerais/w_pioche.mdl"
SWEP.ViewModelFOV = 54
SWEP.DrawAmmo = false

SWEP.UseHands = true
SWEP.Primary.ClipSize = -1
SWEP.Primary.DefaultClip = -1
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "none"

local defaultColor = Vector(1, 0, 0)

function SWEP:Initialize()
    self:SetHoldType("grenade")
end

function SWEP:CanPrimaryAttack() end
function SWEP:CanSecondaryAttack() end

function SWEP:DoHitEffects()
    local owner = self:GetOwner()
    local trace = owner:GetEyeTraceNoCursor()

    if (trace.Hit or trace.HitWorld) and owner:GetShootPos():DistToSqr(trace.HitPos) <= 4096 then
        self:SendWeaponAnim(ACT_VM_HITCENTER)
        self:EmitSound("weapons/crossbow/hitbod2.wav")

        local effectData = EffectData()
        effectData:SetOrigin(trace.HitPos)
        effectData:SetNormal(trace.HitNormal)
        effectData:SetScale(1)
        util.Effect("GlassImpact", effectData)
    else
        self:SendWeaponAnim(ACT_VM_MISSCENTER)
        self:EmitSound("npc/vort/claw_swing2.wav")
    end
end

function SWEP:DoAnimations(idle)
    if not idle then
        self:GetOwner():SetAnimation(PLAYER_ATTACK1)
    end
end

function SWEP:PrimaryAttack()
    self:SetNextPrimaryFire(CurTime() + 0.7)
    self:DoAnimations()
    self:DoHitEffects()

    local owner = self:GetOwner()
    local viewModel = owner:GetViewModel()
    if not IsValid(viewModel) then return end

    local sequence = viewModel:LookupSequence("mine")
    viewModel:SendViewModelMatchingSequence(sequence)

    if SERVER then
        owner:LagCompensation(true)

        local trace = owner:GetEyeTraceNoCursor()
        if owner:GetShootPos():DistToSqr(trace.HitPos) <= 4096 and IsValid(trace.Entity) then
            owner:FireBullets({
                Spread = Vector(0, 0, 0),
                Damage = 0,
                Tracer = 0,
                Force = 1,
                Num = 1,
                Src = owner:GetShootPos(),
                Dir = owner:GetAimVector()
            })
        end
        owner:LagCompensation(false)
    end
end

