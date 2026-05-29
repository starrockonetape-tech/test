--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/settings/subs/sh_ui.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:31: in main chunk
]]

local ct, st = "client", "ui"
mLogs.settings.addSubcategory(mLogs.getLang("ui"), ct, st)
mLogs.settings.addSpacer(mLogs.getLang("log_colors"), ct, st)

mLogs.settings.addOption(ct, st, {
	title = "Player Color",
	tag = "player_color",
	desc = "The color of players in logs",
	type = "color",
	default = Color(250, 190, 88),
	get = function() return mLogs.config.colors.player end,
	set = function(color)
		mLogs.config.colors.player = color
	end
})

mLogs.settings.addOption(ct, st, {
	title = "Entity Color",
	tag = "entity_color",
	desc = "The color of entities in logs",
	type = "color",
	default = Color(148, 124, 176),
	get = function() return mLogs.config.colors.entity end,
	set = function(color)
		mLogs.config.colors.entity = color
	end
})

mLogs.settings.addOption(ct, st, {
	title = "Weapon Color",
	tag = "weapon_color",
	desc = "The color of weapons in logs",
	type = "color",
	default = Color(246, 36, 89),
	get = function() return mLogs.config.colors.weapon end,
	set = function(color)
		mLogs.config.colors.weapon = color
	end
})

mLogs.settings.addOption(ct, st, {
	title = "Vehicle Color",
	tag = "vehicle_color",
	desc = "The color of weapons in logs",
	type = "color",
	default = Color(27, 188, 155),
	get = function() return mLogs.config.colors.vehicle end,
	set = function(color)
		mLogs.config.colors.vehicle = color
	end
})

mLogs.settings.addOption(ct, st, {
	title = "Information Color",
	tag = "info_color",
	desc = "The color of information in logs",
	type = "color",
	default = Color(236, 100, 75),
	get = function() return mLogs.config.colors.info end,
	set = function(color)
		mLogs.config.colors.info = color
	end
})

mLogs.settings.addSpacer("Font", ct, st)

mLogs.settings.addOption(ct, st, {
	title = "Log Font",
	tag = "log_font",
	desc = "The font of the logs",
	type = "string",
	default = "Roboto Medium",
	get = function() return mLogs.getLogFontName() end,
	set = function(d)
		mLogs.setLogFont(d, nil)
	end
})

mLogs.settings.addOption(ct, st, {
	title = "Log Font Size",
	tag = "log_fontsize",
	desc = "The size of the log font, this is scaled with the width of the screen",
	type = "number",
	default = 8,
	get = function() return mLogs.getLogFontSize() end,
	set = function(d)
		mLogs.setLogFont(nil, d)
	end
})