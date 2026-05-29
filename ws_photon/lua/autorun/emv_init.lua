--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ws_photon/lua/autorun/emv_init.lua
	trace: [C]
]]

--[[-- Photon Init
@copyright Photon Team
@release v74 Hot Sulphur Springs
@author Photon Team
--]]--

if SERVER then
	AddCSLuaFile( "photon/sh_emv_init.lua" )
	AddCSLuaFile( "photon/sh_photon_init.lua" )

	resource.AddWorkshop("339648087")
end

include( "photon/sh_photon_init.lua" )
include( "photon/sh_emv_init.lua" )