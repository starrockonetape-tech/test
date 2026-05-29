--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_pizzamaker/lua/entities/zpiz_opensign/shared.lua
	trace: addons/zeros_pizzamaker/lua/entities/zpiz_opensign/cl_init.lua:6: in main chunk
]]

/*
    Addon id: e226f4ba-3ec8-468a-b615-dd31f974c7f7
    Version: v2.5.5 (stable)
*/

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.RenderGroup = RENDERGROUP_BOTH
ENT.Spawnable = true
ENT.AdminSpawnable = false
ENT.PrintName = "OpenSign"
ENT.Author = "ClemensProduction aka Zerochain"
ENT.Information = "info"
ENT.Category = "Zeros PizzaMaker"
ENT.Model = "models/props_trainstation/TrackSign02.mdl"
ENT.DisableDuplicator = false
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- d25e0434a10b5ca6887a8f3f59a0f63953462d8811725a8559c921caeec236a5

function ENT:SetupDataTables()
	self:NetworkVar("Bool", 0, "SignState")
	self:NetworkVar("Float", 0, "SessionEarnings")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 96e9ef4bcea81d1ff7a5114798bb9657e6fd6c327dfb2506618fce4d2c44336e
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

	if (SERVER) then
		self:SetSignState(false)
		self:SetSessionEarnings(0)
	end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 96e9ef4bcea81d1ff7a5114798bb9657e6fd6c327dfb2506618fce4d2c44336e
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
