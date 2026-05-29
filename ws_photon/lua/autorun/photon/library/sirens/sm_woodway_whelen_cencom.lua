--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ws_photon/lua/autorun/photon/library/sirens/sm_woodway_whelen_cencom.lua
	trace: addons/ws_photon/lua/autorun/photon/library/emv_sirens.lua:674: in function 'IncludeSiren'
	addons/ws_photon/lua/autorun/photon/library/emv_sirens.lua:679: in main chunk
	[C]: in function 'include'
	addons/ws_photon/lua/autorun/photon/sh_emv_init.lua:40: in main chunk
	[C]: in function 'include'
	addons/ws_photon/lua/autorun/emv_init.lua:15: in main chunk
]]

if not EMVU then return end

local siren = {
	Name = "Woodway Whelen Cencom",
	Category = "Woodway Eng.",
	Set = {
		{
			Name = "WAIL",
			Sound = "emv/sirens/woodway whelen cencom/wail.wav",
			Icon = "wail"
		},
		{
			Name = "YELP",
			Sound = "emv/sirens/woodway whelen cencom/yelp.wav",
			Icon = "yelp"
		},
		{
			Name = "PHASER",
			Sound = "emv/sirens/woodway whelen cencom/priority.wav",
			Icon = "phaser"
		}
	},
	Horn = "emv/sirens/premier hazard 7004/bullhorn.wav" -- uses the same bullhorn
}
EMVU.AddCustomSiren("sm_woodway_whelen_cencom", siren)