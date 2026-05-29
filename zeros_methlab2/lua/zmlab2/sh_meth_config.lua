--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_methlab2/lua/zmlab2/sh_meth_config.lua
	trace: addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:21: in function 'PreLoadFile'
	addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:82: in function 'Initialize'
	addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:162: in function <addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:131>
]]

/*
    Addon id: a36a6eee-6041-4541-9849-360baff995a2
    Version: v1.3.7 (stable)
*/

zmlab2 = zmlab2 or {}
zmlab2.config = zmlab2.config or {}
zmlab2.config.MethTypes = {}
local function AddMeth(data) return table.insert(zmlab2.config.MethTypes,data) end

AddMeth({
	name = zmlab2.language["meth_title"],
	desc = zmlab2.language["meth_desc"],

	// The money value per gram if the quality is perfect (100%)
	price = 30,

	// Color of the meth
	color = Color(187, 230, 210, 255),

	// The crystall model which gets used in the Filter Interface
	crystal_mdl = "models/zerochain/props_methlab/zmlab2_crystall02.mdl",

	// Can be used to overwrite the material
	material = {
		diff = "zerochain/props_methlab/meth/zmlab2_meth_type02_diff",
		nrm = "zerochain/props_methlab/meth/zmlab2_meth_type02_nrm",
	},

	// Defines how hard the minigame for this methtype is (1-10)
	// 1 = Easy , 10 = Expert
	difficulty = 5,

	// Defines how much meth this type produces
	batch_size = 2500,

	// How many Methylamin Barrels and Aluminium are needed
	recipe_barrel = 1,
	recipe_alu = 2,


	// How long is one mix cycle in the mixer machine for this meth type (seconds)
	mix_time = 15,

	// How long does it take to vent this meth type in the mixer machine (seconds)
	vent_time = 25,

	// How long does the Filter Machine need to compose / produce the meth (seconds)
	filter_time = 60,


	// Can be used to call some custom code when the player consums this type of meth (Gets called once per "E - Press" on a meth bag)
	OnConsumption = function(ply,meth_type,meth_quality)

		/*
			//Here are some modificators you can use (All of them are the Max Value and if applied will scale themself depending on Meth Quality)

			// A movement speed multiplier
			ply.zmlab2_Effect_Speed = 3

			// A damage multiplier for any damage inflicted on the player
			ply.zmlab2_Effect_DMG = 0.5

			//Same damage multiplier can be used as a table instead to only modify certain damage types
			ply.zmlab2_Effect_DMG = {
				[DMG_FALL] = 0
			}
		*/

		ply.zmlab2_Effect_Speed = 1.5
		ply.zmlab2_Effect_DMG = 0.5
	end,
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

	// Called once the effect has ended or before another effect replaced this effect
	OnEffectEnd = function(ply) end,

	// Some values for the screeneffect
	visuals = {
		// The music to play while high (audio file needs loop points in order to loop)
		//music = "path/to/file.wav",

		// The particle effect which gets created when the player is high
		effect = "zmlab2_high_effect01",

		MaterialOverlay = "effects/tp_eyefx/tpeye3",
		MotionBlur = true,
		Bloom = true,

		// Particle effects which get created when the meth gets moved/ made
		effect_breaking = "zmlab2_meth_breaking",
		effect_filling = "zmlab2_meth_filling",
		effect_exploding = "zmlab2_meth_explo",
		effect_mixer_liquid = "zmlab2_mixer_liquid",
		effect_mixer_exhaust = "zmlab2_mixer_exhaust",
	},

	// Which rank is allowed to make this methtype?
	/*
	rank = {
		["vip"] = true,
	},
	*/
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- d185afcbeb3a52e5ab0b49c302b7e7c909a08cac427826b78214a98fff88934f

	// Which job is allowed to make this methtype?
	/*
	job = {
		[TEAM_ZMLAB2_COOK] = true
	},
	*/

	// You can use this to restrict this methtype for any other reason
	/*
	customcheck = function(ply)
		if ply:Nick() ~= "Walter White" then return false end
	end,
	*/
})
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

AddMeth({
    name = zmlab2.language["bluemeth_title"],
    desc = zmlab2.language["bluemeth_desc"],
    price = 40,
    color = Color(40, 201, 230, 255),
    crystal_mdl = "models/zerochain/props_methlab/zmlab2_crystall02.mdl",
    material = {
        diff = "zerochain/props_methlab/meth/zmlab2_meth_type02_diff",
        nrm = "zerochain/props_methlab/meth/zmlab2_meth_type02_nrm",
    },
    difficulty = 10,
    batch_size = 2500,
    recipe_barrel = 2,
    recipe_alu = 1,
    mix_time = 60,
    vent_time = 120,
    filter_time = 120,
    OnConsumption = function(ply,meth_entity,meth_quality)
        ply.zmlab2_Effect_DMG = 0.5
        ply.zmlab2_Effect_Speed = 3
    end,
    visuals = {
        music = "zmlab2/meth_music_blue.wav",
        effect = "zmlab2_high_effect01",
        MaterialOverlay = "effects/tp_eyefx/tpeye3",
        MotionBlur = true,
        Bloom = true,
        effect_breaking = "zmlab2_meth_breaking_blue",
        effect_filling = "zmlab2_meth_filling_blue",
        effect_exploding = "zmlab2_meth_explo_blue",
        effect_mixer_liquid = "zmlab2_mixer_liquid_blue",
        effect_mixer_exhaust = "zmlab2_mixer_exhaust_blue",
    }
})
