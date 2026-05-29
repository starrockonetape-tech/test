--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/tower/lua/autorun/towtruck_driver_initialize.lua
	trace: [C]
]]

-- INITIALIZE SCRIPT
if SERVER then
	for k, v in pairs(file.Find("ch_tow_truck/server/*.lua", "LUA")) do
		include("ch_tow_truck/server/" .. v)
	end

	for k, v in pairs(file.Find("ch_tow_truck/client/*.lua", "LUA")) do
		AddCSLuaFile("ch_tow_truck/client/" .. v)
	end

	for k, v in pairs(file.Find("ch_tow_truck/shared/*.lua", "LUA")) do
		include("ch_tow_truck/shared/" .. v)
	end

	for k, v in pairs(file.Find("ch_tow_truck/shared/*.lua", "LUA")) do
		AddCSLuaFile("ch_tow_truck/shared/" .. v)
	end
end

if CLIENT then
	for k, v in pairs(file.Find("ch_tow_truck/client/*.lua", "LUA")) do
		include("ch_tow_truck/client/" .. v)
	end

	for k, v in pairs(file.Find("ch_tow_truck/shared/*.lua", "LUA")) do
		include("ch_tow_truck/shared/" .. v)
	end
end