--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/drones/lua/autorun/avdrones_startload.lua
	trace: [C]
]]

-- Author: Vyn
-- Created: 2020-02-10 01:03
-- Modified: 2020-02-10 06:14

if SERVER then
	AddCSLuaFile("avdrones/loader.lua")
end
include("avdrones/loader.lua")