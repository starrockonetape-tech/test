--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/language/sh_language.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:4: in main chunk
]]

local selectedLanguage = GetConVar("gmod_language"):GetString()
mLogs.languages = mLogs.languages or {}
mLogs.logTranslations = mLogs.logTranslations or {}

function mLogs.addLanguage(name, languageTable, logTranslations)
	mLogs.languages[name] = languageTable
	mLogs.logTranslations[name] = logTranslations
end

function mLogs.getLang(name, ...)
	local lang = mLogs.languages[selectedLanguage] or mLogs.languages.en or {}

	return (lang[name] or mLogs.languages.en[name] or mLogs.languages.default[name]) and string.format(lang[name] or mLogs.languages.en[name] or mLogs.languages.default[name], ...) or nil
end

function mLogs.getLogTranslation(name)
	local lang = mLogs.logTranslations[selectedLanguage] or mLogs.logTranslations.en or {}

	return (lang[name] or mLogs.logTranslations.en[name] or mLogs.logTranslations.default[name]) or nil
end

function mLogs.formatMoney(amt)
	if (not DarkRP) then return amt end

	return DarkRP.formatMoney(tonumber(amt))
end

local path = mLogs.root .. "language/languages"

for k, v in pairs(file.Find(path .. "/*.lua", "LUA")) do
	local p = path .. "/" .. v

	if (SERVER) then
		AddCSLuaFile(p)

		if (mCompile) then
			mCompile.RegisterFile("mlogs", p, "shared")
		end
	end

	if (mLib and mLib.Include) then
		mLib.Include(p)
	else
		include(p)
	end
end