--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/logger/sh_logger.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:17: in main chunk
]]

mLogs.logger = mLogs.logger or {}
mLogs.logger.categories = mLogs.logger.categories or {}
mLogs.logger.compiledCategories = mLogs.logger.compiledCategories or {}
mLogs.logger.cc = mLogs.logger.cc or ""
mLogs.logger.disabledLoggers = mLogs.logger.disabledLoggers or {}
mLogs.logger.hooks = mLogs.logger.hooks or {}
mLogs.logger.definitions = mLogs.logger.category or {}
mLogs.logger.defParsers = mLogs.logger.defParsers or {}
mLogs.logger.defInfo = mLogs.logger.defInfo or {}
mLogs.logger.defInfoQ = mLogs.logger.defInfoQ or {}
mLogs.logger.searchTypes = mLogs.logger.searchTypes or {}

mLogs.logger.entTypes = {"Entity", "NextBot", "Weapon", "NPC", "Vehicle"}

function mLogs.logger.isEntType(_type)
	return table.HasValue(mLogs.logger.entTypes, _type)
end

function mLogs.addCategoryDefinitions(category, definitions)
	mLogs.logger.definitions[category] = definitions
end

function mLogs.getCategoryDefinitions(category)
	return mLogs.logger.definitions[category]
end

function mLogs.setDefinitionParser(Type, parser)
	mLogs.logger.defParsers[Type] = parser
end

function mLogs.getDefinitionParser(Type)
	return mLogs.logger.defParsers[Type] or false
end

function mLogs.setDefinitionInfo(Type, key, name, enabled, icon)
	mLogs.logger.defInfo[Type] = mLogs.logger.defInfo[Type] or {}
	mLogs.logger.defInfoQ[Type] = mLogs.logger.defInfoQ[Type] or {}

	if (not mLogs.logger.defInfo[Type][key]) then
		table.insert(mLogs.logger.defInfoQ[Type], key)
	end

	mLogs.logger.defInfo[Type][key] = {
		name = name,
		key = key,
		enabled = enabled,
		default = enabled,
		icon = icon
	}
end

function mLogs.setDefinitionInfoEnabled(Type, key, enabled)
	if (mLogs.logger.defInfo[Type] and mLogs.logger.defInfo[Type][key]) then
		mLogs.logger.defInfo[Type][key].enabled = enabled
	end
end

function mLogs.getDefinitionInfo(Type)
	return mLogs.logger.defInfo[Type] or false
end

function mLogs.isDefinitionInfoEnabled(Type, key)
	return mLogs.logger.defInfo[Type] and mLogs.logger.defInfo[Type][key] and mLogs.logger.defInfo[Type][key].enabled or false
end

function mLogs.logger.translateTableToString(tab)
	local str = ""
	local s = false

	for k, v in pairs(tab) do
		if (type(v) ~= "string" and type(v) ~= "number") then continue end
		str = str .. (s and " " or "") .. v

		if (not s) then
			s = true
		end
	end

	return str
end

function mLogs.doLogReplace(strBuild, data)
	forceOptions = mLogs.logger.tempforceOptions
	local tab = {}
	local c = false

	for _, bstr in pairs(strBuild) do
		local var = string.sub(bstr, 0, 1)

		if (data and var == "^") then
			var = string.sub(bstr, 2)
			local d = data[var]

			if (d) then
				if (type(d) == "string") then
					if (CLIENT) then
						table.insert(tab, mLogs.config.colors.info)
					end

					table.insert(tab, data[var])
					c = true
				elseif (type(d) == "table" and d.type and mLogs.getDefinitionParser(d.type)) then
					table.Add(tab, mLogs.getDefinitionParser(d.type)(data[var], forceOptions and forceOptions[d.type] or {}))
					c = true
				end
			end
		else
			if (c) then
				table.insert(tab, color_white)
				c = false
			end

			table.insert(tab, bstr)
		end
	end

	return tab
end

function mLogs.parseDefinition(category, tag, data, forceOptions)
	local definitions = mLogs.getCategoryDefinitions(category)

	if (definitions and definitions[tag]) then
		mLogs.logger.tempforceOptions = forceOptions
		local nd = definitions[tag](data)
		mLogs.logger.tempforceOptions = nil

		return nd
	end

	return ""
end

local function enableLogger(category, v)
	if (not v.check or v.check()) then
		if (mLogs.logger.listeners[category]) then
			mLogs.logger.listeners[category]("enable")
			mLogs.Print(mLogs.getLang("enable_category_x", v.name))
		end
	else
		mLogs.logger.categories[category] = nil
	end
end

function mLogs.compileLogger(src)
	local s, c = mLogs.minify(src)

	if (not s) then
		mLogs.Print("Failed to compile " .. fol)

		return
	end

	table.insert(mLogs.logger.compiledCategories, c)
end

if (CLIENT) then
	function mLogs.addCategory()
	end
end

function mLogs.compileCategories()
	mLogs.logger.cc = mLogs.compress(mLogs.logger.compiledCategories)
end

function mLogs.loadLoggers(instant)
	local path = mLogs.root .. "logger/loggers"

	for _, fol in pairs(select(2, file.Find(path .. "/*", "LUA"))) do
		local p = path .. "/" .. fol
		local catdef = p .. "/__category.lua"
		if (not file.Exists(catdef, "LUA")) then continue end

		if (SERVER) then
			AddCSLuaFile(catdef)

			if (mCompile) then
				mCompile.RegisterFile("mlogs", catdef, "shared", fol == "logs")
			end

			if (mLib or true) then
				mLogs.Print("Compiling " .. fol)
				local s, c = mLogs.minify(file.Read(catdef, "LUA"))

				if (not s) then
					mLogs.Print("Failed to compile " .. fol)
					continue
				end

				table.insert(mLogs.logger.compiledCategories, c)
				mLogs.Print("Compiled " .. fol .. " successfully")
			end
		end

		if (mLib and mLib.Include) then
			mLib.Include(catdef)
		else
			include(catdef)
		end

		if (SERVER) then
			for _, logger in pairs(select(1, file.Find(p .. "/*.lua", "LUA"))) do
				if (logger == "__category.lua") then continue end
				local l = p .. "/" .. logger

				if (mCompile) then
					mCompile.RegisterFile("mlogs", l, "server", fol == "logs")
				end

				if (mLib and mLib.Include) then
					mLib.Include(l)
				else
					include(l)
				end
			end

			local delayedLoggers = {}

			for key, v in pairs(mLogs.logger.categories) do
				if (not instant and v.delayed) then
					table.insert(delayedLoggers, key)
					continue
				end

				enableLogger(key, v)
			end

			if (#delayedLoggers > 0) then
				hook.Add("PlayerInitialSpawn", "mLogs_delayedLoggers", function()
					hook.Remove("PlayerInitialSpawn", "mLogs_delayedLoggers")
					mLogs.logger.delayedStarted = true

					for _, key in pairs(delayedLoggers) do
						local logger = mLogs.logger.categories[key]
						if not logger then continue end
						enableLogger(key, logger)
					end

					hook.Run("mLogs_categoriesLoaded", mLogs.logger.categories)
				end)
			end
		end
	end

	if (SERVER and not mLogs.logger.disableEL) then
		if (mLib) then
			mLogs.loadExternalLoggers()
		else
			hook.Add("Think", "mLogsLoadExternalLogger", function()
				mLogs.loadExternalLoggers()
				hook.Remove("Think", "mLogsLoadExternalLogger")
			end)
		end
	else
		hook.Run("mLogs_categoriesLoaded", mLogs.logger.categories)
	end

	mLogs.compileCategories()
end

if (SERVER) then
	hook.Add("mLogs_systemInit", "mLogs_load_loggers", function()
		mLogs.loadLoggers(mLib)
	end)
else
	mLogs.loadLoggers(mLib)
end