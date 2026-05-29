--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/realistichandcuffs/lua/tbfy_rhandcuffs/sh_rhandcuffs_languages.lua
	trace: addons/realistichandcuffs/lua/autorun/sh_loadrhandcuffs.lua:20: in main chunk
]]

for k, v in pairs(file.Find("tbfy_rhandcuffs/languages/*.lua", "LUA")) do
	include("tbfy_rhandcuffs/languages/" .. v)

	if SERVER then
		AddCSLuaFile("tbfy_rhandcuffs/languages/" .. v)
	end
end