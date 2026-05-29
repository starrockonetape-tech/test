--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_pizzamaker/lua/entities/zpiz_oven/cl_init.lua
	trace: [C]
]]

/*
    Addon id: e226f4ba-3ec8-468a-b615-dd31f974c7f7
    Version: v2.5.5 (stable)
*/

include("shared.lua")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function ENT:Initialize()
	zpiz.Oven.Initialize(self)
end

function ENT:Draw()
	self:DrawModel()
	zpiz.Oven.Draw(self)
end

function ENT:DrawTranslucent()
	self:Draw()
end

function ENT:Think()
	zpiz.Oven.Think(self)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- d7b037e8bb1c6f49b5758d514d958b70d6633e5d0c024e1fbf174ccacf5f5e08
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- e48b1083496b9fae0c07c01af15e05960544746fa993fa98ea7255ce16f57372

function ENT:OnRemove()
	zpiz.Oven.OnRemove(self)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- adb1516ac6da120a6d69e476d1574ea1d5a170c1810e1b4ce6284a7220bb91fe
