--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_medic/lua/entities/medic_drug_cokain/cl_init.lua
	trace: [C]
]]

include("shared.lua")

surface.CreateFont("SoinsPackage", {
	font = "Gotham Bold",
	size = 20
})

function ENT:Draw()
	self:DrawModel()
end
