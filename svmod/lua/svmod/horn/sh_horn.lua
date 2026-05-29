--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/svmod/lua/svmod/horn/sh_horn.lua
	trace: addons/svmod/lua/autorun/svmod_loader.lua:24: in function 'RecursiveLoad'
	addons/svmod/lua/autorun/svmod_loader.lua:34: in function 'RecursiveLoad'
	addons/svmod/lua/autorun/svmod_loader.lua:38: in main chunk
]]

-- @class SV_Vehicle
-- @shared

-- Returns the horn state of the vehicle.
-- @treturn boolean True if enabled, false if disabled
function SVMOD.Metatable:SV_GetHornState()
	return self.SV_States.Horn
end