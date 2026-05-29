--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_bunker/lua/lygbunker/config.lua
	trace: addons/lyg_bunker/lua/autorun/lygbunker_loader.lua:16: in function 'recursiveLoad'
	addons/lyg_bunker/lua/autorun/lygbunker_loader.lua:27: in main chunk
]]

LYGBunker.Config = LYGBunker.Config or {}
LYGBunker.Config.Prefix = "[LYG Bunker]"
LYGBunker.Config.BunkerPrice = 5000000
LYGBunker.Config.BunkerPos = Vector(-14587, 10816, -230)
LYGBunker.Config.MetalCost = 5000
LYGBunker.Config.MaximumMission = 5
LYGBunker.Config.BunkerProps = {
	{
		model = "models/mark2580/gtav/mp_office_03c/warehouse_crates/closed_bc.mdl",
		pos = Vector(255, 160, 10),
		ang = Angle(0, 90, 0),
	},
	{
		model = "models/props/cs_italy/it_mkt_table2.mdl",
		pos = Vector(-270, 160, 3),
		ang = Angle(0, 90, 0),
	},
	{
		model = "models/mark2580/gtav/mp_office_03c/warehouse_crates/closed_sc.mdl",
		pos = Vector(40, 160, 10),
		ang = Angle(0, -90, 0),
	}
}
LYGBunker.Config.Upgrades = {
	["gun"] = {
		description = "Accès à une table de craft custom. qui vous permet de crafter des armes axclusives",
		price = 500000,
		metal = 250,
		icon = "gun",
		bit = 1,
	},
	["mine"] = {
		description = "Accès à une mine radioactive exclusive qui vous permet de récuperer du Métal, attention aux radiations !",
		price = 1000000,
		metal = 500,
		icon = "mine",
		bit = 2,
	},
	["munitions"] = {
		description = "Munitions Illimité.",
		price = 1000000,
		metal = 500,
		icon = "munition",
		bit = 4,
	},
	["meth"] = {
		description = "Ajout d'une production de meth dans votre bunker.",
		price = 3000000,
		metal = 1200,
		icon = "meth",
		bit = 8,
	},
	["floor"] = {
		description = "Accès à l'étage du bunker.",
		price = 5000000,
		metal = 8600,
		icon = "étage",
		bit = 16,
	},
}
LYGBunker.Config.Missions = {
	["market"] = {
		name = "Supérette",
		description = "Faire un braquage de supérette.",
		metal = 200,
		money = 100,
	},
	["casino"] = {
		name = "Casino",
		description = "Remporter le jackpot au casino",
		metal = 100,
		money = 100,
	},
	["delivery"] = {
		name = "Livraison de colis",
		description = "Livrer un colis d'un point A à un point B.",
		metal = 100,
		money = 100,
		callback = function(ply)
			LYGBunker:StartDeliveryMission(ply)
		end,
	},
	["printer_500K"] = {
		name = "Printer 500.000 €",
		description = "Farmer 500.000€ en printant.",
		metal = 250,
		money = 100,
	},
	["printer_1M"] = {
		name = "Printer 500.000 €",
		description = "Farmer 500.000€ en printant.",
		metal = 200,
		money = 100,
	},
	-- ["lost_package"] = {
	-- 	name = "Colis perdu",
	-- 	description = "Retrouver un colis perdu avant les autres joueurs.",
	-- 	metal = 100,
	-- 	money = 100,
	-- 	callback = function(ply)
	-- 		LYGBunker:StartLostPackageMission(ply)
	-- 	end
	-- },
	["opium_500"] = {
		name = "500 Opium",
		description = "Recolter 500 d'opium.",
		metal = 200,
		money = 100,
	},
	["cocaine_500"] = {
		name = "500 Cocaine",
		description = "Recolter 500 de cocaïne.",
		metal = 200,
		money = 100,
	},
	["heroine_500"] = {
		name = "500 Héroïne",
		description = "Recolter 500 d' Héroïne.",
		metal = 200,
		money = 100,
	},
	["playtime_1H"] = {
		name = "1H de playtime",
		description = "Jouer 1 heure hors AFK.",
		metal = 200,
		money = 100,
		callback = function(ply)
			LYGBunker:StartPlaytimeMission(ply, 60)
		end
	},
}
LYGBunker.Config.LostPackageZones = {
	["Mairie"] = {Vector(-3339, -1534, 64), Vector(-8258, -7405, 72)},
	["Taco bell"] = {Vector(-2834, 2700, 608)}
}
LYGBunker.Config.DeliveryZones = {
	{
		start = Vector(-3089, 6938, 575),
		arrival = Vector(7912, 7313, 1608),
	},
}
LYGBunker.Config.MinePos = Vector(12569.810547, 14975.784180, 379.855743)
LYGBunker.Config.CraftableWeapons = {
	{
		classname = "weapon_bunker_pioche",
		metal = 250,
	},
	{
		classname = "weapon_sh_doorcharge",
		metal = 500,
	},
	{
		classname = "cw_l115",
		metal = 300,
	},
	{
		classname = "wf_wpn_smg38_rad01",
		metal = 300,
	},
}
LYGBunker.Config.MethRawMaterialsPos = Vector(-2834, 2700, 608)
