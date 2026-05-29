--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_pizzamaker/lua/entities/zpiz_ingredient/shared.lua
	trace: addons/zeros_pizzamaker/lua/entities/zpiz_ingredient/cl_init.lua:6: in main chunk
]]

/*
    Addon id: e226f4ba-3ec8-468a-b615-dd31f974c7f7
    Version: v2.5.5 (stable)
*/

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.RenderGroup = RENDERGROUP_BOTH
ENT.Spawnable = false
ENT.AdminSpawnable = false
ENT.PrintName = "Base Ingredient"
ENT.Author = "ClemensProduction aka Zerochain"
ENT.Information = "info"
ENT.Category = "Zeros PizzaMaker"
ENT.Model = "models/props_borealis/bluebarrel001.mdl"
ENT.AutomaticFrameAdvance = true
ENT.DisableDuplicator = false
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- e48b1083496b9fae0c07c01af15e05960544746fa993fa98ea7255ce16f57372

function ENT:SetupDataTables()
	self:NetworkVar("Int", 0, "IngredientID")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 96e9ef4bcea81d1ff7a5114798bb9657e6fd6c327dfb2506618fce4d2c44336e
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- d25e0434a10b5ca6887a8f3f59a0f63953462d8811725a8559c921caeec236a5

	if (SERVER) then
		self:SetIngredientID(-1)
	end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 96e9ef4bcea81d1ff7a5114798bb9657e6fd6c327dfb2506618fce4d2c44336e
