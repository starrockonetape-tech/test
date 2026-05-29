--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_goldwasher/lua/darkrp_modules/zgoldwash/sh_zgw_darkrp.lua
	trace: gamemodes/darkrp/gamemode/libraries/modificationloader.lua:87: in function 'loadModules'
	gamemodes/darkrp/gamemode/libraries/modificationloader.lua:148: in function 'Call'
	gamemodes/darkrp/gamemode/cl_init.lua:57: in main chunk
]]

/*
    Addon id: fc93877c-2829-457a-90c5-e9b83cb3a3e8
    Version: v1.1.5 (stable)
*/

hook.Add("loadCustomDarkRPItems", "zgw", function()
	DarkRP.createEntity("Machine à or", {
		ent = "zgw_goldwasher",
		model = "models/zerochain/props_goldwash/zgw_goldwasher01.mdl",
		price = 5000,
		max = 1,
		cmd = "buyzgw_goldwasher",
		allowed = TEAM_MINEUR
	})

	DarkRP.createEntity("Seau à terre", {
		ent = "zgw_bucket_follow",
		model = "models/zerochain/props_goldwash/zgw_bucket.mdl",
		price = 10000,
		max = 2,
		cmd = "buyzgw_bucket_follow",
		allowed = TEAM_MINEUR
	})

	DarkRP.createEntity("Caoutchouc", {
		ent = "zgw_mat",
		model = "models/zerochain/props_goldwash/zgw_mat.mdl",
		price = 1000,
		max = 9,
		cmd = "buyzgw_mat",
		allowed = TEAM_MINEUR
	})

	DarkRP.createEntity("Lanterne", {
		ent = "zgw_lantern",
		model = "models/zerochain/props_goldwash/zgw_lantern.mdl",
		price = 1000,
		max = 2,
		cmd = "buyzgw_lantern",
		allowed = TEAM_MINEUR
	})
end)
