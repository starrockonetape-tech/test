--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_medic/lua/weapons/defibrillator/shared.lua
	trace: [C]
]]

AddCSLuaFile()
if SERVER then
util.AddNetworkString("LYGSAMUSpawn")
end


SWEP.PrintName				= "Défibrillateur"
SWEP.Author					= "Evan Pole"
SWEP.Instructions			= ""
SWEP.Category				= "[LYG] Medic"

SWEP.Slot					= 0
SWEP.SlotPos				= 10

SWEP.Spawnable				= true

SWEP.ViewModel				= Model("models/craphead_scripts/paramedic_essentials/weapons/c_defibrilator.mdl")
SWEP.WorldModel				= Model("models/craphead_scripts/paramedic_essentials/weapons/w_defibrilator.mdl")
SWEP.ViewModelFOV			= 65
SWEP.UseHands				= true

SWEP.Primary.ClipSize		= -1
SWEP.Primary.DefaultClip	= -1
SWEP.Primary.Automatic		= true
SWEP.Primary.Ammo			= "none"

SWEP.Secondary.ClipSize		= -1
SWEP.Secondary.DefaultClip	= -1
SWEP.Secondary.Automatic	= true
SWEP.Secondary.Ammo			= "none"

SWEP.DrawAmmo				= false

function SWEP:Initialize()
	self:SetHoldType("duel")
	self:SendWeaponAnim(ACT_VM_DRAW)
	self:SetSkin(1)
	if CLIENT then return end
	self:SetLagCompensated(true)
end

function SWEP:SetupDataTables()
	self:NetworkVar("Bool", 0, "Charged")
	if SERVER then self:SetCharged(true) end
end

function SWEP:PrimaryAttack()
	if not self:GetCharged() then return end

	local ply = self:GetOwner()
	ply:SetAnimation(PLAYER_ATTACK1)

	self:SetNextPrimaryFire(CurTime() + 1)

	local isplayer = ply:IsPlayer()

	if isplayer then
		ply:LagCompensation(true)
	end

	local tr = ply:GetEyeTrace()

	if isplayer then
		ply:LagCompensation(false)
	end

	local ent = tr.Entity

	if ent:GetClass() ~= "prop_ragdoll" or ply:GetPos():DistToSqr(ent:GetPos()) > 50000 then return end
	local dead = ent:GetOwner()
	if not IsValid(dead) or not dead:IsPlayer() or dead:Alive() then return end

	self:SetCharged(false)

	if SERVER then
		SafeRemoveEntity(ent)
		dead:Spawn()
		dead:SetPos(ent:GetPos())

		dead:SetHealth(1)

		net.Start("LYGSAMUDeathPov")
		net.Send(dead)

		local weps = dead.onDeathWeps or {}
		for i = 1, #weps do
			dead:Give(weps[i])
		end

		ply:EmitSound("ambient/energy/zap3.wav", 100, 100)
		
		self:SetSkin(0)

		hook.Call("LYGCorpseRevive", nil, ply, dead)
	end

	timer.Simple(.25, function()
		ply:GetViewModel():SetSubMaterial(1, nil)
	end)

	self:SetNextPrimaryFire(CurTime() + 5)
	self:SetNextSecondaryFire(CurTime() + 5)
end

function SWEP:SecondaryAttack()
	self:SetCharged(true)

	self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)

	local owner = self:GetOwner()

	timer.Simple(1.2, function()
		if not IsValid(self) or not IsValid(owner) or owner:GetActiveWeapon() ~= self then return end

		self:SendWeaponAnim(ACT_IDLE)
	end)

	if SERVER then
		if not IsValid(owner) then return end

		owner:EmitSound("buttons/blip1.wav", 100, 100)
		self:SetSkin(4)
	end

	timer.Simple(.25, function()
		if not IsValid(self) or not IsValid(owner) or owner:GetActiveWeapon() ~= self then return end

		owner:GetViewModel():SetSubMaterial(1, "models/craphead_scripts/paramedic_essentials/weapons/defib_scrn5" )
	end)

	self:SetNextPrimaryFire(CurTime() + 2)
	self:SetNextSecondaryFire(CurTime() + 7)
end

function SWEP:Deploy()
	self:SendWeaponAnim(ACT_VM_DRAW)

	timer.Simple(1.2, function()
		if not IsValid(self) then return end

		local owner = self:GetOwner()
		if not IsValid(owner) or owner:GetActiveWeapon() ~= self then return end

		self:SendWeaponAnim(ACT_IDLE)
	end)

	local vm = self:GetOwner():GetViewModel()
	if not IsValid(vm) then return end

	if self:GetCharged() then
		vm:SetSubMaterial(1, "models/craphead_scripts/paramedic_essentials/weapons/defib_scrn5")
	end

	vm:SetPlaybackRate(.7)
	return true
end

function SWEP:Holster()
	local owner = self:GetOwner()
	if not IsFirstTimePredicted() or not IsValid(owner) then return end

	local vm = owner:GetViewModel()
	if not IsValid(vm) then return end

	vm:SetSubMaterial(1, nil)

	return true
end

function SWEP:OnRemove()
	local owner = self:GetOwner()
	if not IsValid(owner) then return end

	local vm = owner:GetViewModel()
	if not IsValid(vm) then return end

	vm:SetSubMaterial(1, nil)
	return true
end