--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_family/lua/lyg_family/shared/sh_config.lua
	trace: addons/lyg_family/lua/autorun/loader_lyg_family.lua:17: in function 'SharedFile'
	addons/lyg_family/lua/autorun/loader_lyg_family.lua:43: in main chunk
]]

LYGFM.Config = LYGFM.Config or {}

LYGFM.Config.eventPoints = {
    pVaultVaultCracked = 5,
    MarketRobFinish = 2,
    LYGCtfLoot = 0.2,
    LYGDrugsOnDrugSold = 0.00001,
    EPRBRobbery = 4,
}

LYGFM.Config.BaseSpawnCost = 150000

LYGFM.Config.Levels = {
    [1] = {
        name = "Famille naissante",
        color = Color(150, 150, 150),
        icon = "⚪",
        discount = 0,
        canWar = false,
        freeSpawnPerHour = 0,
    },
    [2] = {
        name = "Famille organisée",
        color = Color(76, 175, 80),
        icon = "🟢",
        discount = 0.10,
        canWar = false,
        freeSpawnPerHour = 0,
    },
    [3] = {
        name = "Gang influent",
        color = Color(33, 150, 243),
        icon = "🔵",
        discount = 0.20,
        canWar = false,
        freeSpawnPerHour = 0,
    },
    [4] = {
        name = "Organisation criminelle",
        color = Color(156, 39, 176),
        icon = "🟣",
        discount = 0.40,
        canWar = true,
        freeSpawnPerHour = 0,
    },
    [5] = {
        name = "Cartel majeur",
        color = Color(244, 67, 54),
        icon = "🔴",
        discount = 0.40,
        canWar = true,
        freeSpawnPerHour = 1,
    },
}

LYGFM.Config.War = {
    Duration = 3600,
    PointsStake = 0.05,
    CooldownPerDay = 1,
}

function LYGFM.GetLevelData(level)
    level = math.Clamp(tonumber(level) or 1, 1, 5)
    return LYGFM.Config.Levels[level]
end

function LYGFM.GetSpawnCost(level)
    local data = LYGFM.GetLevelData(level)
    return math.floor(LYGFM.Config.BaseSpawnCost * (1 - (data.discount or 0)))
end