--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ws_photon/lua/autorun/photon/library/sirens/anemolis_chp_bike.lua
	trace: addons/ws_photon/lua/autorun/photon/library/emv_sirens.lua:674: in function 'IncludeSiren'
	addons/ws_photon/lua/autorun/photon/library/emv_sirens.lua:679: in main chunk
	[C]: in function 'include'
	addons/ws_photon/lua/autorun/photon/sh_emv_init.lua:40: in main chunk
	[C]: in function 'include'
	addons/ws_photon/lua/autorun/emv_init.lua:15: in main chunk
]]

---Made by: anemolis72
if not EMVU then return end

EMVU.AddCustomSiren("chp_bike", {
	Name = "Cal. Highway Patrol Bike Siren",
	Category = "Other",
	Set = {
			{ Name = "WAIL", Sound = "emv/sirens/chp bike/emv_wail.wav", Icon = "wail" },
			{ Name = "YELP", Sound = "emv/sirens/chp bike/emv_yelp.wav", Icon = "yelp" },
	},
	Horn = "emv/sirens/chp bike/emv_horn.wav",
	Volume = 100
})