--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_fruitslicer/lua/sh_zfs_config_main.lua
	trace: addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:20: in function 'PreLoadFile'
	addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:68: in function 'Initialize'
	addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:133: in function <addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:102>
]]

/*
    Addon id: ed875db8-901f-4a77-9a9e-38679a156e38
    Version: 3.1.0 (stable)
*/

zfs = zfs or {}
zfs.config = zfs.config or {}

/////////////////////////////////////////////////////////////////////////////

// Bought by 76561198108260455
// Version 3.1.0
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 87ec6a1a43fc7b35ae3d8fa59d7b8de741ddee7dbbd229803ee724069df147d0

/////////////////////////// Zeros FruitSlicer /////////////////////////////

// Developed by ZeroChain:
// http://steamcommunity.com/id/zerochain/
// https://www.gmodstore.com/users/view/76561198013322242
// https://www.artstation.com/zerochain

/////////////////////////////////////////////////////////////////////////////


///////////////////////// zclib Config //////////////////////////////////////
/*
	This config can be used to overwrite the main config of zeros libary
*/
//zclib.config.Debug = true
/*
// The Currency
zclib.config.Currency = "€"

// Should the Currency symbol be in front or after the money value?
zclib.config.CurrencyInvert = false

// These Ranks are admins
// If xAdmin, sAdmin or SAM is installed then this table can be ignored
zclib.config.AdminRanks = {
	["superadmin"] = true
}
*/
//zclib.config.CleanUp.SkipOnTeamChange[TEAM_STAFF] = true
/////////////////////////////////////////////////////////////////////////////

// This enables FastDownload
zfs.config.FastDL = false

// What Language should we use
// Currently we support: en , de , fr , pl , pt , es , cn , ru , tr
zfs.config.selectedLanguage = "fr"

// These Jobs are allowed do interact with the fruitslicer, Leave empty to disable job check
zfs.config.Jobs = {
	[TEAM_SMOOTHIE] = true,
}

// What should the SmoothieShop look like,  1 = California, 2 = India
zfs.config.Theme = 1
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 6525853e5c47462f4957a4607ff2f12e4d9303c8162af0bc9f81aea2a40a9df3

// Can the Creator of the fruitcup buy the fruitcup?
zfs.config.FruitcupCreatorBuy = true

// If set to true then finished smoothies are dropped to the floor instead of being placed on the shop for selling
zfs.config.DisableSell = false

// These are the fruits which get loaded in the entity on spawn
zfs.config.StartStorage = {}
zfs.config.StartStorage[ZFS_FRUIT_MELON] = 15
zfs.config.StartStorage[ZFS_FRUIT_BANANA] = 10
zfs.config.StartStorage[ZFS_FRUIT_STRAWBERRYS] = 15

zfs.config.Price = {
	// Do we allow the players do change the price of each Product
	// *Note* If set to false then there will be a Fruit Variation Charge on the Base Price
	// that uses the zfs.config.Price.FruitMultiplicator too incourage the Production of more complex Smoothies
	Custom = true,

	// This is the minimum Custom Price the players can set it to
	Minimum = 250,

	// This is the maximum Custom Price the players can set it to
	Maximum = 10000,

	// This is the percentage of what the Smoothie will cost more when using multiple fruit types
	// *Note Only works if zfs.config.Price.Custom is set to false
	FruitMultiplicator = 0.7 // 0.5 = +50% extra cost
}

zfs.config.Health = {
	// Do we want do cap the Health to MaxHealth if we get over it
	// *Examble* Player has 90 Health , MaxHealth = 100 , FruitCup gives Player 25 ExtraHealth , Players Health gets caped at 100
	HealthCap = true,

	// This is the Max Health the player can get from the Smoothies
	MaxHealthCap = 200,
}
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 74ab0b3c578467905e9a4de9a1946afcd49bbea67939ba5db3c8c04b0909c19f

zfs.config.Knife = {
	Damage = 3
}

zfs.config.FruitBox = {
	Amount = 10
}
