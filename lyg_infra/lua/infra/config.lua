--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_infra/lua/infra/config.lua
	trace: addons/lyg_infra/lua/infra_load/cl_infra_load.lua:24: in main chunk
	[C]: in function 'include'
	addons/lyg_infra/lua/autorun/__infra_load.lua:9: in main chunk
]]

LYGInfra = LYGInfra or {}

LYGInfra.server = 1

LYGInfra.notWL = {
	["tower"] = true,
	["cambrioleur"] = true,
	["samu"] = true,
}

LYGInfra.staffGroups = {
	["superadmin"] = true,
	["adming"] = true,
	["admin"] = true,
	["moderateur"] = true,
	["moderateur test"] = true,
	["helpeur"] = true,
	["helpeur test"] = true
}