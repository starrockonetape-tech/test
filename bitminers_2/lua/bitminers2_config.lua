--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/bitminers_2/lua/bitminers2_config.lua
	trace: addons/bitminers_2/lua/autorun/client/cl_bitminers2.lua:3: in main chunk
]]

BM2CONFIG = {}

--Setting this to false will disable the generator from making sound.
BM2CONFIG.GeneratorsProduceSound = true

--Dollas a bitcoins sells for. Dont make this too large or it will be too easy to make money
BM2CONFIG.BitcoinValue = 450

--This is a value that when raising or lowering will effect the speed of all bitminers.
--This is a balanced number and you should only change it if you know you need to. Small increments make big differences
BM2CONFIG.BaseSpeed = 0.005

--The higher this number, the faster the generator will loose fuel.
--You can use this to balance out more so they need to buy fuel more frequently
BM2CONFIG.BaseFuelDepletionRate = 0.9 --0.9 default


--This will allow you to change the default generator output level
BM2CONFIG.GeneratorPowerOutput = 10 --This should only be whole numbers, 10 == 1000W

--These should be 1 by default, changing them high will increase the default
--speed for that bitminer. Making it lower than 1 makes it slower. 
--Remember this is a multiplier so 1 = normal, 2 = twice as fast, 3 = three times as fast, 0.5 = half as slow
BM2CONFIG.BitminerSpeedMulipliers = {
	["bitminerS1"] = 1,
	["bitminerS2"] = 1,
	["bitminerRack"] = 1
}

hook.Add("loadCustomDarkRPItems", "BM2.RegisterEntities", function()
	DarkRP.createEntity("Bitminer S1", {
		ent = "bm2_bitminer_1",
		model = "models/bitminers2/bitminer_1.mdl",
		price = 5000,
		max = 4,
		cmd = "buybitminers1",
		allowed = {TEAM_BITMINER}
	})

	DarkRP.createEntity("Bitminer S2", {
		ent = "bm2_bitminer_2",
		model = "models/bitminers2/bitminer_3.mdl",
		price = 25000,
		max = 4,
		cmd = "buybitminers2",
		allowed = {TEAM_BITMINER}
	})

	DarkRP.createEntity("Bitminer Server", {
		ent = "bm2_bitminer_server",
		model = "models/bitminers2/bitminer_2.mdl",
		price = 50000,
		max = 16,
		cmd = "buybitminerserver",
		allowed = {TEAM_BITMINER}
	})

	DarkRP.createEntity("Bitminer Rack", {
		ent = "bm2_bitminer_rack",
		model = "models/bitminers2/bitminer_rack.mdl",
		price = 100000,
		max = 2,
		cmd = "buybitminerrack",
		allowed = {TEAM_BITMINER}
	})

	DarkRP.createEntity("Extension Lead", {
		ent = "bm2_extention_lead",
		model = "models/bitminers2/bitminer_plug_3.mdl",
		price = 500,
		max = 8,
		cmd = "buybitminerextension",
		allowed = {TEAM_BITMINER}
	})

	DarkRP.createEntity("Power Lead", {
		ent = "bm2_power_lead",
		model = "models/bitminers2/bitminer_plug_2.mdl",
		price = 500,
		max = 10,
		cmd = "buybitminerpowerlead",
		allowed = {TEAM_BITMINER}
	})

	DarkRP.createEntity("Generator", {
		ent = "bm2_generator",
		model = "models/bitminers2/generator.mdl",
		price = 6000,
		max = 3,
		cmd = "buybitminergenerator",
		allowed = {TEAM_BITMINER}
	})

	DarkRP.createEntity("Fuel", {
		ent = "bm2_fuel",
		model = "models/props_junk/gascan001a.mdl",
		price = 1000,
		max = 4,
		cmd = "buybitminerfuel",
		allowed = {TEAM_BITMINER}
	})

	hook.Call("BM2_DLC_loadCustomDarkRPItems")
end)
