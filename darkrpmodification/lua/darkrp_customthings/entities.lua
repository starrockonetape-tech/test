--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/darkrpmodification/lua/darkrp_customthings/entities.lua
	trace: gamemodes/darkrp/gamemode/libraries/modificationloader.lua:138: in function 'loadCustomDarkRPItems'
	gamemodes/darkrp/gamemode/libraries/modificationloader.lua:149: in function 'Call'
	gamemodes/darkrp/gamemode/cl_init.lua:57: in main chunk
]]

--[[-------------------------------------------------------------------------
DarkRP custom entities
-----------------------------------------------------------------------------

This file contains your custom entities.
This file should also contain entities from DarkRP that you edited.

Note: If you want to edit a default DarkRP entity, first disable it in darkrp_config/disabled_defaults.lua
    Once you've done that, copy and paste the entity to this file and edit it.

The default entities can be found here:
https://github.com/FPtje/DarkRP/blob/master/gamemode/config/addentities.lua

For examples and explanation please visit this wiki page:
https://darkrp.miraheze.org/wiki/DarkRP:CustomEntityFields

Add entities under the following line:
---------------------------------------------------------------------------]]

-- Copyright © LiveYourGame, 2022

-- Bicraveur

DarkRP.createEntity("Cokain", {
	ent = "medic_drug_cokain",
	model = "models/cocn.mdl",
	price = 250,
	max = 2,
	cmd = "cokainbag",
	allowed = TEAM_BICRAVEUR
})

DarkRP.createEntity("Meth", {
	ent = "medic_drug_meth",
	model = "models/katharsmodels/contraband/metasync/blue_sky.mdl",
	price = 250,
	max = 2,
	cmd = "methbag",
	allowed = TEAM_BICRAVEUR
})

DarkRP.createEntity("Lean", {
	ent = "medic_drug_lean",
	model = "models/drugs/dextro.mdl",
	price = 250,
	max = 2,
	cmd = "leanbag",
	allowed = TEAM_BICRAVEUR
})

DarkRP.createEntity("Weed", {
	ent = "medic_drug_weed",
	model = "models/katharsmodels/contraband/zak_wiet/zak_wiet.mdl",
	price = 250,
	max = 2,
	cmd = "weedbag",
	allowed = TEAM_BICRAVEUR
})