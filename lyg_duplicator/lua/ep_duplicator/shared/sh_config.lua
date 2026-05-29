--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_duplicator/lua/ep_duplicator/shared/sh_config.lua
	trace: addons/lyg_duplicator/lua/autorun/load_ep_duplicator.lua:23: in function 'SharedFile'
	addons/lyg_duplicator/lua/autorun/load_ep_duplicator.lua:35: in main chunk
]]

EPDup.Config = EPDup.Config or {}

EPDup.Config.MaxDistance = 5000

EPDup.Config.MaxPropsPerSave = 75



EPDup.Config.Rank = {
    ["superadmin"] = true,
    ["admin"] = true,
}

EPDup.Config.AllowedClasses = {
    ["prop_physics"] = true
}
