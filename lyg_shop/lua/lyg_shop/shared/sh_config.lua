--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_shop/lua/lyg_shop/shared/sh_config.lua
	trace: addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:17: in function 'SharedFile'
	addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:26: in main chunk
]]

LYGShop = LYGShop or {}
LYGShop.config = LYGShop.config or {}
LYGShop.config.boxes = LYGShop.config.boxes or {}
LYGShop.config.items = LYGShop.config.items or {}
LYGShop.config.market = LYGShop.config.market or {}

LYGShop.config.market.tax = 0.15
LYGShop.config.market.price = {
	minPrice = 10000,
	maxPrice = 50000000,
}

LYGShop.config.market.maxSellItems = 15
LYGShop.config.market.maxTime = 7 -- days


LYGShop.config.rarity = {
	["common"] = {
		name = "Commun",
		color = Color(155, 155, 155),
	},
	["uncommon"] = {
		name = "Peu Commun",
		color = Color(127, 187, 225),
	},
	["rare"] = {
		name = "Rare",
		color = Color(0, 0, 255),
	},
	["epic"] = {
		name = "Epique",
		color = Color(128, 0, 128),
	},
	["legendary"] = {
		name = "Légendaire",
		color = Color(255, 215, 0),
	},
	["mythique"] = {
		name = "Mythique",
		color = Color(255, 0, 0),
	},
}

LYGShop.config.VIPWl = {
	[5] = 2, -- vip +
	[6] = 4, -- vip premium
	[7] = 8, -- vip plat
	[8] = 8,
}

LYGShop.config.Wl = {
	["Agent Secret V.I.P"] = {
		flag = 1,
		image = "agents_secret_vip.png",
		desc = "Métier VIP avec avantages exclusifs"
	},
	["Bloods V.I.P"] = {
		flag = 2,
		image = "bloods_vip.png",
		desc = "Gang VIP + kevlar et armes au spawn"
	},
	["Crips V.I.P"] = {
		flag = 8,
		image = "crips_vip.png",
		desc = "Gang VIP + kevlar et armes au spawn"
	},
	["Enfant Bizarre V.I.P"] = {
		flag = 32,
		image = "enfant_bizarre_vip.png",
		desc = "Métier VIP avec avantages exclusifs"
	},
	["Kidnappeur V.I.P"] = {
		flag = 64,
		image = "kidnappeur_vip.png",
		desc = "Métier VIP avec avantages exclusifs"
	},
	["Psychopathe V.I.P"] = {
		flag = 128,
		image = "psychopathe_vip.png",
		desc = "Métier VIP avec avantages exclusifs"
	},
	["Tueur à Gages V.I.P"] = {
		flag = 512,
		image = "tueur_gages_vip.png",
		desc = "Métier VIP avec avantages exclusifs"
	},
	["Terroriste V.I.P"] = {
		flag = 1024,
		image = "terroriste_vip.png",
		desc = "Métier VIP avec avantages exclusifs"
	},
}