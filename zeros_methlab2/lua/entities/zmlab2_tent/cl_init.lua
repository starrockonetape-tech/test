--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_methlab2/lua/entities/zmlab2_tent/cl_init.lua
	trace: [C]
]]

/*
    Addon id: a36a6eee-6041-4541-9849-360baff995a2
    Version: v1.4.1 (stable)
*/

include("shared.lua")

function ENT:Initialize()
	zmlab2.Tent.Initialize(self)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- de36fe693d6bc1cf2a6247f3b2c2da54a609f38a9d0a323873e3358c371907ee

function ENT:DrawTranslucent()
	self:Draw()
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 49e923253f59ad9641c34e820018c5fd8209f9b599ea5db1ac07d5683b99009e

function ENT:Draw()
	self:DrawModel()
	zmlab2.Tent.Draw(self)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

function ENT:Think()
	self:SetNextClientThink(CurTime())
	zmlab2.Tent.OnThink(self)

	return true
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function ENT:OnRemove()
	zmlab2.Tent.OnRemove(self)
end
