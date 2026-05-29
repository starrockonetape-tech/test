--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/settings/subs/sh_general.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:36: in main chunk
]]

local ct, st = "server", "general"
mLogs.settings.addSubcategory(mLogs.getLang("general"), ct, st, 100)
mLogs.settings.addSpacer(mLogs.getLang("commands"), ct, st)

mLogs.settings.addOption(ct, st, {
	title = "Chat Command",
	tag = "chat_command",
	desc = "The chat command used to open the menu",
	type = "string",
	default = "/logs",
	get = function() return mLogs.config.chatCommand end,
	set = function(command)
		mLogs.config.chatCommand = command
	end
})

mLogs.settings.addOption(ct, st, {
	title = "Console Command",
	tag = "console_command",
	desc = "The console command used to open the menu",
	type = "string",
	default = "mlogs",
	get = function() return mLogs.config.consoleCommand end,
	set = function(command)
		mLogs.config.consoleCommand = command
	end
})

mLogs.settings.addSpacer("File", ct, st)

mLogs.settings.addOption(ct, st, {
	title = "File Logs",
	tag = "file_logs",
	desc = "Should logs be saved to disk? (files stored in data/mlogs2/)",
	type = "bool",
	default = true,
	get = function() return true end,
	set = function(bool)
		mLogs.config.fileLogs = bool
	end
})

mLogs.settings.addSpacer("External Loggers", ct, st)

mLogs.settings.addOption(ct, st, {
	title = "External Loggers",
	tag = "external_loggers",
	desc = "Should mLogs check for available loggers from M4D?",
	type = "bool",
	default = true,
	get = function() return not mLogs.logger.disableEL end,
	set = function(bool)
		mLogs.logger.disableEL = not bool
	end
})