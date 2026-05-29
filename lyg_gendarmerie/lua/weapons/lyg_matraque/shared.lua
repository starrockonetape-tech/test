--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_gendarmerie/lua/weapons/lyg_matraque/shared.lua
	trace: [C]
]]

if CLIENT then
	SWEP.PrintName = "Matraque"
	SWEP.Slot = 1
	SWEP.SlotPos = 5
	SWEP.DrawAmmo = false
	SWEP.DrawCrosshair = false
end



SWEP.Author = ""
SWEP.Instructions = "Casser la gueule aux civils"
SWEP.Contact = ""
SWEP.Purpose = ""
SWEP.ViewModelFOV = 65
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/lygallex/bako/matraque/c_matraque.mdl"
SWEP.WorldModel = "models/lygallex/bako/matraque/w_matraque.mdl"
SWEP.HoldType = "melee"
SWEP.UseHands = true
SWEP.Spawnable = true
SWEP.AdminOnly = true
SWEP.Category = "[LYG] GM"
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Automatic = false
SWEP.Primary.ClipSize = -1
SWEP.Primary.Damage = 1
SWEP.Primary.Delay = 0.5
SWEP.Primary.Ammo = "none"
SWEP.NextPrimaryAttack = 0
SWEP.PrimaryDelay = 5

--[[-------------------------------------------------------
Name: SWEP:PrimaryAttack()
Desc: +attack1 has been pressed
---------------------------------------------------------]]
function SWEP:Initialize() 
	
	self:SetHoldType("grenade")
end

function SWEP:DoAnimations(idle)
    if not idle then
        self:GetOwner():SetAnimation(PLAYER_ATTACK1)
    end
end


function SWEP:PrimaryAttack()
	self:SetHoldType("grenade")
    self:SetNextPrimaryFire(CurTime() + 0.7)
	self:DoAnimations()

	local viewModel = self.Owner:GetViewModel()
	if not IsValid(viewModel) then return end
	local sequence = viewModel:LookupSequence("attack1")
	viewModel:SendViewModelMatchingSequence(sequence)
	if SERVER then
		local ply = self.Owner
		ply:LagCompensation(true)
		local tr = util.TraceLine({
            start = ply:GetShootPos(),
            endpos = ply:GetShootPos() + ply:GetAimVector() * 100,
            filter = ply
        })


        if tr.Hit and IsValid(tr.Entity) and tr.Entity:IsPlayer() then
            local hitPlayer = tr.Entity

            if IsValid(hitPlayer) then
                hitPlayer:ScreenFade(SCREENFADE.IN, Color(255, 255, 255, 255), 1, 0)
				hitPlayer:EmitSound("physics/body/body_medium_impact_hard1.wav") 
				local force = ply:GetAimVector() * 500
				force.z = 200  		
				hitPlayer:SetVelocity(force)
            end
        end
		ply:LagCompensation(false)
	end
end


function SWEP:Holster()
	return true
end

function SWEP:SecondaryAttack()
	self:SetHoldType("normal")
end
