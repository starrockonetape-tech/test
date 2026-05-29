--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_yeastbeast/lua/entities/zyb_water/cl_init.lua
	trace: [C]
]]

/*
    Addon id: 8bd4ed2c-510f-4d53-987d-80e5314f63a3
    Version: 1.1.8 (stable)
*/

include("shared.lua")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

function ENT:Draw()
	self:DrawModel()
end

function ENT:DrawTranslucent()
	self:Draw()
end

function ENT:OnRemove()
	self:StopSound("zyb_fill_liquid")
	self:StopParticlesNamed("yb_water")
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- fffa2277bd964baf87a9249f9eba06e573e6425ca8b6fb8e5822a029936abbf1

function ENT:Think()
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 2c549b4e0a8f1dbb5464ae023e438e41c4e3ac47b3a518b13542efae2cbae50f
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- e1ff5a3a8996b87361e1bd771139b6e4f8358d0fb8ab8f8d0a702b65ea02060b

	zyb.f.LoopedSound(self, "zyb_fill_liquid", self:GetFilling())
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- e1ff5a3a8996b87361e1bd771139b6e4f8358d0fb8ab8f8d0a702b65ea02060b

	self:SetNextClientThink(CurTime())
	return true
end
