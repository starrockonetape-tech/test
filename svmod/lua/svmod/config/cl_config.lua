--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/svmod/lua/svmod/config/cl_config.lua
	trace: addons/svmod/lua/autorun/svmod_loader.lua:28: in function 'RecursiveLoad'
	addons/svmod/lua/autorun/svmod_loader.lua:34: in function 'RecursiveLoad'
	addons/svmod/lua/autorun/svmod_loader.lua:38: in main chunk
]]

SVMOD.CFG = {}

SVMOD.CFG.Lights = {
	DrawProjectedLights = true,
	DrawShadows = false,
	DisableBlinkersOnTurn = true
}

SVMOD.CFG.Damage = {
	DrawSmoke = true
}

SVMOD.CFG.Sounds = {
	Horn = 1,
	Siren = 1
}

SVMOD.CFG.Contributor = {
	EnterpriseID = 0,
	IsEnabled = false,
	Key = ""
}