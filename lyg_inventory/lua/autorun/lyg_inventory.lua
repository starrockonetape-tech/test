--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_inventory/lua/autorun/lyg_inventory.lua
	trace: [C]
]]

if SERVER then
	include("inventory/sv_main.lua")
	AddCSLuaFile("inventory/cl_menu.lua")
else
	include("inventory/cl_menu.lua")
end