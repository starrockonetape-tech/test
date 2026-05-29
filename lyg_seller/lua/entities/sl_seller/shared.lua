--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_seller/lua/entities/sl_seller/shared.lua
	trace: addons/lyg_seller/lua/entities/sl_seller/cl_init.lua:1: in main chunk
]]

ENT.Type = "ai"
ENT.Base = "base_ai"
ENT.AutomaticFrameAdvance = true
ENT.PrintName = "Vendeur"
ENT.Author = "Léo"
ENT.Category = "SL"
ENT.Spawnable = false

function ENT:SetupDataTables()

    self:NetworkVar("String", 0, "Nick")
    self:NetworkVar("String", 1, "Title")

end 