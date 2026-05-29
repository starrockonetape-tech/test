--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_hudv2/lua/ep_hud/hud/config.lua
	trace: addons/lyg_hudv2/lua/autorun/loader_ep_hud.lua:8: in function 'ClientFile'
	addons/lyg_hudv2/lua/autorun/loader_ep_hud.lua:31: in main chunk
]]

EPHUD = EPHUD or {}
EPHUD.Config = EPHUD.Config or {}

EPHUD.Config.EditCommands = {
    "lyg_hud"
}


local lib_path_cross = "materials/evanpole/eplib/crosshair/"

EPLIB.Materials.Set("crosshair1" ,lib_path_cross.."aim.png")
EPLIB.Materials.Set("crosshair2" ,lib_path_cross.."crosshair.png")
EPLIB.Materials.Set("crosshair3" ,lib_path_cross.."focus.png")
