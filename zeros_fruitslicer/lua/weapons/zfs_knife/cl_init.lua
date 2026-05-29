--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_fruitslicer/lua/weapons/zfs_knife/cl_init.lua
	trace: [C]
]]

/*
    Addon id: ed875db8-901f-4a77-9a9e-38679a156e38
    Version: 3.1.0 (stable)
*/

include("shared.lua")
SWEP.PrintName = "Knife" -- The name of your SWEP
SWEP.Slot = 1
SWEP.SlotPos = 2
SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true -- Do you want the SWEP to have a crosshair?
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 87ec6a1a43fc7b35ae3d8fa59d7b8de741ddee7dbbd229803ee724069df147d0

function SWEP:Initialize()
	self:SetHoldType(self.HoldType)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 74ab0b3c578467905e9a4de9a1946afcd49bbea67939ba5db3c8c04b0909c19f

function SWEP:PrimaryAttack()
	self.Owner:DoAttackEvent()
	self:SendWeaponAnim(ACT_VM_MISSCENTER)

	local ply = self:GetOwner()
	if not IsValid(ply) then return end
	local tr = ply:GetEyeTrace()

	zclib.Sound.EmitFromEntity("throw", ply)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 74ab0b3c578467905e9a4de9a1946afcd49bbea67939ba5db3c8c04b0909c19f

	if tr and IsValid(tr.Entity) and string.sub(tr.Entity:GetClass(),1,4) == "zfs_" then return end

	if tr and zclib.util.InDistance(ply:GetPos(), tr.HitPos, 100) then
		local bullet = {}
		bullet.Num = 1
		bullet.Src = ply:GetShootPos()
		bullet.Dir = ply:GetAimVector()
		bullet.Spread = Vector(0, 0, 0)
		bullet.Tracer = 0
		bullet.Force = 25
		bullet.Damage = zfs.config.Knife.Damage
		ply:FireBullets(bullet)
	end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 74ab0b3c578467905e9a4de9a1946afcd49bbea67939ba5db3c8c04b0909c19f

function SWEP:SecondaryAttack()
	self.Owner:DoAttackEvent()
	self:SendWeaponAnim(ACT_VM_MISSCENTER)
end

function SWEP:Deploy()
	self:SendWeaponAnim(ACT_VM_DRAW)
end

function SWEP:Equip()
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 597a892acf193b8f46a8eb9839ed62297494283674525009f3e5e66ed26c352b
