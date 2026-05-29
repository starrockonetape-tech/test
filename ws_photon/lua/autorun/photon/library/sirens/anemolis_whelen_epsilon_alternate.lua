--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ws_photon/lua/autorun/photon/library/sirens/anemolis_whelen_epsilon_alternate.lua
	trace: addons/ws_photon/lua/autorun/photon/library/emv_sirens.lua:674: in function 'IncludeSiren'
	addons/ws_photon/lua/autorun/photon/library/emv_sirens.lua:679: in main chunk
	[C]: in function 'include'
	addons/ws_photon/lua/autorun/photon/sh_emv_init.lua:40: in main chunk
	[C]: in function 'include'
	addons/ws_photon/lua/autorun/emv_init.lua:15: in main chunk
]]

---Made by: anemolis72
if not EMVU then return end

EMVU.AddCustomSiren("whelen_epsilon_alternate", {
	Name = "Epsilon Alternate",
	Category = "Whelen",
	Set = {
		{ Name = "WAIL", Sound = "emv/sirens/whelen epsilon alternate/emv_wail.wav", Icon = "wail" },
		{ Name = "YELP", Sound = "emv/sirens/whelen epsilon alternate/emv_yelp.wav", Icon = "yelp" },
		{ Name = "PHASER", Sound = "emv/sirens/whelen epsilon alternate/emv_phaser.wav", Icon = "phaser" }
	},
	Horn = "emv/sirens/whelen epsilon alternate/emv_horn.wav",
	Volume = 100
})