--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/tower/lua/ch_tow_truck/shared/tow_config.lua
	trace: addons/tower/lua/autorun/towtruck_driver_initialize.lua:26: in main chunk
]]

CH_TowTruck = {}
CH_TowTruck.Config = {}
-- SET LANGUAGE
-- Available languages: English: en - French: fr - German: de
CH_TowTruck.Config.Language = "fr" -- Set the language of the script.

-- General Config
timer.Simple(10, function()
	-- The DarkRP team name that defines the tow truck driver. Here we use the team we create in tow_darkrpadds.lua
	CH_TowTruck.Config.TowTruckTeams = {
		[TEAM_TOWER] = true
	}
end)

-- The model of the tow truck. Defaults to the tow truck from sickness models.
CH_TowTruck.Config.VehicleModel = "models/sickness/towtruckdr.mdl"
-- Maximum amount of tow trucks allowed at one time. [Default = 2]
CH_TowTruck.Config.MaxTrucks = 2
-- The vehicle script for the tow truck. Defaults to the one from sickness models.
CH_TowTruck.Config.VehicleScript = "scripts/vehicles/tow.txt"
-- The health of the tow truck. This only really matters if you have a vehicle damage script [Default = 100]
CH_TowTruck.Config.Health = 100
-- The model of the npc to retrieve a tow truck.
CH_TowTruck.Config.NPCModel = "models/monk.mdl"

-- Amount of seconds delay using the tow attach weapon (left/right clicking) 
CH_TowTruck.Config.AttachVehicleDelay = 1.5
-- The button you use from inside the truck to hook nearby cars (Default = IN_ATTACK2). Here is a full list: https://wiki.garrysmod.com/page/Enums/IN 
CH_TowTruck.Config.InTruckAttachButton = IN_ATTACK2
-- The maximum fine a tower can put on a vehicle. [Default = 500]
CH_TowTruck.Config.MaxFine = 5000
-- This is a list of door knocks that will be chosen at random when knocking a door.
CH_TowTruck.Config.HookAttachmentSound = {
	"physics/metal/metal_canister_impact_hard1.wav",
	"physics/metal/metal_canister_impact_hard2.wav",
	"physics/metal/metal_canister_impact_hard3.wav"
}
-- List of blacklisted vehicle models that you don't want to be tow-able.
CH_TowTruck.Config.UseBlacklist = true
CH_TowTruck.Config.BlacklistedVehicles = {
	"models/sickness/evocitybus.mdl",
	"models/sickness/gtabus.mdl",
	"models/sickness/international_2674.mdl",
	"models/sickness/phantomdr.mdl"
}