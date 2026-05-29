--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/svmod/lua/svmod/lights/hazardlights/sh_hazardlights.lua
	trace: addons/svmod/lua/autorun/svmod_loader.lua:24: in function 'RecursiveLoad'
	addons/svmod/lua/autorun/svmod_loader.lua:34: in function 'RecursiveLoad'
	addons/svmod/lua/autorun/svmod_loader.lua:34: in function 'RecursiveLoad'
	addons/svmod/lua/autorun/svmod_loader.lua:38: in main chunk
]]

-- @class SV_Vehicle
-- @shared

-- Returns the state of the vehicle's left turn signals.
-- @treturn boolean True if enabled, false if disabled
function SVMOD.Metatable:SV_GetHazardLightsState()
	if self:SV_IsPassengerSeat() then
		return self:SV_GetDriverSeat().SV_States.HazardLights
	end
	return self.SV_States.HazardLights
end