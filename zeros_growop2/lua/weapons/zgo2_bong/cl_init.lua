--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_growop2/lua/weapons/zgo2_bong/cl_init.lua
	trace: [C]
]]

/*
    Addon id: 64edeaec-8955-454a-aac4-1d19d72ee4af
    Version: v1.6.4 (stable)
*/

include("shared.lua")
SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true -- Do you want the SWEP to have a crosshair?

function SWEP:Initialize()
	zgo2.Bong.Initialize(self)
end

function SWEP:DrawHUD()
	zgo2.Bong.DrawHUD(self)
end

function SWEP:Think()
	zgo2.Bong.Think(self)
	self:SetNextClientThink(CurTime() + 0.5)
	return true
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function SWEP:SecondaryAttack()
	self:SetNextSecondaryFire(CurTime() + 1)
end

function SWEP:PrimaryAttack()
	self:SetNextPrimaryFire(CurTime() + 1)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 559dd47062391625cd768f1400c65fc8acd7fb726ae373ad1e57d3270400b5e7

function SWEP:Holster()
	zgo2.Bong.Holster(self)
end

function SWEP:Deploy()
	zgo2.Bong.Deploy(self)
end

function SWEP:OnRemove()
	zgo2.Bong.OnRemove(self)
end

function SWEP:PreDrawViewModel(vm, weapon, ply)
	zgo2.Bong.PreDrawViewModel(self,vm, weapon, ply)
end

function SWEP:DrawWorldModel(flags)
	local BongTypeData = zgo2.Bong.GetTypeData(self:GetBongID())
	self:SetModel(BongTypeData.wm)
	self:DrawModel( flags )
	zgo2.Bong.UpdateTexture(self)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function SWEP:DrawWorldModelTranslucent(flags)
	local BongTypeData = zgo2.Bong.GetTypeData(self:GetBongID())
	self:SetModel(BongTypeData.wm)
	self:DrawModel( flags )
	zgo2.Bong.UpdateTexture(self)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- a16625da4881422ce6e73af668b92cf7ce2c302565d145913781c8d4735dcaa7
