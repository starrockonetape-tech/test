--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_businessman/lua/darkrp_modules/ep_businessman_module/sh_job_businessman.lua
	trace: gamemodes/darkrp/gamemode/libraries/modificationloader.lua:87: in function 'loadModules'
	gamemodes/darkrp/gamemode/libraries/modificationloader.lua:148: in function 'Call'
	gamemodes/darkrp/gamemode/cl_init.lua:57: in main chunk
]]




DarkRP.createCategory{
	name = "Businessman", 
	categorises = "entities",
	startExpanded = true,
	color = Color(158, 38, 228),
	canSee = function(ply) return true end,
	sortOrder = 100,
}

hook.Add("loadCustomDarkRPItems", "EPMining.LoadDarkrp", function()
	DarkRP.createEntity("Bad Box", {
		ent = "ep_bsm_bad_box",
		model = "models/props_junk/cardboard_box003a.mdl",
		price = 1000,
		max = 2,
		cmd = "ep_bsm_bad_box",
		allowed = {TEAM_BUSINESS},
		category = "Businessman",
	})

	DarkRP.createEntity("Good Box", {
		ent = "ep_bsm_good_box",
		model = "models/props_junk/cardboard_box003a.mdl",
		price = 1000,
		max = 2,
		cmd = "ep_bsm_good_box",
		allowed = {TEAM_BUSINESS},
		category = "Businessman",
	})

	DarkRP.createEntity("Good Book", {
		ent = "ep_bsm_good_book",
		model = "models/props_lab/binderblue.mdl",
		price = 500,
		max = 2,
		cmd = "ep_bsm_good_book",
		allowed = {TEAM_BUSINESS},
		category = "Businessman",
	})

	DarkRP.createEntity("Bad Book", {
		ent = "ep_bsm_bad_book",
		model = "models/props_lab/binderblue.mdl",
		price = 500,
		max = 2,
		cmd = "ep_bsm_bad_book",
		allowed = {TEAM_BUSINESS},
		category = "Businessman",
	})

	DarkRP.createEntity("Workstation", {
		ent = "ep_bsm_workstation",
		model = "models/jimmytxi/lyg/office/desk.mdl",
		price = 5000,
		max = 2,
		cmd = "ep_bsm_workstation",
		allowed = {TEAM_BUSINESS},
		category = "Businessman",
	})

	DarkRP.createEntity("Worker", {
		ent = "ep_bsm_worker",
		model = "models/jimmytxi/lyg/office/chair.mdl",
		price = 2500,
		max = 2,
		cmd = "ep_bsm_worker",
		allowed = {TEAM_BUSINESS},
		category = "Businessman",
	})

end)
