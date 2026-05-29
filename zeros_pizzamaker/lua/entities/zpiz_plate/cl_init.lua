--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_pizzamaker/lua/entities/zpiz_plate/cl_init.lua
	trace: [C]
]]

/*
    Addon id: e226f4ba-3ec8-468a-b615-dd31f974c7f7
    Version: v2.5.5 (stable)
*/

include("shared.lua")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function ENT:Initialize()
	zpiz.Plate.Initialize(self)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 96e9ef4bcea81d1ff7a5114798bb9657e6fd6c327dfb2506618fce4d2c44336e
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- adb1516ac6da120a6d69e476d1574ea1d5a170c1810e1b4ce6284a7220bb91fe

function ENT:Draw()
	self:DrawModel()
	zpiz.Plate.Draw(self)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- d25e0434a10b5ca6887a8f3f59a0f63953462d8811725a8559c921caeec236a5
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- d7b037e8bb1c6f49b5758d514d958b70d6633e5d0c024e1fbf174ccacf5f5e08

function ENT:DrawTranslucent()
	self:Draw()
end
