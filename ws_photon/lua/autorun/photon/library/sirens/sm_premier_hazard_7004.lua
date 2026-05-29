--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ws_photon/lua/autorun/photon/library/sirens/sm_premier_hazard_7004.lua
	trace: addons/ws_photon/lua/autorun/photon/library/emv_sirens.lua:674: in function 'IncludeSiren'
	addons/ws_photon/lua/autorun/photon/library/emv_sirens.lua:679: in main chunk
	[C]: in function 'include'
	addons/ws_photon/lua/autorun/photon/sh_emv_init.lua:40: in main chunk
	[C]: in function 'include'
	addons/ws_photon/lua/autorun/emv_init.lua:15: in main chunk
]]

if not EMVU then return end

local siren = {
	Name = "7004",
	Category = "Premier Hazard",
	Set = {
		{
			Name = "WAIL",
			Sound = "emv/sirens/premier hazard 7004/wail.wav",
			Icon = "wail"
		},
		{
			Name = "YELP",
			Sound = "emv/sirens/premier hazard 7004/yelp.wav",
			Icon = "yelp"
		},
		{
			Name = "PHASER",
			Sound = "emv/sirens/premier hazard 7004/priority.wav",
			Icon = "phaser"
		},
		{
			Name = "HI-LO",
			Sound = "emv/sirens/premier hazard 7004/hilo.wav",
			Icon = "hilo"
		}
	},
	Horn = "emv/sirens/premier hazard 7004/bullhorn.wav"
}
EMVU.AddCustomSiren("sm_premier_hazard_7004", siren)