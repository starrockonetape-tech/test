--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/lyg_complexe/shared/sh_config_petroleum.lua
	trace: addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:16: in function 'SharedFile'
	addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:42: in main chunk
]]

LYGComplexe.Config = LYGComplexe.Config or {}
LYGComplexe.Config.Petroleum = LYGComplexe.Config.Petroleum or {}

----------
-- Upgrade bit pour débloquer le pétrole
----------
LYGComplexe.Config.Petroleum.UpgradeBit = 512

----------
-- Stock global du serveur (barils disponibles par jour)
----------
LYGComplexe.Config.Petroleum.DailySupply = 500
LYGComplexe.Config.Petroleum.SupplyResetHour = 6 -- Heure de reset (6h du matin)

----------
-- Extracteur
----------
LYGComplexe.Config.Petroleum.Extractor = {
    Model = "models/zerochain/props_oilrush/zor_drilltower.mdl",
    Price = 150000,
    MaxOwned = 3,
    ProductionTime = 60,    -- Secondes pour produire 1 baril
    Capacity = 5,           -- Barils max dans l'extracteur
    PlacementRange = 200,   -- Distance min entre extracteurs
    HealthMax = 100,
}

----------
-- Cuve de stockage
----------
LYGComplexe.Config.Petroleum.Tank = {
    Model = "models/zerochain/props_growop2/zgo2_watertank.mdl",
    MaxStorage = 50,        -- Max barils dans la cuve
}

----------
-- Baril
----------
LYGComplexe.Config.Petroleum.Barrel = {
    Model = "models/props_borealis/bluebarrel001.mdl",
    CarryMax = 6,           -- Max barils transportables en même temps
}
----------
-- Marché / Prix
----------
LYGComplexe.Config.Petroleum.Market = {
    BasePrice = 25000,      -- Prix de base d'un baril
    MinPrice = 5000,        -- Prix plancher
    MaxPrice = 80000,       -- Prix plafond
    UpdateInterval = 300,   -- Mise à jour du prix toutes les 5 minutes
    VolatilityFactor = 0.15,-- Facteur de volatilité
    SupplyImpact = 0.5,     -- Plus y a de ventes, plus le prix baisse
    HistoryDays = 3,        -- Jours d'historique gardés pour l'influence
}

----------
-- Zones de pétrole sur la map
----------
LYGComplexe.Config.Petroleum.Zones = {
    [1] = {
        name = "Zone Industrielle",
        pos = Vector(-4849, -14308, 152),
        radius = 800,
        maxOil = 80,
        regenRate = 2,      -- Barils qui se régénèrent par cycle (5 min)
        color = Color(180, 120, 40),
    },
    [2] = {
        name = "Port Maritime",
        pos = Vector(5003, -2448, 1598),
        radius = 600,
        maxOil = 60,
        regenRate = 1.5,
        color = Color(200, 100, 30),
    },
    [3] = {
        name = "Désert",
        pos = Vector(11840, 11564, 1600),
        radius = 1000,
        maxOil = 120,
        regenRate = 3,
        color = Color(160, 140, 50),
    },
    [4] = {
        name = "Forêt Nord",
        pos = Vector(-8867, 12448, 713),
        radius = 700,
        maxOil = 50,
        regenRate = 1,
        color = Color(140, 160, 60),
    },
}

----------
-- Écran TV
----------
LYGComplexe.Config.Petroleum.Screen = {
    Model = "models/jimmytxi/lpdrp/quiz/ecran.mdl",
}

----------
-- Map bounds (même que satellite)
----------
LYGComplexe.Config.Petroleum.MapMin = Vector(-15205, -15215, 0)
LYGComplexe.Config.Petroleum.MapMax = Vector(14600, 15215, 0)
