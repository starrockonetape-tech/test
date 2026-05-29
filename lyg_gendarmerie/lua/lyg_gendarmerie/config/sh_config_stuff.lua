--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_gendarmerie/lua/lyg_gendarmerie/config/sh_config_stuff.lua
	trace: addons/lyg_gendarmerie/lua/autorun/loader_ep_lyg_gen.lua:14: in function 'SharedFile'
	addons/lyg_gendarmerie/lua/autorun/loader_ep_lyg_gen.lua:32: in main chunk
]]

LYGGMEP = LYGGMEP or {}

-- 1: Normal stuff
-- 2: Normal stuff + he grenade
-- 3: Normal stuff + he grenade + m9k_usas
LYGGMEP.gignArmory = {
	["Recrue GIGN"] = 1,
	["Ingénieur GIGN"] = 2,
	["Médecin GIGN"] = 1,
	["Sniper GIGN"] = 1,
	["Soldat GIGN"] = 2,
	["Officier Supérieur GIGN"] = 2,
	["Général GIGN"] = 3
}

LYGGMEP.cmdKevlar = {
	["gendarme"] = 150,
	["agn"] = 170,
	["bri"] = 150,
	["mgn"] = 150,
	["sdr"] = 150,
	["officier"] = 200,
	["gengen"] = 250,
	["recruegign"] = 250,
	["ingegign"] = 250,
	["medicgign"] = 250,
	["snipergign"] = 250,
	["soldatgign"] = 250,
	["osugign"] = 250,
	["gigngeneral"] = 250,
	["marechal"] = 290
}

LYGGMEP.commonStuff = {
	"lyg_batteringram",
	"drugchecker",
	"dsr_taser",
	"lyg_fine_list_gm",
	"gen_badge",
	"itemstore_checker",
	"lyg_matraque",
	"weapon_r_handcuffs",
	"dsr_megaphone",
}

LYGGMEP.stuff = {
	["gendarme"] = {},
	["agn"] = {},
	["bri"] = {},
	["mgn"] = {
		"dsr_medkit"
	},
	["sdr"] = {
		"lyg_camera_remote"
	},
	["officier"] = {
		"arrest_stick",
		"dsr_medkit",
		"swep_drone_controller",
		"unarrest_stick",
		"lyg_camera_remote"
	},
	["gengen"] = {
		"arrest_stick",
		"defibrillator",
		"dsr_medkit",
		"swep_drone_controller",
		"unarrest_stick",
		"googles",
		"lyg_camera_remote"
	},

	["recruegign"] = {
		"realistic_hook"
	},
	["ingegign"] = {
		"realistic_hook",
		"sv_wrench",
		"swep_drone_controller",
		"unarrest_stick",
		"lyg_camera_remote"
	},
	["medicgign"] = {
		"defibrillator",
		"dsr_medkit",
		"realistic_hook",
		"unarrest_stick"
	},
	["snipergign"] = {
		"googles",
		"realistic_hook",
		"unarrest_stick"
	},
	["soldatgign"] = {
		"deployable_shield",
		"realistic_hook",
		"unarrest_stick"
	},
	["osugign"] = {
		"arrest_stick",
		"defibrillator",
		"deployable_shield",
		"dsr_medkit",
		"googles",
		"m9k_m24",
		"realistic_hook",
		"sv_wrench",
		"swep_drone_controller",
		"unarrest_stick",
		"lyg_camera_remote"

	},
	["gigngeneral"] = {
		"arrest_stick",
		"defibrillator",
		"deployable_shield",
		"dsr_medkit",
		"googles",
		"m9k_m24",
		"realistic_hook",
		"sv_wrench",
		"swep_drone_controller",
		"unarrest_stick",
		"lyg_camera_remote"
	},

	["marechal"] = {
		"arrest_stick",
		"defibrillator",
		"dsr_medkit",
		"m9k_m24",
		"realistic_hook",
		"sv_wrench",
		"swep_drone_controller",
		"unarrest_stick",
		"lyg_camera_remote"
	}
}
