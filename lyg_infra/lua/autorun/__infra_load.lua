--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_infra/lua/autorun/__infra_load.lua
	trace: [C]
]]

if SERVER then
	include("infra_load/sv_infra_load.lua")

	AddCSLuaFile("infra_load/cl_infra_load.lua")

	return
end

include("infra_load/cl_infra_load.lua")