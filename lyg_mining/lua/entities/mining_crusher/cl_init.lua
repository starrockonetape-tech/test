--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_mining/lua/entities/mining_crusher/cl_init.lua
	trace: [C]
]]

include("shared.lua")

function ENT:Draw()
    self:DrawModel()
    local distance = LocalPlayer():GetPos():DistToSqr(self:GetPos())
    if distance > 800000 then return end
    
    EPMining.DrawCrusherDashboard(self)
    EPMining.CustomCristalDraw(self)
end
