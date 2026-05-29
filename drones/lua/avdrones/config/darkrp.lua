--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/drones/lua/avdrones/config/darkrp.lua
	trace: addons/drones/lua/avdrones/loader.lua:65: in function 'LoadConfig'
	addons/drones/lua/avdrones/loader.lua:74: in function 'LoadModules'
	addons/drones/lua/avdrones/loader.lua:92: in main chunk
	[C]: in function 'include'
	addons/drones/lua/autorun/avdrones_startload.lua:8: in main chunk
]]

hook.Add("OnGamemodeLoaded", "AVDrones.DARKRP_OnGamemodeLoaded", function(ply)
	AVDrones.Config.DarkRP = {}

	-- The following array defines the drones that your players can buy
	-- /!\ EACH "name" VARIABLE NEEDS TO BE UNIQUE /!\
	AVDrones.Config.DarkRP.Drones = {
		{
			name = "DroneGendarmerie",
			price = 1000,
			max = 1, -- Sets the maximum of amount of these entities a player can buy. Set this to 0 if you want no limit.
			allowed = {TEAM_SDR, TEAM_OFFICIER, TEAM_GENGEN, TEAM_MARECHAL, TEAM_INGEGIGN, TEAM_OSUGIGN, TEAM_GIGNGENERAL},

			type = "spy", -- The type of the drone, it defines their abilities. Available values are "base", "medic", "police", "transporter", "spy", "gun", "bomb" and "gold"
			health = 25,
			acceleration = 120, -- The acceleration of the drone
			maxHeight = 100000, -- The max height after going up stop working
			maxRange = 1000000000 -- The range after you lost control of your drone

		},
		{
			name = "DroneSDR",
			price = 1000,
			max = 1,
			allowed = {TEAM_SDR},

			type = "base",
			health = 25,
			acceleration = 120,
			maxHeight = 100000,
			maxRange = 1000000000

		}
	}

	AVDrones.Config.DarkRP.Pad = {}

	local teamStaff = {TEAM_STAFF}
	AVDrones.Config.DarkRP.Jammer = {
		{
			name = "Basic Jammer",
			price = 5000,
			max = 1,
			allowed = teamStaff,

			power = 0.25,
			volume = 0.10
		},
		{
			name = "Medium Jammer",
			price = 10000,
			max = 1,
			allowed = teamStaff,

			power = 0.50,
			volume = 0.20
		},
		{
			name = "Powerful Jammer",
			price = 20000,
			max = 1,
			allowed = teamStaff,

			power = 0.75,
			volume = 0.30
		}
	}
end)

-- If you turn it off you have to add the 'swep_drone_controller' weapon into the jobs that need it
AVDrones.Config.SpawnWithDroneController = false