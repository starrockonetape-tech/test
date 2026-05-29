--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/settings/types/sh_number.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:43: in main chunk
]]

mLogs.settings.addType("number", function(d) return d and isnumber(d) and d > 0 end)