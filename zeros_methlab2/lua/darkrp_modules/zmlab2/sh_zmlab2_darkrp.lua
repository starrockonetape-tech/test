--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_methlab2/lua/darkrp_modules/zmlab2/sh_zmlab2_darkrp.lua
	trace: gamemodes/darkrp/gamemode/libraries/modificationloader.lua:87: in function 'loadModules'
	gamemodes/darkrp/gamemode/libraries/modificationloader.lua:148: in function 'Call'
	gamemodes/darkrp/gamemode/cl_init.lua:57: in main chunk
]]

/*
    Addon id: a36a6eee-6041-4541-9849-360baff995a2
    Version: v1.3.7 (stable)
*/

hook.Add("loadCustomDarkRPItems", "zmlab2", function()
	DarkRP.createEntity("Tent Kit", {
		ent = "zmlab2_tent",
		model = "models/zerochain/props_methlab/zmlab2_tentkit.mdl",
		price = 1000,
		max = 1,
		cmd = "buytent",
		allowTools = true,
		allowed = TEAM_METHEXP
	})

	DarkRP.createEntity("Equipment Crate", {
		ent = "zmlab2_equipment",
		model = "models/zerochain/props_methlab/zmlab2_chest.mdl",
		price = 1000,
		max = 1,
		cmd = "buyequipment",
		allowed = TEAM_METHEXP
	})
end)
