--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_gendarmerie/lua/weapons/lyg_fine_list_gm/shared.lua
	trace: [C]
]]

if CLIENT then
	SWEP.PrintName = "Carnet d'amendes"
	SWEP.Slot = 1
	SWEP.SlotPos = 5
	SWEP.DrawAmmo = false
	SWEP.DrawCrosshair = false
end



SWEP.Author = ""
SWEP.Instructions = "Clic gauche pour ouvrire la fine list"
SWEP.Contact = ""
SWEP.Purpose = ""
SWEP.ViewModelFOV = 62
SWEP.ViewModelFlip = false
SWEP.ViewModel = Model("models/anthon/c_drone_controller.mdl")
SWEP.WorldModel = Model("models/anthon/w_drone_controller.mdl")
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
SWEP.Primary.Ammo = ""
SWEP.NextPrimaryAttack = 0
SWEP.PrimaryDelay = 5

--[[-------------------------------------------------------
Name: SWEP:PrimaryAttack()
Desc: +attack1 has been pressed
---------------------------------------------------------]]



function SWEP:PrimaryAttack()
	if SERVER then
		if CurTime() < self.NextPrimaryAttack then return end
		self.NextPrimaryAttack = CurTime() + self.PrimaryDelay

		local maxDistance = 1000
		local owner = self:GetOwner()
		local trace = owner:GetEyeTrace()

		if trace.Entity and trace.Entity:IsPlayer() and trace.HitPos:Distance(owner:GetPos()) <= maxDistance then
			local targetPlayer = trace.Entity
			LYGGMEP:GetFineList(owner, targetPlayer)
		end
	end
end


function SWEP:Reload()
    if SERVER then
        local owner = self:GetOwner()
        local trace = owner:GetEyeTrace()

        if trace.Entity and trace.Entity:IsVehicle() and trace.HitPos:Distance(owner:GetPos()) <= 1000 then
            local vehicleOwner = trace.Entity:CPPIGetOwner()
            if IsValid(vehicleOwner) and vehicleOwner:IsPlayer() then
                vehicleOwner:ChatPrint("Votre véhicule a été envoyé à la fourrière.")
            end

            trace.Entity:Remove()
        end
    end
end



function SWEP:Holster()
	return true
end

function SWEP:SecondaryAttack()
end
