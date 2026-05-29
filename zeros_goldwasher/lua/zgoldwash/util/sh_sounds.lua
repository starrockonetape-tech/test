--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_goldwasher/lua/zgoldwash/util/sh_sounds.lua
	trace: addons/zeros_goldwasher/lua/autorun/zgw_load.lua:34: in function 'LoadFiles'
	addons/zeros_goldwasher/lua/autorun/zgw_load.lua:70: in function 'Initialize'
	addons/zeros_goldwasher/lua/autorun/zgw_load.lua:125: in function <addons/zeros_goldwasher/lua/autorun/zgw_load.lua:95>
]]

/*
    Addon id: fc93877c-2829-457a-90c5-e9b83cb3a3e8
    Version: v1.1.5 (stable)
*/

sound.Add({
	name = "zgw_water_looped",
	channel = CHAN_STATIC,
	volume = 0.1,
	level = 65,
	pitch = {100, 100},
	sound = {"ambient/water/water_flow_loop1.wav"}
})

sound.Add({
	name = "zgw_sieve_looped",
	channel = CHAN_STATIC,
	volume = 0.2,
	level = 65,
	pitch = {100, 100},
	sound = {"zgw/zgw_sieve_looped.wav"}
})

sound.Add({
	name = "zgw_water_splash",
	channel = CHAN_STATIC,
	volume = 0.1,
	level = 65,
	pitch = {100, 100},
	sound = {"ambient/water/water_splash1.wav", "ambient/water/water_splash2.wav", "ambient/water/water_splash3.wav"}
})

sound.Add({
	name = "zgw_pump_looped",
	channel = CHAN_STATIC,
	volume = 0.1,
	level = 65,
	pitch = {100, 100},
	sound = {"ambient/machines/city_ventpump_loop1.wav"}
})
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

sound.Add({
	name = "zgw_change_water",
	channel = CHAN_STATIC,
	volume = 1,
	level = 65,
	pitch = {90, 105},
	sound = {"buttons/lever7.wav"}
})

sound.Add({
	name = "zgw_dirt_loosen",
	channel = CHAN_STATIC,
	volume = 1,
	level = 65,
	pitch = {100, 100},
	sound = {"ambient/materials/rock4.wav"}
})

sound.Add({
	name = "zgw_hit",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 65,
	pitch = {100, 100},
	sound = {"physics/concrete/concrete_impact_hard1.wav", "physics/concrete/concrete_impact_hard2.wav", "physics/concrete/concrete_impact_hard3.wav"}
})

sound.Add({
	name = "zgw_unfold",
	channel = CHAN_STATIC,
	volume = 1,
	level = 75,
	pitch = {100, 100},
	sound = {"zgw/zgw_lantern_unfold.wav"}
})
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- b7ef7eb9f43b248071d1526b297611893613fab832ee148f25ac2c954adb953a

sound.Add({
	name = "zgw_cash",
	channel = CHAN_STATIC,
	volume = 1,
	level = 75,
	pitch = {100, 100},
	sound = {"zgw/zgw_cash01.wav"}
})
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

sound.Add({
	name = "zgw_burn",
	channel = CHAN_STATIC,
	volume = 0.2,
	level = 65,
	pitch = {100, 100},
	sound = {"ambient/fire/fire_small1.wav"}
})

sound.Add({
	name = "zgw_armor_break",
	channel = CHAN_STATIC,
	volume = 1,
	level = 65,
	pitch = {100, 100},
	sound = {"physics/metal/metal_box_break1.wav", "physics/metal/metal_box_break2.wav"}
})

sound.Add({
	name = "zgw_add_mat",
	channel = CHAN_STATIC,
	volume = 1,
	level = 65,
	pitch = {100, 100},
	sound = {"physics/metal/paintcan_impact_soft1.wav"}
})

sound.Add({
	name = "zgw_remove_mat",
	channel = CHAN_STATIC,
	volume = 1,
	level = 65,
	pitch = {100, 100},
	sound = {"physics/cardboard/cardboard_box_impact_soft1.wav", "physics/cardboard/cardboard_box_impact_soft2.wav", "physics/cardboard/cardboard_box_impact_soft3.wav", "physics/cardboard/cardboard_box_impact_soft4.wav"}
})
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 39350e8cd2ff69783bd74a83de8053cb76fb3be04aefe386381d80776547757a
