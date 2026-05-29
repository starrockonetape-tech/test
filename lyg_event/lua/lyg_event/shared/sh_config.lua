--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_event/lua/lyg_event/shared/sh_config.lua
	trace: addons/lyg_event/lua/autorun/loader_ep_lyg_event.lua:33: in function 'loadFiles'
	addons/lyg_event/lua/autorun/loader_ep_lyg_event.lua:39: in main chunk
]]

LYGEVENT = LYGEVENT or {}
LYGEVENT.Config = LYGEVENT.Config or {}


// list of player can allow annimateur perms
LYGEVENT.Config.Manager = {
    ["76561198364642919"] = true,
    ["76561199013527221"] = true,
}
 

// Default value if event is active
LYGEVENT.Config.Event = false


// wep blacklist 
LYGEVENT.Config.blacklist_wp = {
	["m9k_davy_crockett"] = true,
	["m9k_m202"] = true,
	["m9k_orbital_strike"] = true,
	["m9k_rpg7"] = true,
	["m9k_matador"] = true,
	["m9k_m79gl"] = true,
	["m9k_nitro"] = true,
	["m9k_nerve_gas"] = true,
	["m9k_hsg2"] = true,
	["m9k_minigun"] = true,
}

// config props chalet 

LYGEVENT.Config.ChaletPropConfig = {
    {
        model = "models/hunter/plates/plate24x32.mdl",
        offset = Vector(2308.325684, -12290.143555, 545.579956),
        ang = Angle(-90.000, 0.000, 180.000)
    },
    {
        model = "models/hunter/plates/plate24x32.mdl",
        offset = Vector(2308.325684, -13790.143555, 545.579956),
        ang = Angle(-90.000, 0.000, 180.000)
    },
    {
        model = "models/hunter/plates/plate24x32.mdl",
        offset = Vector(2308.325684, -15290.143555, 545.579956),
        ang = Angle(-90.000, 0.000, 180.000)
    },
    {
        model = "models/hunter/plates/plate24x32.mdl",
        offset = Vector(13997.076172, -205.622391, 1535.754272),
        ang = Angle(90.000, 90.000, 180.000)
    },
    {
        model = "models/hunter/plates/plate24x32.mdl",
        offset = Vector(14997.076172, -205.622391, 1535.754272),
        ang = Angle(90.000, 90.000, 180.000)
    },
    {
        model = "models/hunter/plates/plate24x32.mdl",
        offset = Vector(14997.076172, -205.622391, 635.754272),
        ang = Angle(90.000, 90.000, 180.000)
    },
}