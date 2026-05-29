--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/lyg_complexe/shared/sh_config_custom.lua
	trace: addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:16: in function 'SharedFile'
	addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:36: in main chunk
]]

LYGComplexe.Config = LYGComplexe.Config or {}
LYGComplexe.Config.Custom = LYGComplexe.Config.Custom or {}

LYGComplexe.Config.Custom.colors = {
    {Color(200, 0, 0), Color(255, 0, 0)},
    {Color(0, 200, 0), Color(0, 255, 0)},
    {Color(0, 0, 200), Color(0, 0, 255)},
    {Color(200, 200, 0), Color(255, 255, 0)},
    {Color(200, 0, 200), Color(255, 0, 255)},
    {Color(0, 200, 200), Color(0, 255, 255)},
    {Color(200, 100, 0), Color(255, 150, 0)},
    {Color(100, 0, 200), Color(150, 0, 255)},
    {Color(200, 200, 200), Color(255, 255, 255)},
    {Color(50, 50, 50), Color(100, 100, 100)}
}

LYGComplexe.Config.Custom.laserConfigs = {
    {
        startPos = Vector(-138.891342, 4849.460938, 4992.999023),
        endPos = Vector(-138.930374, 6096.818359, 4992.999023),
        beamColor = Color(0, 140, 255),
        beamWidth = 10
    },
    {
        startPos = Vector(181.015350, 6096.849609, 4992.999023),
        endPos = Vector(181.200424, 4849.249023, 4994.295410),
        beamColor = Color(0, 140, 255),
        beamWidth = 10
    },
    {
        startPos = Vector(-730.606628, 6642.146973, 4992.999023),
        endPos = Vector(-729.980286, 6992.158691, 4992.999023),
        beamColor = Color(0, 140, 255),
        beamWidth = 10
    },
    {
        startPos = Vector(-275.986603, 6980.318848, 4993),
        endPos = Vector(-275.986694, 6660.971191, 4993),
        beamColor = Color(0, 140, 255),
        beamWidth = 10
    }
}

