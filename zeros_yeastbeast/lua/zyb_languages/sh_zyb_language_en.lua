--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_yeastbeast/lua/zyb_languages/sh_zyb_language_en.lua
	trace: addons/zeros_yeastbeast/lua/autorun/zyb_load.lua:34: in function 'LoadFile'
	addons/zeros_yeastbeast/lua/autorun/zyb_load.lua:43: in function 'LoadAllFiles'
	addons/zeros_yeastbeast/lua/autorun/zyb_load.lua:58: in function 'Initialize'
	addons/zeros_yeastbeast/lua/autorun/zyb_load.lua:82: in function <addons/zeros_yeastbeast/lua/autorun/zyb_load.lua:81>
]]

/*
    Addon id: 8bd4ed2c-510f-4d53-987d-80e5314f63a3
    Version: 1.1.8 (stable)
*/

zyb = zyb or {}
zyb.language = zyb.language or {}
zyb.language.General = zyb.language.General or {}
zyb.language.NPC = zyb.language.NPC or {}

zyb.language.VGUI = zyb.language.VGUI or {}

if (zyb.config.SelectedLanguage == "en") then

    zyb.language.General["Distillery"] = "Distillery"
    zyb.language.General["MissingCooler"] = "Missing Cooler!"
    zyb.language.General["MissingCondenser"] = "Missing Condenser!"
    zyb.language.General["YeastStew"] = "Mash"
    zyb.language.General["Fuel"] = "Fuel"
    zyb.language.General["Depressurize"] = "Depressurize"
    zyb.language.General["Condenser"] = "Condenser"
    zyb.language.General["Cooler"] = "Cooler"
    zyb.language.General["ReleaseWater"] = "Release Water"
    zyb.language.General["Fermentation Barrel"] = "Fermentation Barrel"
    zyb.language.General["Yeast"] = "Yeast"
    zyb.language.General["Sugar"] = "Sugar"
    zyb.language.General["Water"] = "Water"
    zyb.language.General["Shakeit"] = "Shake it!"
    zyb.language.General["Fermenting"] = "Fermenting!"
    zyb.language.General["Cleanit"] = "Clean it!"
    zyb.language.General["WrongUserGroup"] = "Wrong UserGroup!"
    zyb.language.General["NoMoney"] = "You dont have enough money!"
    zyb.language.General["BuyInfo"] = "You bought the $ItemName Upgrade for $Currency$ItemPrice!"
    zyb.language.General["SellInfo"] = "You sold the $ItemName Upgrade for $Currency$ItemPrice!"
    zyb.language.General["ConstrtuctionCancelled"] = "Construction cancelled!"
    zyb.language.General["MoonshineJars"] = "Moonshine Jars!"
    zyb.language.General["Collect"] = "Collect"
    zyb.language.General["Extract"] = "Extract"
    zyb.language.General["Inventoryempty"] = "Moonshine Inventory is empty!"


    zyb.language.NPC["MoonshineBuyer"] = "Moonshine Buyer"
    zyb.language.NPC["Jar"] = "Jar"
    zyb.language.NPC["NoMoonshine"] = "Come back when you have some Moonshine for me!"
    zyb.language.NPC["WrongJob"] = "Wrong Job!"
    zyb.language.NPC["SellInfo"] = "You sold $Amount Jars of Moonshine for $Currency$MoneyAmount!"

    zyb.language.VGUI["Speed"] = "Speed"
    zyb.language.VGUI["Production"] = "Production"
    zyb.language.VGUI["Ranks"] = "Ranks"
    zyb.language.VGUI["UpgradeLimitReached"] = "Upgrade Limit Reached!"
    zyb.language.VGUI["UpgradeTypeLimitReached"] = "You cant have more then one Upgrade of the same type!"
    zyb.language.VGUI["UpgradeMenu"] = "Upgrade Menu"
    zyb.language.VGUI["Shop"] = "Shop"
    zyb.language.VGUI["Installed"] = "Installed"
    zyb.language.VGUI["Buy"] = "Buy"
    zyb.language.VGUI["Sell"] = "Sell"
end
