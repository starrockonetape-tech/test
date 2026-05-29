--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/settings/subs/sh_format.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:37: in main chunk
]]

local ct, st = "client", "format"
mLogs.settings.addSubcategory(mLogs.getLang("format"), ct, st)

for Type, options in pairs(mLogs.logger and mLogs.logger.defInfo or {}) do
	mLogs.settings.addSpacer(mLogs.upper(Type), ct, st)

	for setting, data in pairs(options) do
		mLogs.settings.addOption(ct, st, {
			title = data.name,
			tag = Type .. "_" .. setting,
			desc = "Should the " .. Type .. "'s " .. string.lower(data.name) .. " be visible in " .. Type .. " logs? (if allowed)",
			type = "bool",
			default = data.default,
			get = function() return mLogs.isDefinitionInfoEnabled(Type, setting) end,
			set = function(bool)
				mLogs.setDefinitionInfoEnabled(Type, setting, bool)
			end
		})
	end
end