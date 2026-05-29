--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_mining/lua/ep_mining/shared/sh_config.lua
	trace: addons/lyg_mining/lua/autorun/loader_ep_lyg_mining.lua:16: in function 'SharedFile'
	addons/lyg_mining/lua/autorun/loader_ep_lyg_mining.lua:31: in main chunk
]]

----- First Load ------
EPMining.Config = EPMining.Config or {}
EPMining.Config.Mining = EPMining.Config.Mining or {}
EPMining.Players = EPMining.Players or {}
EPMining.Players.Cooldowns = EPMining.Players.Cooldowns or {}
EPMining.Players.Mining = EPMining.Players.Mining or {}
EPMining.Players.Inventory = EPMining.Players.Inventory or {}
EPMining.Players.InventoryOre = EPMining.Players.InventoryOre or {}
EPMining.Players.Model = EPMining.Players.Model or {}
EPMining.Config.Mining.Ore = {}

EPMining.Version = "V1.0.0"
--------------
--- Config ---
--------------

-- Language of the addon, Available languages: "en", "fr", "ru", "es", "tr"
EPLIB.Lang.SetLang("en")
-- name of the job that can use system
EPMining.Config.Job = "Miner"
-- Price of the pickaxe
EPMining.Config.PickaxePrice = 2000
-- Key to open inventory
EPMining.Config.OpenInventoryKey = KEY_I
-- Time to respawn rock
EPMining.Config.rockRespawnTime = 60

-- Rocks model
EPMining.Config.Rocks = {
    "models/jimmytxi/lpdrp/minerais/roche.mdl",
    "models/jimmytxi/lpdrp/minerais/roche02.mdl",
    "models/jimmytxi/lpdrp/minerais/roche03.mdl",
    "models/jimmytxi/lpdrp/minerais/roche04.mdl",
    "models/jimmytxi/lpdrp/minerais/roche05.mdl",
    "models/jimmytxi/lpdrp/minerais/roche06.mdl"
}

-- Ore Config
EPMining.AddNewOre({
    name = "Ruby", -- Name of the ore
    color = Color(240, 77, 77), -- Color of the ore
    mdl = "models/jimmytxi/lpdrp/minerais/minerai.mdl", -- Model of the ore
    mdl_ore = "models/jimmytxi/lpdrp/crusher/minerai.mdl", -- Model of the ore after processing
    max_ore_drop = 5, -- number of ore drop by rock
    max_ore_pure_in_inventory = 15, -- number of ore pure in inventory after processing
    price = 150, -- Price of the ore after processing and selling
    rarity = 1 -- 1 = common, 5 = rare, 10 = epic, 20 = legendary, more the number is high more the ore is rare
})

EPMining.AddNewOre({
    name = "Saphire",
    color = Color(84, 75, 209),
    mdl = "models/jimmytxi/lpdrp/minerais/minerai.mdl",
    mdl_ore = "models/jimmytxi/lpdrp/crusher/minerai.mdl",
    max_ore_drop = 5,
    max_ore_pure_in_inventory = 15,
    price = 150,
    rarity = 2
})

EPMining.AddNewOre({
    name = "Pyrite",
    color = Color(199, 172, 50),
    mdl = "models/jimmytxi/lpdrp/minerais/minerai.mdl",
    mdl_ore = "models/jimmytxi/lpdrp/crusher/minerai.mdl",
    max_ore_drop = 5,
    max_ore_pure_in_inventory = 15,
    price = 300,
    rarity = 2
})

EPMining.AddNewOre({
    name = "Emeraude",
    color = Color(124, 231, 115),
    mdl = "models/jimmytxi/lpdrp/minerais/minerai.mdl",
    mdl_ore = "models/jimmytxi/lpdrp/crusher/minerai.mdl",
    max_ore_drop = 5,
    max_ore_pure_in_inventory = 15,
    price = 200,
    rarity = 2
})

EPMining.AddNewOre({
    name = "Obsidian",
    color = Color(0, 0, 0),
    mdl = "models/jimmytxi/lpdrp/minerais/minerai.mdl",
    mdl_ore = "models/props_junk/rock001a.mdl",
    max_ore_drop = 10,
    max_ore_pure_in_inventory = 20,
    price = 100,
    rarity = 20
})





---------------------------------------------
-- Do not tuche this !!!!
---------------------------------------------


EPMining.Config.insideProps = {
    {
        model = "models/jimmytxi/lpdrp/shop/vendor_stencil.mdl",
        offset = Vector(0, 0, 0),
        angleOffset = Angle(0, 0, 0)
    },
    {
        model = "models/jimmytxi/lpdrp/shop/vendor_stencil.mdl",
        offset = Vector(0, 0, 0),
        angleOffset = Angle(0, 0, 0)
    },
    {
        model = "models/jimmytxi/lpdrp/crusher/minerai.mdl",
        offset = Vector(-10, 10, 28),
        angleOffset = Angle(0, -15, 0),
        color = Color(197, 43, 228)
    },
    {
        model = "models/jimmytxi/lpdrp/crusher/minerai.mdl",
        offset = Vector(-10, 30, 28),
        angleOffset = Angle(0, 50, 0),
        color = Color(231, 24, 24)
    },
    {
        model = "models/jimmytxi/lpdrp/crusher/minerai.mdl",
        offset = Vector(-10, 50, 28),
        angleOffset = Angle(0, -95, 0),
        color = Color(117, 228, 43)

    },
    {
        model = "models/jimmytxi/lpdrp/crusher/minerai.mdl",
        offset = Vector(-100, 60, 33),
        angleOffset = Angle(0, 0, 0),
        color = Color(43, 117, 228)
    },
    {
        model = "models/jimmytxi/lpdrp/crusher/minerai.mdl",
        offset = Vector(-100, 25, 33),
        angleOffset = Angle(0, 0, 0),
        color = Color(228, 185, 43)
    },
    {
        model = "models/jimmytxi/lpdrp/crusher/minerai.mdl",
        offset = Vector(-100, -10, 33),
        angleOffset = Angle(0, 0, 0),
        color = Color(55, 43, 228)
    },
    {
        model = "models/jimmytxi/lpdrp/crusher/minerai.mdl",
        offset = Vector(-100, -50, 33),
        angleOffset = Angle(0, 0, 0),
        color = Color(55, 43, 228)
    }
}

