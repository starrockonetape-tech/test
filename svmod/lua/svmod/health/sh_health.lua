--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/svmod/lua/svmod/health/sh_health.lua
	trace: addons/svmod/lua/autorun/svmod_loader.lua:24: in function 'RecursiveLoad'
	addons/svmod/lua/autorun/svmod_loader.lua:34: in function 'RecursiveLoad'
	addons/svmod/lua/autorun/svmod_loader.lua:38: in main chunk
]]

-- @class SV_Vehicle
-- @shared

-- Gets the vehicle health.
-- @treturn number Vehicle health
function SVMOD.Metatable:SV_GetHealth()
	return self:GetNW2Int("SV_Health", 0)
end

-- Gets the vehicle max health.
-- @treturn number Vehicle max health
function SVMOD.Metatable:SV_GetMaxHealth()
	return self:GetNW2Int("SV_MaxHealth", 0)
end

-- Gets the vehicle health as a percentage.
-- @treturn number Vehicle health percentage
function SVMOD.Metatable:SV_GetPercentHealth()
	return self:SV_GetHealth() / self:SV_GetMaxHealth() * 100
end