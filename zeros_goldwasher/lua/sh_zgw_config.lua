--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_goldwasher/lua/sh_zgw_config.lua
	trace: addons/zeros_goldwasher/lua/autorun/zgw_load.lua:21: in function 'PreLoadFile'
	addons/zeros_goldwasher/lua/autorun/zgw_load.lua:67: in function 'Initialize'
	addons/zeros_goldwasher/lua/autorun/zgw_load.lua:125: in function <addons/zeros_goldwasher/lua/autorun/zgw_load.lua:95>
]]

/*
    Addon id: fc93877c-2829-457a-90c5-e9b83cb3a3e8
    Version: v1.1.5 (stable)
*/

zgw = zgw or {}
zgw.config = zgw.config or {}

/////////////////////////////////////////////////////////////////////////////

// Bought by 76561198108260455
// Version v1.1.5

/////////////////////////// Zeros Gold Digger ///////////////////////////////

// Developed by ZeroChain:
// http://steamcommunity.com/id/zerochain/
// https://www.gmodstore.com/users/view/76561198013322242
// https://www.artstation.com/zerochain
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

/////////////////////////////////////////////////////////////////////////////


///////////////////////// zclib Config //////////////////////////////////////
/*
	This config can be used to overwrite the main config of zeros libary
*/
/*
// The Currency
zclib.config.Currency = "$"

// Should the Currency symbol be in front or after the money value?
zclib.config.CurrencyInvert = true

// These Ranks are admins
// If xAdmin, sAdmin or SAM is installed then this table can be ignored
zclib.config.AdminRanks = {
	["superadmin"] = true,
	["users"] = true
}
*/
//zclib.config.CleanUp.SkipOnTeamChange[TEAM_STAFF] = true
/////////////////////////////////////////////////////////////////////////////

                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- b7ef7eb9f43b248071d1526b297611893613fab832ee148f25ac2c954adb953a

// Should we use FastDL instead of the workshop contentpack?
zgw.config.FastDl = false

// Unit of Mass
zgw.config.UoM = "g"


zgw.config.Language = {}
zgw.config.Language["Upgrades"] = "Améliorations"
zgw.config.Language["BUY"] = "Acheter"
zgw.config.Language["OWNED"] = "Acheté"
zgw.config.Language["UPGRADE"] = "Améliorer"
zgw.config.Language["MissingWater"] = "Le tuyeau doit être immergé dans l'eau."
zgw.config.Language["NoMoney"] = "Vous n'avez pas assez d'argent !"
zgw.config.Language["RankRestricted"] = "Vous n'avez pas le bon grade !"
zgw.config.Language["JobRestricted"] = "Vous n'avez pas le bon métier !"
zgw.config.Language["LanternNeedSky"] = "Vous devez être dehors !"
zgw.config.Language["SellMessage"] = "Vous avez vendu $Amount pour $Money!"
zgw.config.Language["WrongOwner"] = "Ce n'est pas à vous !"
zgw.config.Language["FoundLoot"] = "Vous avez trouvé un trésor !"
zgw.config.Language["SieveWater"] = "Le tamis doit être mouillé !"
zgw.config.Language["SieveFull"] = "Le tamis est plein !"


// How much damage it takes to destroy the object, -1 disables it
zgw.config.Damageable = {
	["zgw_bucket"] = 50,
	["zgw_bucket_follow"] = 100,
	["zgw_bucket_jar"] = 35,
	["zgw_mat"] = 50,
	["zgw_lantern"] = 50
}

zgw.config.GoldVein = {

	// How often a new goldvein can appeare
	SpawnInterval = 120,

	// How much % gold can a gold vein have
	GoldRatio_min = 5,
	GoldRatio_max = 15,

	// How much GoldDirt does this goldvein have
	Amount_min = 1000,
	Amount_max = 5000,

	// How close the player needs to be before he can see a goldvein
	MaxVisibleDistance = 100,

	// How long does a goldvein exist?
	Lifetime = 60, // seconds
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 39350e8cd2ff69783bd74a83de8053cb76fb3be04aefe386381d80776547757a

	// How many goldveins are allowed to exists at the same time?
	Limit = 10,
}

zgw.config.GoldWasher = {

	// If set to false then the goldwasher spawns with pumphead which needs to be submerged in to water first
	InfiniteWater = false,

	// If above is set to false then this define the length of the rope
	RopeLength = 200,

	// How much dirt can be added before the machine is full
	MaxDirt = 10000,

	// How much dirt will be removed per wash event
	DirtPerEvent = 100,
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

	// How fast will the GoldWasher wash the dirt.
	WorkInterval = 1, // seconds

	//How much damage needs to be inflicted in order to destroy the machine
	Health = 100,

	// Should we display the gold hint on the screen when gold gets added to a rubber mat?
	GoldHint = true,

	Upgrades = {
		[1] = {
			name = "Extension",
			desc = "Agrandit la surface d'accroche",
			price = 10000,
			ranks = {},
			jobs = {},
		},
		[2] = {
			name = "Pompe améliorée",
			desc = "Augmente la vitesse",
			val = 0.25, // New WorkInterval
			price = 10000,
			ranks = {},
			jobs = {},
		},
		[3] = {
			name = "Capacité",
			desc = "Augmente la capacité en terre !",
			val = 30000, // New MaxDirt amount
			price = 10000,
			ranks = {},
			jobs = {},
		},
		[4] = {
			name = "Blindage",
			desc = "Protège des dégats",
			val = 500, // New Health
			price = 10000,
			ranks = {},
			jobs = {},
		},
	}
}

zgw.config.RubberMat = {

	// Defines how much gold can fit on the rubber mat before its full
	MaxGold = 500
}

zgw.config.Bucket = {

	// How much dirt can be added before the bucket is full
	MaxDirt = 10000,
}

zgw.config.Jar = {

	// How much gold can be added before the jar is full
	MaxGold = 1000,
}

zgw.config.Shovel = {

	// How much dirt can be moved per click
	Amount = 500,

	// What material type can be used to collect dirt from
	// See > https://wiki.facepunch.com/gmod/Enums/MAT
	MatTypes = {
		[MAT_DIRT] = true,
		[MAT_SAND] = true,
		[MAT_GRASS] = true
	},

	// Random loot will randomly appear while shoveling dirt
	RandomLoot = {
		enabled = false,

		requirements = {

			// How long after the last random loot dropped, can another one be found again (in seconds)
			cooldown = 600,

			// How many portion of gold dirt does the player need to shovel before the random loot can appear (shovel left clicks)
			digs = 50,
		},
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 5fe487fb9242d8a4bfe4f2ad5f94c9c56743e3fe3d6b5657e9bee3dfa78c803e

		// This can be a table of entity classes or "zgw_OnRandomLoot" which will call the hook instead so you can run your custom code
		/*
			// Spawns random entity from a list
			loot = {"entity_class","entity_class","entity_class"}

			// Class a custom hook to run your own code
			loot = "zgw_OnRandomLoot"
		*/
		loot = {"sent_ball"}
	}
}

// The Sieve pan is a manual way to wash gold
/*
	Right Click collect Dirt
	Left Click wash dirt
	Reload Key drop gold
*/
zgw.config.Sieve = {
	// How much gold dirt can the Sieve pan hold.
	MaxDirt = 600,

	// Does the player need to stand in water in order to use the Sieve pan?
	NeedsWater = true,
}

// The lantern can be used to sell gold nuggets (Dont ask why :I)
zgw.config.Lantern = {

	// Does the lantern need to be outside in order to be used?
	NeedSky = true,

	// How much money is 1 gram of gold worth?
	GoldValue = 50,

	// How long goes it take to perform the sell (flight time)
	Time = 10,
}
