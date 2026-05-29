--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_pizzamaker/lua/entities/zpiz_opensign/cl_init.lua
	trace: [C]
]]

/*
    Addon id: e226f4ba-3ec8-468a-b615-dd31f974c7f7
    Version: v2.5.5 (stable)
*/

include("shared.lua")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 96e9ef4bcea81d1ff7a5114798bb9657e6fd6c327dfb2506618fce4d2c44336e
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- e48b1083496b9fae0c07c01af15e05960544746fa993fa98ea7255ce16f57372

function ENT:Draw()
	self:DrawModel()
	zpiz.Sign.Draw(self)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- d7b037e8bb1c6f49b5758d514d958b70d6633e5d0c024e1fbf174ccacf5f5e08
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function ENT:DrawTranslucent()
	self:Draw()
end
