--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_growop2/lua/sh_zgo2_config_pot.lua
	trace: addons/zeros_growop2/lua/autorun/zgo2_load.lua:19: in function 'PreLoadFile'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:74: in function 'Initialize'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:191: in function <addons/zeros_growop2/lua/autorun/zgo2_load.lua:160>
]]

/*
    Addon id: 64edeaec-8955-454a-aac4-1d19d72ee4af
    Version: v1.6.4 (stable)
*/

zgo2 = zgo2 or {}
zgo2.config = zgo2.config or {}
zgo2.config.Pots = {}
zgo2.config.Pots_ListID = zgo2.config.Pots_ListID or {}

local function AddPot(data)

	// Convert the Job commands to job ids
	data = zgo2.util.ConvertJobCommandToJobID(data)

	local PlantID = table.insert(zgo2.config.Pots,data)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 74dacb1b98ef4a36266b885f1ebfdca9e9b35fb1a6f3c10013ca65c4e495c0bc

	zgo2.config.Pots_ListID[data.uniqueid] = PlantID
	return PlantID
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 559dd47062391625cd768f1400c65fc8acd7fb726ae373ad1e57d3270400b5e7

/*

	This pot config can be edited using the ingame editor

*/
AddPot({
	scale = 0.8,
	jobs = {},
	uniqueid = "fsk48ffsf588",
	style = {
		blendmode = 0,
		scale = 1,
		phongtint = Color(255, 255, 255, 255),
		color = Color(200, 158, 124, 255),
		phongexponent = 15,
		pos_y = 0,
		fresnel = 1,
		url = "",
		img_color = Color(255, 255, 255, 255),
		pos_x = 0,
		phongboost = 0.5,
	},
	ranks = {},
	boost_time = 1,
	boost_amount = 1,
	water_capacity = 500,
	type = 4,
	class = "zgo2_pot",
	name = "Basic Pot",
	price = 500,
})

AddPot({
	boost_amount = 1,
	boost_time = 1,
	[ "hose" ] = true,
	uniqueid = "7697hvhvbvhg",
	style = {
		blendmode = 0,
		scale = 1.16,
		phongtint = Color(89, 89, 89, 255),
		color = Color(103, 103, 103, 255),
		phongexponent = 2,
		pos_y = 0,
		fresnel = 0.01,
		url = "",
		img_color = Color(255, 255, 255, 255),
		pos_x = 0,
		phongboost = 5,
	},
	ranks = {},
	jobs = {
		[ "zgo2_pro" ] = true,
		[ "zgo2_basic" ] = true,
	},
	class = "zgo2_pot",
	scale = 1,
	type = 1,
	water_capacity = 200,
	name = "Auto Pot",
	price = 1500,
})

AddPot({
	scale = 1.25,
	water_capacity = 1000,
	uniqueid = "fd9e90ba2a",
	style = {
		blendmode = 0,
		scale = 1,
		phongtint = Color(255, 255, 255, 255),
		color = Color(110, 159, 200, 255),
		phongexponent = 15,
		pos_y = 0,
		fresnel = 1,
		url = "",
		img_color = Color(255, 255, 255, 255),
		pos_x = 0,
		phongboost = 0.5,
	},
	ranks = {},
	boost_time = 1,
	jobs = {},
	price = 2000,
	type = 2,
	class = "zgo2_pot",
	name = "Jumbo Pot",
	boost_amount = 2,
})

AddPot({
	price = 300,
	boost_time = 1,
	uniqueid = "dbab8a6f17",
	style = {
		blendmode = 0,
		scale = 1,
		phongtint = Color(255, 255, 255, 255),
		color = Color(172, 206, 176, 255),
		phongexponent = 15,
		pos_y = 0,
		fresnel = 1,
		url = "",
		img_color = Color(255, 255, 255, 255),
		pos_x = 0,
		phongboost = 0.5,
	},
	ranks = {},
	water_capacity = 300,
	jobs = {},
	scale = 0.5,
	type = 1,
	class = "zgo2_pot",
	name = "Macro Pot",
	boost_amount = 1,
})

AddPot({
	scale = 1.25,
	water_capacity = 500,
	class = "zgo2_pot",
	style = {
		blendmode = 0,
		scale = 1,
		phongtint = Color(245, 194, 65, 255),
		color = Color(203, 167, 75, 255),
		phongexponent = 5,
		pos_y = 0,
		fresnel = 3,
		url = "",
		img_color = Color(255, 255, 255, 255),
		pos_x = 0,
		phongboost = 15,
	},
	ranks = {},
	jobs = {},
	boost_amount = 3,
	uniqueid = "108f9d76a9",
	type = 3,
	price = 1000,
	name = "Valhalla",
	boost_time = 1,
})
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 4ad90722fb4e69a385911ef52bdc190897cfd7da1dc360107bcfed72f39429cf

AddPot({
	price = 1000,
	water_capacity = 500,
	uniqueid = "e522a6e88d",
	style = {
		blendmode = 0,
		scale = 1,
		phongtint = Color(255, 255, 255, 255),
		color = Color(155, 155, 155, 255),
		phongexponent = 5,
		pos_y = 0,
		fresnel = 3,
		url = "",
		img_color = Color(255, 255, 255, 255),
		pos_x = 0,
		phongboost = 15,
	},
	ranks = {},
	boost_amount = 1,
	jobs = {},
	class = "zgo2_pot",
	type = 5,
	boost_time = 2,
	name = "Steel",
	scale = 1,
})

AddPot({
	scale = 1,
	boost_time = 1,
	class = "zgo2_pot",
	style = {
		blendmode = "Multiply",
		scale = 1.93,
		phongtint = Color(255, 255, 255, 255),
		color = Color(203, 190, 181, 255),
		phongexponent = 1,
		pos_y = 0.12,
		fresnel = 0.1,
		url = "Voh7Apg",
		img_color = Color(255, 255, 255, 255),
		pos_x = 0,
		phongboost = 1,
	},
	ranks = {},
	price = 500,
	boost_amount = 1,
	water_capacity = 500,
	type = 6,
	uniqueid = "18bd29f248",
	name = "Jute Bag",
	jobs = {},
})
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
