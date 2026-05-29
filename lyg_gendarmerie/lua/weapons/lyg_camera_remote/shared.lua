--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_gendarmerie/lua/weapons/lyg_camera_remote/shared.lua
	trace: [C]
]]

if CLIENT then
	SWEP.PrintName = "Caméra Remote"
	SWEP.Slot = 1
	SWEP.SlotPos = 5
	SWEP.DrawAmmo = false
	SWEP.DrawCrosshair = false
end

SWEP.Author = ""
SWEP.Instructions = "Clic gauche pour mettre une amandes"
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


--[[-------------------------------------------------------
Name: SWEP:PrimaryAttack()
Desc: +attack1 has been pressed
---------------------------------------------------------]]
function SWEP:PrimaryAttack()
	self:SetNextPrimaryFire(CurTime() + self.Primary.Delay)
	if SERVER then
		local ply = self:GetOwner()
		if not ply:isCP() then 
			LYGSendNotification(ply, "Vous n'êtes pas gendarme !")
			return
		end

		net.Start("LYGGM:CameraView")
			net.WriteInt(1, 32)
		net.Send(ply)
	end
end

function SWEP:Holster()
	return true
end

function SWEP:SecondaryAttack()
end
