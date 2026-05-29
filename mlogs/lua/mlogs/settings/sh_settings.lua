--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/settings/sh_settings.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:30: in main chunk
]]

mLogs.settings = mLogs.settings or {}
mLogs.settings.types = mLogs.settings.types or {}
mLogs.settings.categories = mLogs.settings.categories or {}
mLogs.settings.options = mLogs.settings.options or {}

function mLogs.settings.addType(name, validation, extra)
	local tab = {
		name = name,
		validation = validation
	}

	table.Merge(tab, extra or {})
	mLogs.settings.types[name] = tab
end

function mLogs.settings.getType(name)
	return mLogs.settings.types[name] or false
end

function mLogs.settings.addCategory(name, tag, color)
	mLogs.settings.categories[tag] = {
		name = name,
		tag = tag,
		color = color,
		sub = {}
	}
end

function mLogs.settings.getCategory(tag)
	return mLogs.settings.categories[tag] or false
end

function mLogs.settings.getSubcategory(c_tag, s_tag)
	return mLogs.settings.getCategory(c_tag) and mLogs.settings.getCategory(c_tag)["sub"][s_tag] or false
end

function mLogs.settings.addSubcategory(name, c_tag, s_tag, weight, skipSave)
	if not mLogs.settings.categories[c_tag] then return end

	mLogs.settings.categories[c_tag]["sub"][s_tag] = {
		name = name,
		tag = s_tag,
		options = {},
		weight = weight,
		skipSave = skipSave
	}
end

function mLogs.settings.addOption(c_tag, s_tag, data)
	if (not mLogs.settings.getSubcategory(c_tag, s_tag)) then return end

	if (CLIENT and c_tag == "server") then
		data.get = function()
			if (data.serverValue ~= nil) then
				return data.serverValue
			else
				return data.default
			end
		end
	end

	table.insert(mLogs.settings.getSubcategory(c_tag, s_tag).options, data)

	if (data.tag) then
		mLogs.settings.options[c_tag] = mLogs.settings.options[c_tag] or {}
		mLogs.settings.options[c_tag][s_tag] = mLogs.settings.options[c_tag][s_tag] or {}
		mLogs.settings.options[c_tag][s_tag][data.tag] = data
	end
end

function mLogs.settings.getOption(c_tag, s_tag, o_tag)
	return mLogs.settings.options[c_tag] and mLogs.settings.options[c_tag][s_tag] and mLogs.settings.options[c_tag][s_tag][o_tag]
end

function mLogs.settings.setServerOptionValue(c_tag, s_tag, o_tag, val)
	local option = mLogs.settings.getOption(c_tag, s_tag, o_tag)

	if (option) then
		option.serverValue = val
	end
end

function mLogs.settings.addSpacer(str, c_tag, s_tag)
	mLogs.settings.addOption(c_tag, s_tag, {
		title = str,
		type = "spacer"
	})
end

mLogs.settings.addCategory(mLogs.getLang("server"), "server", Color(65, 131, 215))
mLogs.settings.addCategory(mLogs.getLang("client"), "client", Color(243, 156, 18))