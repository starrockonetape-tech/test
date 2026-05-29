--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/settings/types/sh_bool.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:46: in main chunk
]]

mLogs.settings.addType("bool", function(d) return isbool(d) end, {
	sqlSet = function(data) return data and 1 or 0 end,
	sqlGet = function(data) return tonumber(data) and (tonumber(data) == 1) end
})