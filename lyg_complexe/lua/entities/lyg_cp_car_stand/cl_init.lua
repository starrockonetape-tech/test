--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/entities/lyg_cp_car_stand/cl_init.lua
	trace: [C]
]]

include("shared.lua")

ENT.RenderGroup = RENDERGROUP_TRANSLUCENT


function ENT:Draw()
    self:DrawModel()
end
