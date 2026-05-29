--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/settings/subs/sh_discord.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:38: in main chunk
]]

local ct, st = "server", "discord"
mLogs.settings.addSubcategory("Discord", ct, st, 85)
mLogs.settings.addSpacer("Discord", ct, st)

mLogs.settings.addOption(ct, st, {
	title = "Server Name",
	tag = "server_name",
	desc = "This will be shown in logs on Discord to help identify between servers!",
	type = "string",
	default = GetHostName(),
	get = function() return mLogs.discord.serverName end,
	set = function(str)
		mLogs.discord.serverName = str
	end
})

mLogs.settings.addOption(ct, st, {
	title = "Webhook URL",
	tag = "webhook_url",
	desc = "Enter your Discord Webhook URL here, please read the documentation if you need help setting this up!",
	type = "string",
	default = "",
	get = function() return mLogs.discord.webhookURL end,
	set = function(str)
		mLogs.discord.webhookURL = str
	end
})