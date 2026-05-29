--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_drugs/lua/drugs/config.lua
	trace: addons/lyg_drugs/lua/autorun/client/cl_drugs_load.lua:16: in main chunk
]]

LYGDrugs = LYGDrugs or {}

LYGDrugs.drugs = {
	{
		name = "Cocaïne",
		consonant = true,
		model = "models/props/de_inferno/largebush02.mdl",
		pos = Vector(9459, -6516, 503),
		ang = Angle(0, 90, 0),
		max = 50,
		price = 1000
	},
	{
		name = "Héroïne",
		consonant = false,
		model = "models/props/de_inferno/largebush05.mdl",
		pos = Vector(14806, -1242, 1433),
		ang = Angle(0, 0, 0),
		max = 40,
		price = 1050
	},
	{
		name = "Opium",
		consonant = false,
		model = "models/props/de_inferno/largebush03.mdl",
		pos = Vector(-11724, 10137, 282),
		ang = Angle(0, 90, 0),
		max = 25,
		price = 1250
	}
}
 

-- if LYGInfra and LYGInfra.server and LYGInfra.server == 4 then
-- 	LYGDrugs.drugs[4] = {
-- 		name = "Marijuana",
-- 		consonant = true,
-- 		model = "models/props/de_inferno/largebush06.mdl",
-- 		pos = Vector(13485.641602, -13539.606445, 315.199463),
-- 		ang = Angle(0, 90, 0),
-- 		max = 50,
-- 		price = 1500
-- 	}
-- end
