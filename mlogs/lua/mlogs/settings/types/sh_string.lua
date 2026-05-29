--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/settings/types/sh_string.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:41: in main chunk
]]

mLogs.settings.addType("string", function(d) return d and isstring(d) and d ~= "" end)