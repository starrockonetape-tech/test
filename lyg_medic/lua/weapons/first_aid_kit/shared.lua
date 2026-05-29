--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_medic/lua/weapons/first_aid_kit/shared.lua
	trace: [C]
]]

SWEP.ViewModelFlip 			= false
SWEP.UseHands				= true
SWEP.ViewModel 				= "models/medicmod/firstaidkit/v_firstaidkit.mdl"
SWEP.WorldModel 			= "models/medicmod/firstaidkit/w_firstaidkit.mdl"
SWEP.Author					= "Venatuss & Evan Pole"
SWEP.Instructions			= "Click to attack"

SWEP.Spawnable				= true
SWEP.AdminSpawnable			= true

SWEP.Primary.Damage		 = 2
SWEP.Primary.ClipSize		= -1
SWEP.Primary.DefaultClip	= -1
SWEP.Primary.Automatic		= false
SWEP.Primary.Ammo			= "none"
SWEP.Primary.Delay 			= 0.5

SWEP.Secondary.ClipSize		= -1
SWEP.Secondary.DefaultClip	= -1
SWEP.Secondary.Automatic	= false
SWEP.Secondary.Ammo			= "none"

SWEP.Category 				= "[LYG] Medic"
SWEP.PrintName				= "Sac de soins"
SWEP.Slot					= 1
SWEP.SlotPos				= 1
SWEP.DrawAmmo				= false
SWEP.DrawCrosshair			= true


function SWEP:SecondaryAttack()

	self:SetHoldType("normal")
	
	self:SendWeaponAnim( ACT_VM_PRIMARYATTACK )

	if SERVER then
		self.Owner:SetAnimation( PLAYER_ATTACK1 )
		timer.Simple(1, function() if not IsValid(self) then return end 
			self:Remove() 

			local bag = ents.Create("medic_bag")
			if IsValid(bag) then
				local ply = self.Owner
				bag:SetPos(ply:EyePos() + (ply:GetAimVector() * 40))
				bag:Spawn()
				bag:Activate()
			else
				DarkRP.notify(ply, 1, 4, "Erreur lors de la création de l'entité. mp evan pole avec l'erreur")
			end

		end)
	end

end


function SWEP:PrimaryAttack()
	if not IsValid(self.Owner) or not self.Owner:IsPlayer() then return end

	self:SetNextPrimaryFire(CurTime() + self.Primary.Delay)
	local ply = self.Owner

	if not IsValid(ply) or not ply:IsPlayer() then return end
	
	if SERVER then

 		if not EP.Medic.Config.TEAM[team.GetName(ply:Team())] then return end

		local weaponsToGive = EP.Medic.Config.FAK

		for _, weaponClass in ipairs(weaponsToGive) do
			if not ply:HasWeapon(weaponClass) then
				ply:Give(weaponClass)
			end
		end
	end
end


function SWEP:DrawHUD()
	 
end

function SWEP:Holster()
	return true
end