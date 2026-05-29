--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/settings/subs/sh_automation.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:40: in main chunk
]]

local ct, st = "server", "automation"
mLogs.settings.addSubcategory(mLogs.getLang("automation"), ct, st, 85)
mLogs.settings.addSpacer(mLogs.getLang("automation"), ct, st)

mLogs.settings.addOption(ct, st, {
	title = "Move to Deep Storage Interval",
	tag = "automation_deepstorage",
	desc = "How long should logs be kept before being moved into deep storage? Default: 7 days",
	type = "number",
	default = 604800,
	get = function() return mLogs.config.moveToDeepStorage end,
	set = function(num)
		mLogs.config.moveToDeepStorage = num
	end
})

mLogs.settings.addOption(ct, st, {
	title = "Clear Deep Storage Interval",
	tag = "automation_cdeepstorage",
	desc = "How long should logs be kept in deep storage before being deleted? (file logs still kept) Default: 30 days",
	type = "number",
	default = 2592000,
	get = function() return mLogs.config.clearDeepStorage end,
	set = function(num)
		mLogs.config.clearDeepStorage = num
	end
})

mLogs.settings.addOption(ct, st, {
	title = "View Current Automation Times",
	tag = "automation_times",
	desc = "View the next automation times in your console!",
	type = "action",
	default = "",
	are_you_sure_msg = "The times will be printed to your CONSOLE! They are based on the server's time.",
	get = function() return "Print Times to Console" end,
	set = function(ply)
		mLogs.automation.printToConsole(ply)
	end
})

mLogs.settings.addOption(ct, st, {
	title = "Reset Automation Times",
	tag = "automation_reset_times",
	desc = "Reset the automation times to run from today midnight!",
	type = "action",
	default = "",
	are_you_sure_msg = "This will reset automation times starting from today midnight!",
	get = function() return "Reset Automation Times" end,
	set = function(ply)
		mLogs.automation.reset(ply)
	end
})