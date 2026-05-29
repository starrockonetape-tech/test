--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_camo/lua/lyg_camo/shared/sh_config.lua
	trace: addons/lyg_camo/lua/autorun/loader_ep_lyg_camo.lua:33: in function 'loadFiles'
	addons/lyg_camo/lua/autorun/loader_ep_lyg_camo.lua:39: in main chunk
]]

EPCamo = EPCamo or {}
EPCamo.Config = EPCamo.Config or {}

EPCamo.Config.Rarity = {
	["Standard"] = {
		color = Color(160, 160, 160)
	},
	["Rare"] = {
		color = Color(0, 81, 255)
	},
	["Épique"] = {
		color = Color(174, 0, 255)
	},
	["Légendaire"] = {
		color = Color(255, 217, 0)
	},
	["Mythique"] = {
		color = Color(255, 0, 0)
	}
}



-- All skins config
EPCamo.Config.Camo = {
	{
		camo = "xyz/skins/amongus",
		rarity = EPCamo.Config.Rarity["Rare"].color,
		name = "Amongus",
		price = 100,
		animed = false
	},
	{
		camo = "xyz/skins/orange_triangle",
		rarity = EPCamo.Config.Rarity["Épique"].color,
		name = "Orange Triangle",
		price = 100,
		animed = true
	},
	{
		camo = "xyz/skins/matrix",
		rarity = EPCamo.Config.Rarity["Épique"].color,
		name = "Matrix",
		price = 100,
		animed = true
	},
	{
		camo = "xyz/skins/shapes",
		rarity = EPCamo.Config.Rarity["Épique"].color,
		name = "Crazy Shapes",
		price = 100,
		animed = true
	},
	{
		camo = "xyz/skins/plasma",
		rarity = EPCamo.Config.Rarity["Épique"].color,
		name = "Plasma",
		price = 100,
		animed = true
	},
	{
		camo = "xyz/skins/paintball",
		rarity = EPCamo.Config.Rarity["Rare"].color,
		name = "Paint Ball",
		price = 100,
		animed = false
	},
	{
		camo = "xyz/skins/anarchy",
		rarity = EPCamo.Config.Rarity["Standard"].color,
		name = "Anarchy",
		price = 100,
		animed = false
	},
	{
		camo = "xyz/skins/burger",
		rarity = EPCamo.Config.Rarity["Rare"].color,
		name = "Burger",
		price = 100,
		animed = false
	},
	{
		camo = "xyz/skins/tokyo",
		rarity = EPCamo.Config.Rarity["Standard"].color,
		name = "Tokyo",
		price = 100,
		animed = false
	},
	{
		camo = "xyz/skins/emoji",
		rarity = EPCamo.Config.Rarity["Rare"].color,
		name = "Emoji",
		price = 100,
		animed = false
	},
	{
		camo = "xyz/skins/firesouls",
		rarity = EPCamo.Config.Rarity["Standard"].color,
		name = "FireSouls",
		price = 100,
		animed = false
	},
	{
		camo = "xyz/skins/neoncharge",
		rarity = EPCamo.Config.Rarity["Standard"].color,
		name = "Neon",
		price = 100,
		animed = false
	},
	{
		camo = "xyz/skins/animal_print",
		rarity = EPCamo.Config.Rarity["Rare"].color,
		name = "Animal",
		price = 100,
		animed = false
	},
	{
		camo = "xyz/skins/carbon",
		rarity = EPCamo.Config.Rarity["Standard"].color,
		name = "Carbon",
		price = 100,
		animed = false
	},
	{
		camo = "xyz/skins/lego",
		rarity = EPCamo.Config.Rarity["Rare"].color,
		name = "Légo",
		price = 100,
		animed = false
	},
	{
		camo = "xyz/skins/green_slime",
		rarity = EPCamo.Config.Rarity["Standard"].color,
		name = "Slime",
		price = 100,
		animed = false
	},
	{
		camo = "xyz/skins/mcdirt",
		rarity = EPCamo.Config.Rarity["Rare"].color,
		name = "Minecraft dirt",
		price = 100,
		animed = false
	},
	{
		camo = "xyz/skins/sunset",
		rarity = EPCamo.Config.Rarity["Rare"].color,
		name = "SunSet",
		price = 100,
		animed = false
	},
	{
		camo = "xyz/skins/pear",
		rarity = EPCamo.Config.Rarity["Rare"].color,
		name = "Pear",
		price = 100,
		animed = false
	},
	{
		camo = "xyz/skins/turtle_shell",
		rarity = EPCamo.Config.Rarity["Rare"].color,
		name = "Tutrle",
		price = 100,
		animed = false
	},
	{
		camo = "xyz/skins/snacks",
		rarity = EPCamo.Config.Rarity["Épique"].color,
		name = "Bonbon",
		price = 100,
		animed = false
	},
	{
		camo = "xyz/skins/bloodbath",
		rarity = EPCamo.Config.Rarity["Standard"].color,
		name = "bloodbath",
		price = 100,
		animed = false
	},
	{
		camo = "xyz/skins/anime_sin",
		rarity = EPCamo.Config.Rarity["Standard"].color,
		name = "Anime Sin",
		price = 100,
		animed = false
	},
	{
		camo = "xyz/skins/blackice",
		rarity = EPCamo.Config.Rarity["Standard"].color,
		name = "blackice normal Sin",
		price = 100,
		animed = false
	},
	{
		camo = "phoenix_storms/wire/pcb_red",
		rarity = EPCamo.Config.Rarity["Standard"].color,
		name = "Pcb Red",
		price = 100,
		animed = false
	},
	{
		camo = "z_easyskins/camo/blue_wave",
		rarity = EPCamo.Config.Rarity["Mythique"].color,
		name = "Blue Wave",
		price = 100,
		animed = true
	},
	{
		camo = "z_easyskins/camo/dark_pulse",
		rarity = EPCamo.Config.Rarity["Mythique"].color,
		name = "Dark Pulse",
		price = 100,
		animed = true
	},
	{
		camo = "z_easyskins/camo/dragon",
		rarity = EPCamo.Config.Rarity["Mythique"].color,
		name = "Dragon",
		price = 100,
		animed = true
	},
	{
		camo = "z_easyskins/camo/stars",
		rarity = EPCamo.Config.Rarity["Légendaire"].color,
		name = "Stars",
		price = 100,
		animed = true
	},
	{
		camo = "lyg/camo/water_effect",
		rarity = EPCamo.Config.Rarity["Légendaire"].color,
		name = "Water Effect",
		price = 100,
		animed = true
	}
}
-- Skins wepons config
EPCamo.Config.Skins = {}
EPCamo.Config.Skins["cw_ak74"] = 2
EPCamo.Config.Skins["cw_ar15"] = 0
EPCamo.Config.Skins["cw_g3a3"] = 0
EPCamo.Config.Skins["cw_mp5"] = 0
EPCamo.Config.Skins["cw_deagle"] = 0
EPCamo.Config.Skins["cw_l115"] = 2
EPCamo.Config.Skins["cw_mr96"] = 1

EPCamo.Config.Skins["cw_scarh"] = 1
EPCamo.Config.Skins["cw_g18"] = 1
EPCamo.Config.Skins["cw_g36c"] = 1
EPCamo.Config.Skins["cw_ump45"] = 0
EPCamo.Config.Skins["cw_l85a2"] = 3
EPCamo.Config.Skins["cw_m14"] = 1
EPCamo.Config.Skins["cw_m1911"] = 2
EPCamo.Config.Skins["cw_m249_official"] = 0
EPCamo.Config.Skins["cw_m3super90"] = 0
EPCamo.Config.Skins["cw_mac11"] = 0
EPCamo.Config.Skins["cw_p99"] = 2
EPCamo.Config.Skins["cw_makarov"] = 2
EPCamo.Config.Skins["cw_shorty"] = 0
EPCamo.Config.Skins["cw_silverballer"] = 4
EPCamo.Config.Skins["cw_sv98"] = 0
EPCamo.Config.Skins["cw_vss"] = 0
--warface skins 
-- all wep at 0 (default value)
