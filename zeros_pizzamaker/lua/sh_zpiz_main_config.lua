--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_pizzamaker/lua/sh_zpiz_main_config.lua
	trace: addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:16: in function 'PreLoadFile'
	addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:61: in function 'Initialize'
	addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:115: in function <addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:83>
]]

/*
    Addon id: e226f4ba-3ec8-468a-b615-dd31f974c7f7
    Version: v2.5.5 (stable)
*/

zpiz = zpiz or {}
zpiz.config = zpiz.config or {}
/////////////////////////////////////////////////////////////////////////////

// Bought by 76561198108260455
// Version v2.5.5

                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- adb1516ac6da120a6d69e476d1574ea1d5a170c1810e1b4ce6284a7220bb91fe

/////////////////////////// Zeros Pizzamaker /////////////////////////////

// Developed by ZeroChain:
// http://steamcommunity.com/id/zerochain/
// https://www.gmodstore.com/users/view/76561198013322242

/////////////////////////////////////////////////////////////////////////////


///////////////////////// zclib Config //////////////////////////////////////
/*
	This config can be used to overwrite the main config of zeros libary
*/
zclib.config.Debug = false
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

// The Currency
zclib.config.Currency = "€"

// Should the Currency symbol be in front or after the money value?
zclib.config.CurrencyInvert = false

// These Ranks are admins
// If xAdmin, sAdmin or SAM is installed then this table can be ignored
zclib.config.AdminRanks = {
	["superadmin"] = true
}

//zclib.config.CleanUp.SkipOnTeamChange[TEAM_STAFF] = true
/////////////////////////////////////////////////////////////////////////////


// This automaticly blacklists the entities from the pocket swep
if GM and GM.Config and GM.Config.PocketBlacklist then
	GM.Config.PocketBlacklist["zpiz_fridge"] = true
	GM.Config.PocketBlacklist["zpiz_opensign"] = true
	GM.Config.PocketBlacklist["zpiz_oven"] = true
	GM.Config.PocketBlacklist["zpiz_ingredient"] = true
	GM.Config.PocketBlacklist["zpiz_pizza"] = true
	GM.Config.PocketBlacklist["zpiz_plate"] = true
	GM.Config.PocketBlacklist["zpiz_customertable"] = true
	GM.Config.PocketBlacklist["zpiz_animbase"] = true
end

// This enables fast download
zpiz.config.FastDL = false

// What language do we want? en,de,fr,pl,pt,cn
zpiz.config.SelectedLanguage = "fr"

// Do you want to disable physgun of some entities
zpiz.config.DisablePhysgun = true

// Here you can add all the Jobs that are allowed do interact with the Fridge, Oven and OpenSign (Leave empty do disable the JobRestriction)
zpiz.config.Jobs = {
	[TEAM_COOK] = true
}
if TEAM_ZPIZ_CHEF then zpiz.config.Jobs[TEAM_ZPIZ_CHEF] = true end

// This defines how much health a entity has, Set it to -1 to disable it
zpiz.config.Damage = {
	["zpiz_fridge"] = -1,
	["zpiz_oven"] = -1,
	["zpiz_opensign"] = -1
}

// Do we want the Health do stop at the Pizza HealthCap?
zpiz.config.HealthCap = false
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

// This will remove the Owner checks so everyone can use the Pizza Oven,Fridge and Sign
zpiz.config.EquipmentSharing = true

// This will spawn the Money from the Open Sign as Entity instead of sending it directly too the Owner (Only works in DarkRP at the moment)
zpiz.config.RevenueSpawn = true
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- d25e0434a10b5ca6887a8f3f59a0f63953462d8811725a8559c921caeec236a5

// Spawns the money entity
zpiz.config.SpawnMoney = function(pos,amount)
	DarkRP.createMoneyBag(pos,amount)
end

zpiz.config.Oven = {
	// How much time till the Pizza got Burned
	BurnTime = 15
}
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
