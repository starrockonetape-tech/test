--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ep_jewelry/lua/ep_jewelry/shared/sh_config.lua
	trace: addons/ep_jewelry/lua/autorun/load_ep_jewelry.lua:16: in function 'SharedFile'
	addons/ep_jewelry/lua/autorun/load_ep_jewelry.lua:29: in main chunk
]]

EPJewelry = EPJewelry or {}
EPJewelry.Config = EPJewelry.Config or {}

-- Language of the addon, Available languages: "en", "fr", "ru", "es", "tr", "de"
EPLIB.Lang.SetLang("fr")

-- Configuration of the lockpicking system
EPJewelry.Config.LockoutTime = 60 -- Lockout time in seconds after a failure
EPJewelry.Config.AlarmSound = "buttons/button10.wav" -- Alarm sound played when the lockout is triggered
EPJewelry.Config.LockpickTime = 5 -- Time in seconds to successfully pick a lock

-- Maximum capacity of the bag (number of jewelry items)
EPJewelry.Config.BagMaxItems = 10

-- Maximum number of bags a player can carry
EPJewelry.Config.MaxBags = 1

-- Commission of the seller for laundering money (0.30 = 30%)
EPJewelry.Config.LaunderingFee = 0.30

-- Minimum number of police officers online to start a robbery
EPJewelry.Config.MinPolice = 0

-- DarkRP police teams (players in these teams count as police)
EPJewelry.Config.PoliceTeams = {
    ["TEAM_POLICE"] = true,
    ["TEAM_CHIEF"] = true,
    ["TEAM_MAYOR"] = true,
}

-- Sound played at the chest location when a robbery starts
EPJewelry.Config.RobberyAlarmSound = "ambient/alarms/alarm1.wav"

-- Model of the seller NPC
EPJewelry.Config.SellerModel = "models/gman.mdl"

EPJewelry.Config.Item = {
    ["necklace"] = {
        name = "Collier",
        model = "models/jimmytxi/lyg/jewelry_robbery/necklace_jewelry.mdl",
        color = Color(255, 255, 255),
        price = 15000,
    },
    ["diamond"] = {
        name = "Diamant",
        model = "models/jimmytxi/lyg/jewelry_robbery/diamond_jewelry.mdl",
        color = Color(30, 178, 223),
        price = 35000,
    },
    ["ruby"] = {
        name = "Rubis",
        model = "models/jimmytxi/lyg/jewelry_robbery/diamond_jewelry.mdl",
        color = Color(245, 45, 45),
        price = 50000,
    },
    ["earring"] = {
        name = "Boucle d'oreille",
        model = "models/jimmytxi/lyg/jewelry_robbery/earring_jewelry.mdl",
        color = Color(255, 255, 255),
        price = 8000,
    },
    ["ring"] = {
        name = "Bague",
        model = "models/jimmytxi/lyg/jewelry_robbery/ring_jewelry.mdl",
        color = Color(255, 255, 255),
        price = 12000,
    },
    ["bracelet"] = {
        name = "Bracelet",
        model = "models/jimmytxi/lyg/jewelry_robbery/bracelet_jewelry.mdl",
        color = Color(255, 255, 255),
        price = 20000,
    }
}