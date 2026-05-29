--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_hudv2/lua/ep_hud/hud/constants.lua
	trace: addons/lyg_hudv2/lua/autorun/loader_ep_hud.lua:8: in function 'ClientFile'
	addons/lyg_hudv2/lua/autorun/loader_ep_hud.lua:32: in main chunk
]]

EPHUD.Constants = EPHUD.Constants or {}

EPHUD.Constants["colors"] = {
    ["orange"] = Color(236, 137, 6),
    ["alphagray"] = Color(64, 64, 64, 159),
    ["green"] = Color(62, 171,68),
    ["red"] = Color(172, 64,61),
    ["armor"] = Color(74, 74, 240),
    ["health"] = Color(236, 41, 41),
    ["energy"] = Color(122, 84, 48),
}
 
EPHUD.Constants["materials"] = {
    ["energy"] = Material("icons/food.png"),
    ["armor"] = Material("icons/shield.png"),
    ["health"] = Material("icons/heal_lyg.png"),
}