--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/settings/types/sh_logger.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:44: in main chunk
]]

mLogs.settings.addType("logger", function(d) return true end, {
	sqlSet = function(data) return util.TableToJSON(data) end,
	sqlGet = function(data) return util.JSONToTable(data) end
})