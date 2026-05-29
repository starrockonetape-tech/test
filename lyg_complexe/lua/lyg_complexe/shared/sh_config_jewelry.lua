--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/lyg_complexe/shared/sh_config_jewelry.lua
	trace: addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:16: in function 'SharedFile'
	addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:41: in main chunk
]]

LYGComplexe.Config = LYGComplexe.Config or {}
LYGComplexe.Config.Jewelry = LYGComplexe.Config.Jewelry or {}

-- Prix pour lancer le braquage de bijouterie
LYGComplexe.Config.Jewelry.Price = 75000

-- Nombre minimum de joueurs dans le complexe pour lancer
LYGComplexe.Config.Jewelry.MinPlayers = 2

-- Cooldown entre deux braquages (en secondes)
LYGComplexe.Config.Jewelry.Cooldown = 1200

-- Durée max de la mission (en secondes)
LYGComplexe.Config.Jewelry.Duration = 900

-- Nombre minimum d'items dans le sac pour valider le retour
LYGComplexe.Config.Jewelry.MinBagItems = 5

-- Récompense de base en RS (ressources) pour le retour des sacs
LYGComplexe.Config.Jewelry.Reward = {
    rs = 75000,
}

-- Multiplicateur selon le temps :
-- Si retour avant Duration : bonus jusqu'à MaxMultiplier (x2)
-- Si retour après Duration : malus jusqu'à MinMultiplier (x0.5)
-- GraceDuration = temps supplémentaire après Duration avant d'atteindre le min
LYGComplexe.Config.Jewelry.MaxMultiplier = 2.0
LYGComplexe.Config.Jewelry.MinMultiplier = 0.5
LYGComplexe.Config.Jewelry.GraceDuration = 600
