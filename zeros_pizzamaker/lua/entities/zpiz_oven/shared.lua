--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_pizzamaker/lua/entities/zpiz_oven/shared.lua
	trace: addons/zeros_pizzamaker/lua/entities/zpiz_oven/cl_init.lua:6: in main chunk
]]

/*
    Addon id: e226f4ba-3ec8-468a-b615-dd31f974c7f7
    Version: v2.5.5 (stable)
*/

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.RenderGroup = RENDERGROUP_OPAQUE
ENT.Spawnable = true
ENT.AdminSpawnable = false
ENT.PrintName = "Oven"
ENT.Author = "ClemensProduction aka Zerochain"
ENT.Information = "info"
ENT.Category = "Zeros PizzaMaker"
ENT.Model = "models/zerochain/props_pizza/zpizmak_oven.mdl"
ENT.AutomaticFrameAdvance = true
ENT.DisableDuplicator = false
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- d25e0434a10b5ca6887a8f3f59a0f63953462d8811725a8559c921caeec236a5
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function ENT:SetupDataTables()
    self:NetworkVar("Entity", 0, "PizzaSlot01")
    self:NetworkVar("Entity", 1, "PizzaSlot02")

    if (SERVER) then
        self:SetPizzaSlot01(NULL)
        self:SetPizzaSlot02(NULL)
    end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- adb1516ac6da120a6d69e476d1574ea1d5a170c1810e1b4ce6284a7220bb91fe
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- e48b1083496b9fae0c07c01af15e05960544746fa993fa98ea7255ce16f57372
