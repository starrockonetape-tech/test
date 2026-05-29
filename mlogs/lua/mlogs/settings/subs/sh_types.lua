--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/settings/subs/sh_types.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:32: in main chunk
]]

local ct, st = "server", "types"
mLogs.settings.addSubcategory(mLogs.getLang("format_types"), ct, st)

for Type, options in pairs(mLogs.logger and mLogs.logger.defInfo or {}) do
	mLogs.settings.addSpacer(mLogs.upper(Type), ct, st)

	for setting, data in pairs(options) do
		mLogs.settings.addOption(ct, st, {
			title = data.name,
			tag = Type .. "_s_" .. setting,
			desc = "Should the " .. Type .. "'s " .. string.lower(data.name) .. " be logged?",
			type = "bool",
			default = data.default,
			get = function() return mLogs.isDefinitionInfoEnabled(Type, setting) end,
			set = function(bool)
				mLogs.setDefinitionInfoEnabled(Type, setting, bool)
			end
		})
	end
end