--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_yeastbeast/lua/darkrp_modules/zerosyeastbeast/sh_zyb_darkrp.lua
	trace: gamemodes/darkrp/gamemode/libraries/modificationloader.lua:87: in function 'loadModules'
	gamemodes/darkrp/gamemode/libraries/modificationloader.lua:148: in function 'Call'
	gamemodes/darkrp/gamemode/cl_init.lua:57: in main chunk
]]

hook.Add("loadCustomDarkRPItems", "zyb", function()
	DarkRP.createEntity("Distillerie", {
		ent = "zyb_distillery",
		model = "models/zerochain/props_yeastbeast/yb_distillery_heater.mdl",
		price = 5000,
		max = 1,
		cmd = "buyzyb_distillery",
		allowed = TEAM_BRASSEUR
	})

	DarkRP.createEntity("Refroidisseur", {
		ent = "zyb_constructionkit_cooler",
		model = "models/zerochain/props_yeastbeast/yb_distillery_cooler.mdl",
		price = 3000,
		max = 1,
		cmd = "buyzyb_constructionkit_cooler",
		allowed = TEAM_BRASSEUR
	})

	DarkRP.createEntity("Condenseur", {
		ent = "zyb_constructionkit_condenser",
		model = "models/zerochain/props_yeastbeast/yb_distillery_condenser.mdl",
		price = 3000,
		max = 1,
		cmd = "buyzyb_constructionkit_condenser",
		allowed = TEAM_BRASSEUR
	})

	DarkRP.createEntity("Baril de fermentation", {
		ent = "zyb_fermbarrel",
		model = "models/zerochain/props_yeastbeast/yb_barrel.mdl",
		price = 500,
		max = 3,
		cmd = "buyzyb_fermbarrel",
		allowed = TEAM_BRASSEUR
	})

	DarkRP.createEntity("Bois", {
		ent = "zyb_fuel",
		model = "models/zerochain/props_yeastbeast/yb_wood.mdl",
		price = 50,
		max = 10,
		cmd = "buyzyb_fuel",
		allowed = TEAM_BRASSEUR
	})

	DarkRP.createEntity("Boite de pots", {
		ent = "zyb_jarpack",
		model = "models/zerochain/props_yeastbeast/yb_jarpack.mdl",
		price = 200,
		max = 4,
		cmd = "buyzyb_jarpack",
		allowed = TEAM_BRASSEUR
	})

	DarkRP.createEntity("Caisse à pots", {
		ent = "zyb_jarcrate",
		model = "models/zerochain/props_yeastbeast/yb_jarcrate.mdl",
		price = 200,
		max = 4,
		cmd = "buyzyb_jarcrate",
		allowed = TEAM_BRASSEUR
	})

	DarkRP.createEntity("Broyeur", {
		ent = "zyb_yeastgrinder",
		model =   "models/zerochain/props_yeastbeast/yb_grinder.mdl",
		price = 2000,
		max = 2,
		cmd = "buyzyb_yeastgrinder",
		allowed = TEAM_BRASSEUR
	})

	DarkRP.createEntity("Moteur de broyeur", {
		ent = "zyb_motor",
		model =  "models/zerochain/props_yeastbeast/yb_motor.mdl",
		price = 5000,
		max = 2,
		cmd = "buyzyb_motor",
		allowed = TEAM_BRASSEUR
	})

	DarkRP.createEntity("Sac en papier", {
		ent = "zyb_paperbag",
		model =  "models/zerochain/props_yeastbeast/yb_paperbag.mdl",
		price = 100,
		max = 10,
		cmd = "buyzyb_paperbag",
		allowed = TEAM_BRASSEUR
	})

	DarkRP.createEntity("Sucre", {
		ent = "zyb_sugar",
		model =  "models/zerochain/props_yeastbeast/yb_sugar.mdl",
		price = 100,
		max = 10,
		cmd = "buyzyb_sugar",
		allowed = TEAM_BRASSEUR
	})

	DarkRP.createEntity("Eau", {
		ent = "zyb_water",
		model =  "models/zerochain/props_yeastbeast/yb_water.mdl",
		price = 100,
		max = 10,
		cmd = "buyzyb_water",
		allowed = TEAM_BRASSEUR
	})

	DarkRP.createEntity("Levure", {
		ent = "zyb_yeast",
		model =  "models/zerochain/props_yeastbeast/yb_yeast.mdl",
		price = 100,
		max = 10,
		cmd = "buyzyb_yeast",
		allowed = TEAM_BRASSEUR
	})
end)
