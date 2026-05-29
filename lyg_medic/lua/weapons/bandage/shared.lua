--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_medic/lua/weapons/bandage/shared.lua
	trace: [C]
]]

SWEP.ViewModelFlip 			= false
SWEP.UseHands				= true
SWEP.ViewModel 				= "models/medicmod/bandage/v_bandage.mdl"
SWEP.WorldModel 			= "models/medicmod/bandage/w_bandage.mdl"
SWEP.Author					= "Vernatus & Evan P"
SWEP.Instructions			= "Click to attack"

SWEP.Spawnable				= true
SWEP.AdminSpawnable			= true

SWEP.Primary.Damage		 = 2
SWEP.Primary.ClipSize		= -1
SWEP.Primary.DefaultClip	= -1
SWEP.Primary.Automatic		= false
SWEP.Primary.Ammo			= "none"
SWEP.Primary.Delay 			= 2

SWEP.Secondary.ClipSize		= -1
SWEP.Secondary.DefaultClip	= -1
SWEP.Secondary.Automatic	= false
SWEP.Secondary.Ammo			= "none"
SWEP.Secondary.Delay 			= 2

SWEP.Category 				= "[LYG] Medic"
SWEP.PrintName				= "Bandage"
SWEP.Slot					= 1
SWEP.SlotPos				= 1
SWEP.DrawAmmo				= false
SWEP.DrawCrosshair			= true



function SWEP:SecondaryAttack()

	self.Weapon:SetNextSecondaryFire( CurTime() + self.Secondary.Delay )
	self.Weapon:SendWeaponAnim( ACT_VM_SECONDARYATTACK )
	
	if SERVER then
		timer.Simple(1.3, function() if not IsValid(self) then return end self:Remove() end)

		local ply = self.Owner
		if ply:Health() == ply:GetMaxHealth() then return end
		local healtoset = ply:GetMaxHealth() - ply:Health()
	
		if healtoset > 20 then 
			ply:SetHealth(ply:Health() + 20)
		else 
			ply:SetHealth(100)
		end
	end
	
end

function SWEP:ShouldDropOnDie()
	return false
end

function SWEP:Reload()
end 

function SWEP:PrimaryAttack()
	
	self.Weapon:SetNextPrimaryFire( CurTime() + self.Primary.Delay )

	local ent = self.Owner:GetEyeTrace().Entity
	
	if not IsValid( self.Owner ) then return end
	if not IsValid(ent) or ent:GetPos():Distance( self.Owner:GetPos() ) > 200 then return end
	
	if ent:IsPlayer() then

		self.Weapon:SendWeaponAnim( ACT_VM_PRIMARYATTACK )

		if SERVER then

			local ply = ent
			if ply:Health() == ply:GetMaxHealth() then return end
			local healtoset = ply:GetMaxHealth() - ply:Health()
		
			if healtoset > 20 then 
				ply:SetHealth(ply:Health() + 20)
			else 
				ply:SetHealth(100)
			end

			self.Owner:SetAnimation( PLAYER_ATTACK1 )
			timer.Simple(1.3, function() if not IsValid(self) then return end self:Remove() end)
		end
		
	
	
	end
	
end

function SWEP:Deploy()
   return true
end

function SWEP:Initialize()
	self:SetHoldType( "pistol" )
end

function SWEP:Holster()
	return true
end