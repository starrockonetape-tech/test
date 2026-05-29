--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/logger/sh_configure.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:19: in main chunk
]]

mLogs.logger.options = mLogs.logger.options or {}
mLogs.logger.defOptions = mLogs.logger.defOptions or {}
mLogs.logger.optionsData = mLogs.logger.optionsData or {}
mLogs.logger.optionsExtra = mLogs.logger.optionsExtra or {}
mLogs.logger.defOptionsExtra = mLogs.logger.defOptionsExtra or {}

function mLogs.logger.addOptionData(name, tag, default, desc, set)
	mLogs.logger.optionsData[tag] = {
		name = name,
		tag = tag,
		desc = desc,
		set = set
	}

	mLogs.logger.defOptions[tag] = default
end

function mLogs.logger.addExtraOptionData(name, tag, c_tag, h_tag, default, desc, set)
	mLogs.logger.optionsExtra[c_tag] = mLogs.logger.optionsExtra[c_tag] or {}
	mLogs.logger.defOptionsExtra[c_tag] = mLogs.logger.defOptionsExtra[c_tag] or {}
	mLogs.logger.optionsExtra[c_tag][h_tag] = mLogs.logger.optionsExtra[c_tag][h_tag] or {}
	mLogs.logger.defOptionsExtra[c_tag][h_tag] = mLogs.logger.defOptionsExtra[c_tag][h_tag] or {}

	mLogs.logger.optionsExtra[c_tag][h_tag][tag] = {
		name = name,
		tag = tag,
		desc = desc,
		set = set
	}

	mLogs.logger.defOptionsExtra[c_tag][h_tag][tag] = default
end

mLogs.logger.addOptionData("Logger Disabled", "disabled", false, "Should the logger be disabled?", function(category, tag, bool)
	if (bool) then
		mLogs.logger.disableLogger(category, tag)
	else
		mLogs.logger.enableLogger(category, tag)
	end
end)

mLogs.logger.addOptionData("Console Print", "console", false, "Should the logger print to the console? (Permissions apply)", function(category, tag, bool) end)
mLogs.logger.addOptionData("Log to Discord", "discord", false, "Should the logger print to Discord? (Do not enable for loggers that spam)", function(category, tag, bool) end)
mLogs.logger.addExtraOptionData("Show Commands", "show_commands", "general", "chat", true, "Should chat logs show commands? (! and /)", function() end)

function mLogs.logger.getOptionData(o_tag)
	return mLogs.logger.optionsData[o_tag] or false
end

function mLogs.logger.getDefaultOptions(c_tag, h_tag)
	if (not c_tag or not mLogs.logger.defOptionsExtra[c_tag] or not mLogs.logger.defOptionsExtra[c_tag][h_tag]) then return mLogs.logger.defOptions end
	local tab = {}
	table.Merge(tab, mLogs.logger.defOptions)
	table.Merge(tab, mLogs.logger.defOptionsExtra[c_tag][h_tag])

	return tab
end

function mLogs.logger.getOptions(category, tag)
	local hookData = mLogs.getHookFromTag(category, tag)
	if not hookData then return end

	return (mLogs.logger.options[category] and mLogs.logger.options[category][tag]) or mLogs.logger.getDefaultOptions(category, tag)
end

function mLogs.logger.setOptions(category, tag, options)
	mLogs.logger.options[category] = mLogs.logger.options[category] or {}
	mLogs.logger.options[category][tag] = mLogs.logger.options[category][tag] or {}

	for _tag, v in pairs(mLogs.logger.getDefaultOptions(category, tag)) do
		if (options[_tag] == nil) then
			options[_tag] = v
		end

		if (mLogs.logger.optionsData[_tag]) then
			mLogs.logger.optionsData[_tag].set(category, tag, options[_tag])
		elseif (mLogs.logger.optionsExtra[category] and mLogs.logger.optionsExtra[category][tag]) then
			mLogs.logger.optionsExtra[category][tag][_tag].set(category, tag, options[_tag])
		end
	end

	mLogs.logger.options[category][tag] = options
end