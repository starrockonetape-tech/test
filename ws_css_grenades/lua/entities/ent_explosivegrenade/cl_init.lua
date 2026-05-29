--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ws_css_grenades/lua/entities/ent_explosivegrenade/cl_init.lua
	trace: [C]
]]

include('shared.lua')

--[[---------------------------------------------------------
Draw
---------------------------------------------------------]]
function ENT:Draw()
	self.Entity:DrawModel()
end

--[[---------------------------------------------------------
IsTranslucent
---------------------------------------------------------]]
function ENT:IsTranslucent()
	return true
end