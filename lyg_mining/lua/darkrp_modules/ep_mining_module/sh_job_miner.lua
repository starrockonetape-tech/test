--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_mining/lua/darkrp_modules/ep_mining_module/sh_job_miner.lua
	trace: gamemodes/darkrp/gamemode/libraries/modificationloader.lua:87: in function 'loadModules'
	gamemodes/darkrp/gamemode/libraries/modificationloader.lua:148: in function 'Call'
	gamemodes/darkrp/gamemode/cl_init.lua:57: in main chunk
]]


TEAM_MINER = DarkRP.createJob("Miner", {
	color = Color(0, 128, 0),
	model = {"models/player/Group03/male_02.mdl"},
	description = [[ Vous êtes mineur. ]],
	weapons = {},
	command = "miner",
	max = 4,
	salary = 2000,
	admin = 0,
	vote = false,
	category = "Citizens",
	hasLicense = false
})

DarkRP.createCategory{
	name = "Miner", 
	categorises = "entities",
	startExpanded = true,
	color = Color(158, 38, 228),
	canSee = function(ply) return true end,
	sortOrder = 100,
}

hook.Add("loadCustomDarkRPItems", "EPMining.LoadDarkrp", function()


	DarkRP.createEntity("Petrol Canister", {
		ent = "mining_petrol_canister",
		model = "models/jerrican.mdl",
		price = 200,
		max = 4,
		cmd = "mining_petrol_canister",
		allowed = {TEAM_MINER}
	})

	DarkRP.createEntity("Crusher", {
		ent = "mining_crusher",
		model = "models/jimmytxi/lpdrp/crusher/crusher.mdl",
		price = 500,
		max = 2,
		cmd = "mining_crusher",
	allowed = {TEAM_MINER}
})
end)
