--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_methlab2/lua/entities/zmlab2_dropoff/cl_init.lua
	trace: [C]
]]

/*
    Addon id: a36a6eee-6041-4541-9849-360baff995a2
    Version: v1.4.1 (stable)
*/

include("shared.lua")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function ENT:Initialize()
	zmlab2.Dropoff.Initialize(self)
end

function ENT:DrawTranslucent()
	self:Draw()
end

local drawDistance = EP.config["performance3D2D"] or 1000
local drawDistanceModel = drawDistance * 2

function ENT:Draw()
    local ply = LocalPlayer()
    if ply:GetPos():DistToSqr(self:GetPos()) > drawDistance then
        return
    end
	zmlab2.Dropoff.Draw(self)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- ba7e3f5f309a94d6b94dbb069546a997f29393d5f6efcfc1acd3010dbcb7008b
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 49e923253f59ad9641c34e820018c5fd8209f9b599ea5db1ac07d5683b99009e

function ENT:OnRemove()
	zmlab2.Dropoff.OnRemove(self)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- cefe21caade65f1c45fc908ed5197b9ddd05639f38d53489f61b7da0be6c911a

function ENT:Think()
	zmlab2.Dropoff.Think(self)
	self:SetNextClientThink(CurTime())
	return true
end
