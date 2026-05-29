--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_gendarmerie/lua/weapons/lyg_batteringram/shared.lua
	trace: [C]
]]

AddCSLuaFile()

SWEP.PrintName = "Bélier"
SWEP.Category = "[LYG] Gendarmerie"
SWEP.Author = "Evan Pole"
SWEP.Purpose = ""

SWEP.Slot = 0
SWEP.SlotPos = 4

SWEP.Spawnable = true

SWEP.ViewModel = "models/sterling/c_enhanced_batteringram.mdl"
SWEP.WorldModel = "models/sterling/w_enhanced_batteringram.mdl"
SWEP.ViewModelFOV = 70
SWEP.DrawAmmo = false

SWEP.UseHands = true
SWEP.Primary.ClipSize = -1
SWEP.Primary.DefaultClip = -1
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "none"

local defaultColor = Vector(1, 0, 0)
local breakDoorSound = "npc/vort/claw_swing2.wav"

function SWEP:Initialize()
    self:SetHoldType("crossbow")
end

function SWEP:CanPrimaryAttack() end
function SWEP:CanSecondaryAttack() end

function SWEP:DoAnimations(idle)
    if not idle then
        self:GetOwner():SetAnimation(PLAYER_ATTACK1)
    end
end


function SWEP:PrimaryAttack()
    self:SetNextPrimaryFire(CurTime() + 0.7)
    self:DoAnimations()

    if not SERVER then return end

    local ply = self:GetOwner()

    local viewModel = ply:GetViewModel()
    if not IsValid(viewModel) then return end
    ply:LagCompensation(true)

    local sequence = viewModel:LookupSequence("hit_attempt_02")
    viewModel:SendViewModelMatchingSequence(sequence)

    local trace = ply:GetEyeTrace()
    
    
    if trace.Hit and IsValid(trace.Entity) and trace.Entity:isDoor() and trace.HitPos:Distance(ply:GetShootPos()) <= 100 then
        local door = trace.Entity
        if door:isDoor() then
            timer.Simple(0.3, function()
                if IsValid(door) then
                    door:keysUnLock()
                    door:Fire("open", "", 0)
                    door:Fire("setanimation", "open", 0)
                    door:EmitSound(breakDoorSound)
                end
            end)
        end
    elseif trace.Entity.fadeIsToggled == false and trace.HitPos:Distance(ply:GetShootPos()) <= 100 then
        timer.Simple(0.5, function() 
            trace.Entity:fadeDoor()
        end)
    elseif trace.Entity:IsVehicle() and trace.HitPos:Distance(ply:GetShootPos()) <= 100 then
        if CLIENT then return false end

        local driver = trace.Entity:GetDriver()
        if not IsValid(driver) or not driver.ExitVehicle then return false end
    
        driver:ExitVehicle()
        trace.Entity:keysLock()
    
    end
    ply:LagCompensation(false)
end
