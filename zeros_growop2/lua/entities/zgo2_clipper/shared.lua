--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_growop2/lua/entities/zgo2_clipper/shared.lua
	trace: addons/zeros_growop2/lua/entities/zgo2_clipper/cl_init.lua:6: in main chunk
]]

/*
    Addon id: 64edeaec-8955-454a-aac4-1d19d72ee4af
    Version: v1.6.4 (stable)
*/

ENT.Type                    = "anim"
ENT.Base                    = "base_anim"
ENT.AutomaticFrameAdvance   = true
ENT.PrintName               = "Clipper"
ENT.Author                  = "ZeroChain"
ENT.Category                = "Zeros GrowOP 2"
ENT.Spawnable               = true
ENT.AdminSpawnable          = false
ENT.Model                   = "models/zerochain/props_growop2/zgo2_weedcruncher.mdl"
ENT.RenderGroup             = RENDERGROUP_OPAQUE

function ENT:SetupDataTables()
	self:NetworkVar("Int", 0, "WeedID")
	self:NetworkVar("Int", 1, "Progress")
	self:NetworkVar("Int", 2, "WeedAmount")
	self:NetworkVar("Int", 3, "StickCount")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- df9c6f1cb44ebbbee5a6ba3e765f9cf6d5c631571b0c88ce8fc38a548a92c4cf

	self:NetworkVar("Bool", 1, "Spin")

	self:NetworkVar("Bool", 2, "HasMotor")
	self:NetworkVar("Bool", 3, "MotorSwitch")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 559dd47062391625cd768f1400c65fc8acd7fb726ae373ad1e57d3270400b5e7

	self:NetworkVar("Int", 4, "Power")

	if SERVER then
		self:SetWeedID(0)
		self:SetSpin(false)
		self:SetProgress(0)
		self:SetWeedAmount(0)
		self:SetStickCount(0)
		self:SetHasMotor(false)
		self:SetPower(0)
		self:SetMotorSwitch(false)
	end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 74dacb1b98ef4a36266b885f1ebfdca9e9b35fb1a6f3c10013ca65c4e495c0bc

function ENT:CanProperty(ply)
    return ply:IsSuperAdmin()
end

function ENT:CanTool(ply, tab, str)
    return ply:IsSuperAdmin()
end

function ENT:CanDrive(ply)
    return false
end

function ENT:GravGunPickupAllowed( ply )
	return false
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function ENT:GravGunPunt( ply )
	return false
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

local vec02 = Vector(4.2,-15,31.7)
function ENT:OnMotorSwitch(ply)
    local trace = ply:GetEyeTrace()
    if zclib.util.InDistance(self:LocalToWorld(vec02), trace.HitPos, 4) then
        return true
    else
        return false
    end
end

/*
	How much power does this machine need
*/
function ENT:GetPowerNeed()
	return zgo2.config.Clipper.PowerUsage
end
