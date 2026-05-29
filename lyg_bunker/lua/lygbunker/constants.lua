--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_bunker/lua/lygbunker/constants.lua
	trace: addons/lyg_bunker/lua/autorun/lygbunker_loader.lua:16: in function 'recursiveLoad'
	addons/lyg_bunker/lua/autorun/lygbunker_loader.lua:27: in main chunk
]]

LYGBunker.Constants = LYGBunker.Constants or {}

LYGBunker.Constants["colors"] = {
	["orange"] = Color(236, 137, 6),
	["orange2"] = Color(236, 136, 6, 143),
	["alphagray"] = Color(31, 31, 31, 178),
	["green"] = Color(62, 171,68),
	["green2"] = Color(62, 171, 68, 208),
	["red"] = Color(172, 64,61),
	["red2"] = Color(172, 65,61,157),
	["alphagray2"] = Color(100, 100, 100, 100),
}

LYGBunker.Constants["materials"] = {
	["laodingscreen"] = Material("materials/icons/bunker_logo.png"),
	["mine"] = Material("materials/icons/lyg_mine.png"),
	["gun"] = Material("materials/icons/lyg_gun.png"),
	["munition"] = Material("materials/icons/ammo.png"),
	["meth"] = Material("materials/icons/herbicide.png"),
	["soon"] = Material("materials/icons/box.png"),
	["metal"] = Material("materials/icons/lyg_metal.png"),
	["meth"] = Material("materials/icons/meth.png"),
	["matp"] = Material("materials/icons/matierp.png"),
	["floor"] = Material("materials/icons/etage.png"),
}