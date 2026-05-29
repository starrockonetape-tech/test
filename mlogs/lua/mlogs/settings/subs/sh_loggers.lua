--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/settings/subs/sh_loggers.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:35: in main chunk
]]

local ct, st = "server", "loggers"
mLogs.settings.addSubcategory(mLogs.getLang("loggers"), ct, st, 80)

local function createOptions(categories)
	for _, category in pairs(categories) do
		if (category.tag == "logs") then continue end
		mLogs.settings.addSpacer(category.name, ct, st)

		for _, hookData in pairs(category.hooks) do
			mLogs.settings.addOption(ct, st, {
				title = hookData.name,
				tag = hookData.tag .. "_o",
				desc = "Options for " .. hookData.name,
				type = "logger",
				default = mLogs.logger.getDefaultOptions(category.tag, hookData.tag),
				get = function() return mLogs.logger.getOptions(category.tag, hookData.tag) end,
				set = function(options)
					mLogs.logger.setOptions(category.tag, hookData.tag, options)
				end,
				c_tag = category.tag,
				h_tag = hookData.tag
			})
		end
	end
end

hook.Add("mLogs_categoriesLoaded", "mLogs_category_options", function(categories)
	hook.Remove("mLogs_categoriesLoaded", "mLogs_category_options")
	createOptions(CLIENT and categories or mLogs.getCategories())

	if (SERVER) then
		mLogs.setSettings()
	end
end)