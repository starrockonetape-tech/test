--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/lyg_complexe/shared/sh_config.lua
	trace: addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:16: in function 'SharedFile'
	addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:35: in main chunk
]]

LYGComplexe.Config = LYGComplexe.Config or {}
LYGComplexe.Config.Price = 5000000
----------
-- Complexe spawn Origine
----------
LYGComplexe.Config.InitComplexe = {
	props1 = "models/perso/spy/lyg_complexe1.mdl",
	props2 = "models/perso/spy/lyg_complexe2.mdl",
	pos = Vector(1237, 5089, 5105),
	ang = Angle(0, 0, 0)
}

LYGComplexe.Config.Spawn = Vector(-1219.801025, -424.115234, -41.535156)



LYGComplexe.Config.Missions = {
    printer_rs = {
        name        = "Récupérer 1 000 000€ depuis des printers",
        type        = "printerrs",
        amount      = 1000000,
        reward      = { rs = 25000 }
    },
    buy_supreme = {
        name        = "Acheter un printer supreme",
        type        = "buyPrinter",
        printerType = "Supreme",
        reward      = { rs = 50000 }
    },
    play_hour = {
        name        = "Jouer une heure sans être AFK",
        type        = "playTime",
        duration    = 3600,
        reward      = { rs = 25000 }
    },
    collect_cocaine_100 = {
        name        = "Collecter 100 unités de Cocaïne",
        type        = "collectDrug",
        drugType    = "Cocaïne",
        amount      = 100,
        reward      = { rs = 25000 }
    },
    collect_opium_500 = {
        name        = "Collecter 500 unités d'Opium",
        type        = "collectDrug",
        drugType    = "Opium",
        amount      = 500,
        reward      = { rs = 45000 }
    },
    collect_heroine_500 = {
        name        = "Collecter 500 unités d'Héroïne",
        type        = "collectDrug",
        drugType    = "Héroïne",
        amount      = 500,
        reward      = { rs = 45000 }
    },
    collect_cocaine_500 = {
        name        = "Collecter 500 unités de Cocaïne",
        type        = "collectDrug",
        drugType    = "Cocaïne",
        amount      = 500,
        reward      = { rs = 45000 }
    },
    casino_robbery = {
        name        = "Braquage de casino",
        type        = "bankrobbery",
        amount      = 1,
        reward      = { rs = 175000 }
    },
}

----------
-- Upgrades
----------
LYGComplexe.Config.Upgrade = {
    [1] = {
        name = "Munitions",
        color = Color(95, 126, 74),
        description = "Ajoute la possibilité de recharger vos munitions",
        cost = 1000000,
        icon = "lyg_complexe/icons/kills.png",
        disable = true,
    },
    [2] = {
        name = "Garage",
        color = Color(175, 175, 175),
        description = "Ajout d'un garagiste et de voiture dans votre complexe",
        cost = 300,
        icon = "lyg_complexe/icons/car.png",
        disable = true,
    },
    [4] = {
        name = "Apparence",
        color = Color(196, 47, 188),
        description = "Ajoute la possibilité de personnaliser l'apparence de votre complexe.",
        cost = 500000,
        icon = "lyg_complexe/icons/appearance.png",
        disable = false,
    },
    [8] = {
        name = "Anti incendie",
        color = Color(219, 125, 38),
        description = "Permet d'installer des systèmes anti-incendie pour protéger vos structures des flammes.",
        cost = 20000,
        icon = "lyg_complexe/icons/icon_hot.png",
        disable = true,
    },
    [16] = {
        name = "Satellite",
        color = Color(51, 113, 228),
        description = "Ajoute un satellite de surveillance pour mieux contrôler et surveiller votre environnement.",
        cost = 3000000,
        icon = "lyg_complexe/icons/link.png",
        disable = false,
    },
    [32] = {
        name = "Sécurité",
        color = Color(70, 214, 106),
        description = "Renforce la sécurité de vos installations avec des verrous et des systèmes de surveillance avancés.",
        cost = 300000,
        icon = "lyg_complexe/icons/icon_locked.png",
        disable = true,
    },
    [64] = {
        name = "Respawn",
        color = Color(82, 82, 82),
        description = "Permet de réapparaître directement dans votre complexe.",
        cost = 300,
        icon = "lyg_complexe/icons/icon_next.png",
        disable = true,
    },
    [128] = {
        name = "Braquage",
        color = Color(220, 40, 40),
        description = "Débloque l'accès aux missions de braquage de bijouterie.",
        cost = 2000000,
        icon = "lyg_complexe/icons/money.png",
        disable = false,
    },
    [256] = {
        name = "Hack Caméras",
        color = Color(220, 50, 50),
        description = "Permet de pirater les caméras de la gendarmerie pour les espionner ou les désactiver.",
        cost = 1250000,
        icon = "lyg_complexe/icons/link.png",
        disable = false,
    },
    [512] = {
        name = "Pétrole",
        color = Color(180, 120, 40),
        description = "Débloque l'accès au marché pétrolier. Extrayez, stockez et vendez du pétrole.",
        cost = 2500000,
        icon = "lyg_complexe/icons/money.png",
        disable = false,
    },
}