--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/realistickidnapsystem/lua/tbfy_rkidnap/sh_rkidnap_languages.lua
	trace: addons/realistickidnapsystem/lua/autorun/sh_loadrealistickidnapsystem.lua:20: in main chunk
]]


for k, v in pairs(file.Find("tbfy_rkidnap/languages/*.lua","LUA")) do
	include("tbfy_rkidnap/languages/" .. v);
	if SERVER then
		AddCSLuaFile("tbfy_rkidnap/languages/" .. v);
	end
end