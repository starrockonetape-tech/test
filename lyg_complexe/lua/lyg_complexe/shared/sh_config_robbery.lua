--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/lyg_complexe/shared/sh_config_robbery.lua
	trace: addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:16: in function 'SharedFile'
	addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:40: in main chunk
]]

LYGComplexe.Config = LYGComplexe.Config or {}
LYGComplexe.Config.Robbery = LYGComplexe.Config.Robbery or {}

LYGComplexe.Config.Robbery.Price = 50000
LYGComplexe.Config.Robbery.Cooldown = 900
LYGComplexe.Config.Robbery.MinPlayers = 1
LYGComplexe.Config.Robbery.MaxPlayers = 4
LYGComplexe.Config.Robbery.Duration = 600
LYGComplexe.Config.Robbery.BagModel = "models/jimmytxi/lyg/jewelry_robbery/bag.mdl"
LYGComplexe.Config.Robbery.NearbyRadius = 500

LYGComplexe.Config.Robbery.Reward = {
    min = 75000,
    max = 200000,
    rs = 50000,
}

LYGComplexe.Config.Robbery.Targets = {
    [1] = {
        name = "Bijouterie",
        pos = {
            [1] = { pos = Vector(-2638.319092, 4931.782715, 600.031250), radius = 120 },
            [2] = { pos = Vector(11145.175781, -11107.118164, 320.031250), radius = 120 },
        },
    },
    [2] = {
        name = "Banque centrale",
        pos = {
            [1] = { pos = Vector(7322.302734, 8169.564941, 1536.894653), radius = 120 },
            [2] = { pos = Vector(6584.642090, -1666.017212, 1536.031250), radius = 120 },
        },
    },
}

LYGComplexe.Config.Robbery.CameraPoints = {
    Vector(-150, -300, 80),
    Vector(200, 100, 60),
    Vector(-50, 250, 100),
}
