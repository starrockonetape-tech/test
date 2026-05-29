--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/drones/lua/entities/entity_drone_transporter/cl_init.lua
	trace: [C]
]]

-- Author: Vyn
-- Created: 2020-02-10 01:03
-- Modified: 2020-02-17 09:43

include('shared.lua')

local BaseClass = baseclass.Get("entity_drone_base")

function ENT:GetHudData()
	return {
		{AVDrones.Lang.Transporter, self:GetTransporterMode() and AVDrones.Lang.Enabled or AVDrones.Lang.Disabled, self:GetTransporterMode() and Color(0, 255, 0, 150) or Color(255, 0, 0, 150)}
	}
end