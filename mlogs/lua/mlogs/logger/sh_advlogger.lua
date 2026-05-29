--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/logger/sh_advlogger.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:20: in main chunk
]]

mLogs.logger.searchTypes = mLogs.logger.searchTypes or {}

function mLogs.logger.addSearchType(name, key, getOptions, checkOption, toQuery)
	mLogs.logger.searchTypes[key] = {
		name = name,
		key = key,
		getOptions = getOptions,
		checkOption = checkOption,
		toQuery = toQuery
	}
end

function mLogs.logger.getSearchType(key)
	return mLogs.logger.searchTypes[key] or false
end

function mLogs.logger.getSearchTypes()
	return mLogs.logger.searchTypes
end

function mLogs.logger.makeSearchOption(str, data, category)
	return {
		str = str or "",
		data = data or {},
		category = category
	}
end

mLogs.logger.addSearchType(mLogs.getLang("category"), "category", function()
	local categories = CLIENT and mLogs.categories or mLogs.getCategories()
	local options = {}

	for key, v in pairs(categories) do
		if (key == "logs") then continue end

		if (v.hooks and v.hooks[1]) then
			for _, hookData in pairs(v.hooks) do
				table.insert(options, mLogs.logger.makeSearchOption(v.name .. ": " .. hookData.name, {
					c = v.tag,
					t = hookData.tag
				}, "category"))
			end
		end
	end

	return options
end, function(ply, data)
	if (not (data.c and data.t)) then return false end
	if (not mLogs.getHookFromTag(data.c, data.t)) then return false end
	if (not mLogs.permissions.canViewCategoryTag(ply, data.c, data.t)) then return false end

	return true
end, function(data)
	if (CLIENT) then return "" end
	if (#data == 0) then return "" end
	local str = ""

	if (mLogs.config.provider == "mysql") then
		str = "(category,tag) IN ("

		for _, v in pairs(data) do
			str = str .. "('" .. mLogs.escape(v.data.c) .. "','" .. mLogs.escape(v.data.t) .. "'),"
		end

		str = string.sub(str, 1, -2)
		str = str .. ")"
	else
		str = "category || '-' || tag in ("

		for _, v in pairs(data) do
			str = str .. "'" .. mLogs.escape(v.data.c) .. "-" .. mLogs.escape(v.data.t) .. "',"
		end

		str = string.sub(str, 1, -2)
		str = str .. ")"
	end

	return str
end)

mLogs.logger.addSearchType(mLogs.getLang("online_players"), "oplayers", function()
	local options = {}

	for k, v in pairs(player.GetAll()) do
		if (IsValid(v) and v.Nick and v.SteamID) then
			table.insert(options, mLogs.logger.makeSearchOption(v:Nick(), {
				steamid = v:SteamID()
			}, "oplayers"))
		end
	end

	return options
end, function(ply, data)
	if (not data.steamid) then return end

	return true
end, function(data)
	if (CLIENT) then return "" end
	if (#data == 0) then return "" end
	local str = "("

	for _, v in pairs(data) do
		str = str .. "data LIKE '%" .. mLogs.escape(v.data.steamid) .. "%'"

		if (_ ~= 1) then
			nst = " OR"
		end
	end

	if (#data > 1) then
		str = string.sub(str, 1, -3)
	end

	str = str .. ")"

	return str
end)