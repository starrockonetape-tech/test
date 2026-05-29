--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_methlab2/lua/zmlab2/sh_equipment_config.lua
	trace: addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:21: in function 'PreLoadFile'
	addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:84: in function 'Initialize'
	addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:162: in function <addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:131>
]]

/*
    Addon id: a36a6eee-6041-4541-9849-360baff995a2
    Version: v1.4.1 (stable)
*/

zmlab2 = zmlab2 or {}
zmlab2.config = zmlab2.config or {}
zmlab2.config.Equipment = zmlab2.config.Equipment or {}
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- ba7e3f5f309a94d6b94dbb069546a997f29393d5f6efcfc1acd3010dbcb7008b

// Here are all the entities which can be bought / build
zmlab2.config.Equipment.List = {
	[1] = {
		name = zmlab2.language["ventilation_title"],
		desc = zmlab2.language["ventilation_desc"],
		class = "zmlab2_machine_ventilation",
		model = "models/zerochain/props_methlab/zmlab2_ventilation.mdl",
		price = 1000,
		limit = 4,
	},
	[2] = {
		name = zmlab2.language["storage_title"],
		desc = zmlab2.language["storage_desc"],
		class = "zmlab2_storage",
		model = "models/zerochain/props_methlab/zmlab2_storage.mdl",
		price = 1000,
		limit = 2,
	},
	[3] = {
		name = zmlab2.language["furnace_title"],
		desc = zmlab2.language["furnace_desc"],
		class = "zmlab2_machine_furnace",
		model = "models/zerochain/props_methlab/zmlab2_furnance.mdl",
		price = 1000,
		limit = 3,
	},
	[4] = {
		name = zmlab2.language["mixer_title"],
		desc = zmlab2.language["mixer_desc"],
		class = "zmlab2_machine_mixer",
		model = "models/zerochain/props_methlab/zmlab2_mixer.mdl",
		price = 1000,
		limit = 3,
	},
	[5] = {
		name = zmlab2.language["filter_title"],
		desc = zmlab2.language["filter_desc"],
		class = "zmlab2_machine_filter",
		model = "models/zerochain/props_methlab/zmlab2_filter.mdl",
		price = 1000,
		limit = 3,
	},
	[6] = {
		name = zmlab2.language["filler_title"],
		desc = zmlab2.language["filler_desc"],
		class = "zmlab2_machine_filler",
		model = "models/zerochain/props_methlab/zmlab2_filler.mdl",
		price = 1000,
		limit = 3,
	},
	[7] = {
		name = zmlab2.language["frezzer_title"],
		desc = zmlab2.language["frezzer_desc"],
		class = "zmlab2_machine_frezzer",
		model = "models/zerochain/props_methlab/zmlab2_frezzer.mdl",
		price = 1000,
		limit = 3,
	},
	[8] = {
		name = zmlab2.language["packingtable_title"],
		desc = zmlab2.language["packingtable_desc"],
		class = "zmlab2_table",
		model = "models/zerochain/props_methlab/zmlab2_table.mdl",
		price = 1000,
		limit = 2,
	}
}
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 66bb3c50f04e66f4742d40f853d8c1a1ea6d03f6af1097f48fd69172f40c300e
