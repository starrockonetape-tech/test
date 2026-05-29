--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ws_photon/lua/autorun/photon/library/auto/dome_green.lua
	trace: addons/ws_photon/lua/autorun/photon/library/emv_auto.lua:33: in main chunk
	[C]: in function 'include'
	addons/ws_photon/lua/autorun/photon/sh_emv_init.lua:43: in main chunk
	[C]: in function 'include'
	addons/ws_photon/lua/autorun/emv_init.lua:15: in main chunk
]]

AddCSLuaFile()

local G = "GREEN"
local name = "Dome Light Green"

local COMPONENT = {}
COMPONENT.Base = "Dome Light Amber"
COMPONENT.Skin = 3
COMPONENT.Sections = {
	["auto_light_dome"] = {
		[1] = { { 1, G } },
		[2] = { { 2, G } },
	},
}

EMVU:AddAutoComponent(COMPONENT, name)
