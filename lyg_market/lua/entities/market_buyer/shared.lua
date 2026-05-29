--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_market/lua/entities/market_buyer/shared.lua
	trace: addons/lyg_market/lua/entities/market_buyer/cl_init.lua:1: in main chunk
]]

ENT.Type = "ai"
ENT.Base = "base_ai"
ENT.PrintName = "Buyer"
ENT.Author = "Evan Pole & DJTB"
ENT.Category = "[LYG] Market"
ENT.Spawnable = true
ENT.AdminSpawnable = true

function ENT:SetAutomaticFrameAdvance(bUsingAnim) 
	self.AutomaticFrameAdvance = bUsingAnim 
end