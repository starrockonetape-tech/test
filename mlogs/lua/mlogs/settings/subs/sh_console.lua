--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/settings/subs/sh_console.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:39: in main chunk
]]

local ct, st = "client", "console"
mLogs.settings.addSubcategory("Console", ct, st)
mLogs.settings.addSpacer("Console", ct, st)

mLogs.settings.addOption(ct, st, {
	title = "Show Logs in Console",
	tag = "show_console_logs",
	desc = "Should logs be shown in the console? (if allowed)",
	type = "bool",
	default = true,
	get = function() return mLogs.console.showLogs end,
	set = function(bool)
		mLogs.console.showLogs = bool
	end
})