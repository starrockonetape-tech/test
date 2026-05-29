--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/drones/lua/entities/entity_drone_medic/cl_init.lua
	trace: [C]
]]

-- Author: Vyn
-- Created: 2020-02-10 01:03
-- Modified: 2020-02-14 03:42

include('shared.lua')

local BaseClass = baseclass.Get("entity_drone_base")

function ENT:GetHudData()
	return {
		{AVDrones.Lang.HealingPower, self:GetHealingPower()}
	}
end