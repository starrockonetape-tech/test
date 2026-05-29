--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/settings/types/sh_color.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:45: in main chunk
]]

mLogs.settings.addType("color", function(d) return d.r and d.g and d.b and type(d.r) == "number" and type(d.g) == "number" and type(d.b) == "number" end, {
	sqlSet = function(data) return util.TableToJSON(data) end,
	sqlGet = function(data) return util.JSONToTable(data) end
})