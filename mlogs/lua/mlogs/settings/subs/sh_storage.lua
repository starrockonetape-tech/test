--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/settings/subs/sh_storage.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:33: in main chunk
]]

local ct, st = "server", "storage"
mLogs.settings.addSubcategory(mLogs.getLang("storage_management"), ct, st, 90)
mLogs.settings.addSpacer("mTracker", ct, st)

mLogs.settings.addOption(ct, st, {
	title = "Enable mTracker",
	tag = "mtracker_enable",
	desc = "Enable mTracker on your server, make sure your API key is set below",
	type = "bool",
	default = false,
	get = function() return mLogs.tracker.enabled end,
	set = function(bool)
		mLogs.tracker.enabled = bool
	end
})

mLogs.settings.addOption(ct, st, {
	title = "API Key",
	tag = "mtracker_api",
	desc = "Your mTracker API Key from https://tracker.m4dsolutions.com/",
	type = "string",
	customCheck = function(str) return isstring(str) end,
	default = "",
	get = function() return mLogs.tracker.apiKey end,
	set = function(str)
		mLogs.tracker.apiKey = str
	end
})

mLogs.settings.addSpacer("Logs", ct, st)

mLogs.settings.addOption(ct, st, {
	title = "Clear Logs",
	tag = "clear_logs",
	desc = "Clear logs from storage",
	type = "action",
	default = "",
	are_you_sure_msg = "Are you sure you want to clear all logs? This action is IRREVERSIBLE!",
	get = function() return "Clear Logs" end,
	set = function(ply)
		mLogs.logger.clearLogs(ply)
	end
})

mLogs.settings.addSpacer("Deep Storage", ct, st)

mLogs.settings.addOption(ct, st, {
	title = "Force Deep Storage Transfer",
	tag = "deep_transfer",
	desc = "Transfer current logs to deep storage",
	type = "action",
	default = "",
	are_you_sure_msg = "Are you sure you want to transfer the current logs to the deep storage? This action is IRREVERSIBLE!",
	get = function() return "Transfer Logs" end,
	set = function(ply)
		mLogs.logger.transferDeepStorage(ply)
	end
})

mLogs.settings.addOption(ct, st, {
	title = "Clear Deep Storage",
	tag = "clear_deep_storage",
	desc = "Clear logs from deep storage",
	type = "action",
	default = "",
	are_you_sure_msg = "Are you sure you want to clear the deep storage? This action is IRREVERSIBLE!",
	get = function() return "Clear Deep Storage" end,
	set = function(ply)
		mLogs.logger.clearDeepStorage(ply)
	end
})

mLogs.settings.addSpacer("MySQL Options", ct, st)

mLogs.settings.addOption(ct, st, {
	title = "Server Identifier",
	tag = "server_identifier",
	desc = "Allows you to run multiple mLogs instances in the same database. NOTE: This should be all lower case and contain no spaces. Also, all data stored previously will not be accessible, including logs and all server settings.",
	type = "string",
	default = "",
	customCheck = function(str) return isstring(str) end,
	get = function() return mLogs.config.provider == "mysql" and mLogs.getServerIdentifier() or "" end,
	set = function(identifier)
		if (mLogs.config.provider == "mysql") then
			mLogs.setServerIdentifier(identifier)
		end
	end
})

mLogs.settings.addOption(ct, st, {
	title = "Use Transactions",
	tag = "mysql_transactions",
	desc = "Stores logs to the database using transactions instead of the default storing method. Use this if you encounter errors during log syncing.",
	type = "bool",
	default = false,
	get = function() return mLogs.config.provider == "mysql" and mLogs.isTransactionsEnabled() or false end,
	set = function(bool)
		if (mLogs.config.provider == "mysql") then
			mLogs.setTransactionsEnabled(bool)
		end
	end
})

mLogs.settings.addOption(ct, st, {
	title = "Logs per Sync",
	tag = "log_sync_amt",
	desc = "How many logs to store per every sync, set to 0 to use smart syncing. The more you increase this the more intensive syncing will be on your server, which may cause lag.",
	type = "number",
	default = 0,
	get = function() return mLogs.config.provider == "mysql" and mLogs.getLogSyncAmount() or 0 end,
	set = function(num)
		if (mLogs.config.provider == "mysql") then
			mLogs.setLogSyncAmount(num)
		end
	end
})