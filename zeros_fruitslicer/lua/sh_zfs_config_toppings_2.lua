--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_fruitslicer/lua/sh_zfs_config_toppings.lua
	trace: addons/zeros_fruitslicer/lua/zfruitslicer/util/cl_settings.lua:10: in main chunk
	[C]: in function 'include'
	addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:47: in function 'LoadFiles'
	addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:78: in function 'Initialize'
	addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:133: in function <addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:102>
]]

/*
    Addon id: ed875db8-901f-4a77-9a9e-38679a156e38
    Version: 3.1.0 (stable)
*/

zfs = zfs or {}
zfs.config = zfs.config or {}
zfs.config.Toppings = {}
local function AddTopping(data)
	if SERVER and data.Model then util.PrecacheModel(data.Model) end
	table.insert(zfs.config.Toppings,data)
end

//Available Benefits
// ["Health"] = ExtraHealth - 100
// ["ParticleEffect"] = Effectname   // In Mod Effects: zfs_health_effect,zfs_money_effect,zfs_energetic,zfs_ghost_effect
// ["SpeedBoost"] = SpeedBoost - 200
// ["AntiGravity"] = JumpBoost - 300
// ["Ghost"] = Alpha  - 0/255
// ["Drugs"] = ScreenEffectName  // In Mod ScreenEffects: MDMA,CACTI
// ["Armor"] = ExtraArmor - 100

// This is the item for NoTopping and should not be removed
AddTopping({
	Name = "No Topping",
	ExtraPrice = 0,
	Icon = Material("materials/zfruitslicer/ui/zfs_ui_nothing.png","smooth"),
	Model = nil,
	mScale = 1,
	Info = "At least its Free xD",
	ToppingBenefits = {},
	ToppingBenefit_Duration = -1,
	ConsumInfo = "Tasty!",
	Ranks_consume = {},
	Ranks_create = {},
	Job_consume = {}
})

AddTopping({
	// The Name of the Topping
	Name = "Baby",
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- c89ebb78249de80922d0ecc3e41472634ca86aaeabd4778d0b4090ac042410a7

	// The Extra price when adding this topping
	ExtraPrice = 1000,

	// If specified we use a icon instead of the model itself
	Icon = nil,

	// The Topping Model that gets placed on the cup
	Model = "models/props_c17/doll01.mdl",
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- c89ebb78249de80922d0ecc3e41472634ca86aaeabd4778d0b4090ac042410a7

	// The Scale of the Topping Model
	mScale = 0.5,

	// The Info of the Topping
	Info = "Stem Cells can cure cancer, so eating this gives you extra Health!",

	// The Benefits the player gets when consuming this topping
	ToppingBenefits = {
		["Health"] = 200, // This Gives the Player extra Health
		["Armor"] = 50, // This Gives the Player extra Health
	},

	// The Duration of the Benefits, this only applys to benefits that have a length. Wont to anything on Health since its Instant
	ToppingBenefit_Duration = 0,
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

	// The Info the Player gets when consuming the Fruicup
	ConsumInfo = "You feel very Healthy!",
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 87ec6a1a43fc7b35ae3d8fa59d7b8de741ddee7dbbd229803ee724069df147d0

	// This defines the Ranks who are allowed to consume the fruit cup if he has this topping, Leave empty to not Restrict it
	Ranks_consume = {},

	// This defines the Ranks who are allowed to add this topping to the fruit cup, Leave empty to not Restrict it
	Ranks_create = {
		["superadmin"] = true
	},

	// This defines the Jobs who are allowed to consume the fruit cup if he has this topping, Leave empty to not Restrict it
	Job_consume = {
		//[TEAM_POLICE] = true,
		//[TEAM_GANG] = true,
	}
})

AddTopping({
	Name = "Coffee",
	ExtraPrice = 1000,
	Icon = nil,
	Model = "models/props_junk/garbage_metalcan002a.mdl",
	mScale = 0.5,
	Info = "Not good for the Health but gives you an enery boost!",
	ToppingBenefits = {
		["ParticleEffect"] = "zfs_energetic",
		["SpeedBoost"] = 5
	},
	ToppingBenefit_Duration = 25,
	ConsumInfo = "You feel high on Energy!",
	Ranks_consume = {},
	Ranks_create = {},
	Job_consume = {}
})

AddTopping({
	Name = "Floating Orb",
	ExtraPrice = 5000,
	Icon = nil,
	Model = "models/Combine_Helicopter/helicopter_bomb01.mdl",
	mScale = 0.2,
	Info = "I found it in a crater so, do you want it?",
	ToppingBenefits = {
		["AntiGravity"] = 400
	},
	ToppingBenefit_Duration = 30,
	ConsumInfo = "You feel very light!",
	Ranks_consume = {},
	Ranks_create = {
		["superadmin"] = true
	},
	Job_consume = {}
})
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 74ab0b3c578467905e9a4de9a1946afcd49bbea67939ba5db3c8c04b0909c19f

AddTopping({
	Name = "Old Skull",
	ExtraPrice = 3000,
	Icon = nil,
	Model = "models/Gibs/HGIBS.mdl",
	mScale = 0.5,
	Info = "Some say you can enter the ghost dimension by licking it.",
	ToppingBenefits = {
		["Ghost"] = 25,
		["ParticleEffect"] = "zfs_ghost_effect"
	},
	ToppingBenefit_Duration = 30,
	ConsumInfo = "You filled with Dark Energy!",
	Ranks_consume = {},
	Ranks_create = {},
	Job_consume = {}
})

AddTopping({
	Name = "Mis Hulala",
	ExtraPrice = 6000,
	Icon = nil,
	Model = "models/props_lab/huladoll.mdl",
	mScale = 0.8,
	Info = "It says Party on the Bottom.",
	ToppingBenefits = {
		["Drugs"] = "MDMA"
	},
	ToppingBenefit_Duration = 45,
	ConsumInfo = "You tripping Ballz!",
	Ranks_consume = {},
	Ranks_create = {
		["superadmin"] = true
	},
	Job_consume = {}
})

AddTopping({
	Name = "Cactus juice",
	ExtraPrice = 6000,
	Icon = nil,
	Model = "models/props_lab/cactus.mdl",
	mScale = 0.8,
	Info = "Drink cactus juice. It'll quench ya! It's the quenchiest!",
	ToppingBenefits = {
		["Drugs"] = "CACTI"
	},
	ToppingBenefit_Duration = 45,
	ConsumInfo = "I feel quenchier!",
	Ranks_consume = {},
	Ranks_create = {},
	Job_consume = {}
})

AddTopping({
	Name = "Energy Drink",
	ExtraPrice = 5000,
	Icon = nil,
	Model = "models/props_junk/PopCan01a.mdl",
	mScale = 0.5,
	Info = "Not good for the Health but gives you an enery boost!",
	ToppingBenefits = {
		["ParticleEffect"] = "zfs_energetic",
		["SpeedBoost"] = 10
	},
	ToppingBenefit_Duration = 25,
	ConsumInfo = "You feel high on Energy!",
	Ranks_consume = {},
	Ranks_create = {
		["superadmin"] = true
	},
	Job_consume = {}
})

AddTopping({
	Name = "Helium",
	ExtraPrice = 500,
	Icon = nil,
	Model = "models/Items/combine_rifle_ammo01.mdl",
	mScale = 0.4,
	Info = "Makes you feel light headed.",
	ToppingBenefits = {
		["AntiGravity"] = 50
	},
	ToppingBenefit_Duration = 30,
	ConsumInfo = "You feel very light!",
	Ranks_consume = {},
	Ranks_create = {},
	Job_consume = {}
})

AddTopping({
	Name = "Cough Syrup",
	ExtraPrice = 100,
	Icon = nil,
	Model = "models/Items/HealthKit.mdl",
	mScale = 0.2,
	Info = "Needs no prescription.",
	ToppingBenefits = {
		["Health"] = 25
	},
	ToppingBenefit_Duration = 0,
	ConsumInfo = "You feel very Healthy!",
	Ranks_consume = {},
	Ranks_create = {},
	Job_consume = {}
})

AddTopping({
	Name = "CTD",
	ExtraPrice = 5000,
	Icon = nil,
	Model = "models/Items/battery.mdl",
	mScale = 0.5,
	Info = "Thats one of these new Cell Tarning Devices.",
	ToppingBenefits = {
		["Ghost"] = 25
	},
	ToppingBenefit_Duration = 30,
	ConsumInfo = "You feel almost invisible!",
	Ranks_consume = {},
	Ranks_create = {
		["superadmin"] = true
	},
	Job_consume = {
		["Gangster"] = true
	}
})
