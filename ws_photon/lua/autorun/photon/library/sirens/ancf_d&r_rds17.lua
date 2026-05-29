--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ws_photon/lua/autorun/photon/library/sirens/ancf_d&r_rds17.lua
	trace: addons/ws_photon/lua/autorun/photon/library/emv_sirens.lua:674: in function 'IncludeSiren'
	addons/ws_photon/lua/autorun/photon/library/emv_sirens.lua:679: in main chunk
	[C]: in function 'include'
	addons/ws_photon/lua/autorun/photon/sh_emv_init.lua:40: in main chunk
	[C]: in function 'include'
	addons/ws_photon/lua/autorun/emv_init.lua:15: in main chunk
]]

if not EMVU then return end

EMVU.AddCustomSiren("ancf_d&r_rds_17", {
	Name = "RDS 17",
	Category = "D&R",
	Set = {
		{
			Name = "INTER-CLEAR",
			Sound = "emv/sirens/d&r/rds-17/inter-clear.wav",
			Icon = "phaser"
		},
		{
			Name = "WAIL",
			Sound = "emv/sirens/d&r/rds-17/wail.wav",
			Icon = "wail"
		},
		{
			Name = "YELP",
			Sound = "emv/sirens/d&r/rds-17/yelp.wav",
			Icon = "yelp"
		},
		{
			Name = "STINGER",
			Sound = "emv/sirens/d&r/rds-17/stinger.wav",
			Icon = "phaser"
		}
	},
	Horn = "emv/sirens/d&r/rds-17/airhorn.wav"
})