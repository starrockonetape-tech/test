--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/darkrpmodification/lua/darkrp_modules/classicadvert/cl_advert.lua
	trace: gamemodes/darkrp/gamemode/libraries/modificationloader.lua:103: in function 'loadModules'
	gamemodes/darkrp/gamemode/libraries/modificationloader.lua:148: in function 'Call'
	gamemodes/darkrp/gamemode/cl_init.lua:57: in main chunk
]]

-- Copyright © LiveYourGame, 2022
-- based on the old advert of DarkRP

DarkRP.addChatReceiver("/pub", "Parler en publicité", function(ply) return true end)
