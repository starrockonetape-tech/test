--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/settings/subs/sh_permissions.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:34: in main chunk
]]

local ct, st = "server", "permissions"
mLogs.settings.addSubcategory(mLogs.getLang("permissions"), ct, st, 70, true)

mLogs.settings.addOption(ct, st, {
	title = "Permissions",
	tag = "permissions",
	desc = "",
	type = "permissions",
	default = "",
	get = function() return true end,
	set = function(command) end
})