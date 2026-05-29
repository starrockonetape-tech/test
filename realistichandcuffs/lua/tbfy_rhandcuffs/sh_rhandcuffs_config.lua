--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/realistichandcuffs/lua/tbfy_rhandcuffs/sh_rhandcuffs_config.lua
	trace: addons/realistichandcuffs/lua/autorun/sh_loadrhandcuffs.lua:19: in main chunk
]]

--[[
Fixed being able to surrender while restrained/in vehicle
]]
RHandcuffsConfig = RHandcuffsConfig or {}
--Contact me on SF for help to translate
--Languages available:
--[[
English
French
]]
RHandcuffsConfig.LanguageToUse = "French"

RHandcuffsConfig.NPCData = {
	["npc_bailer"] = {
		Text = "Bailer",
		Model = "models/Barney.mdl",
		TextFont = "rhc_npc_text",
		TextRotationSpeed = 80,
		TextColor = Color(255, 255, 255, 255),
		TextBackgroundColor = Color(0, 0, 0, 255)
	},
	["npc_jailer"] = {
		Text = "Jailer",
		Model = "models/player/Group01/Female_01.mdl",
		TextFont = "rhc_npc_text",
		TextRotationSpeed = 80,
		TextColor = Color(255, 255, 255, 255),
		TextBackgroundColor = Color(0, 0, 0, 255)
	}
}

--Should the cuffs jail a player instead of cuffing?
RHandcuffsConfig.HandCuffsJail = false
--Jailtime for using HandCuffsJail since you can't set it yourself
RHandcuffsConfig.JailTime = 120
RHandcuffsConfig.CuffSound = "weapons/357/357_reload1.wav"
--Should player get unarrested if they die in jail?
RHandcuffsConfig.UnArrestOnDeath = false
--The bail price for each year so -> YEARS*ThisConfig, so 10 years = 5000 in this case
RHandcuffsConfig.BailPricePerYear = 50000
--How many years(minutes) can a player be arrested for?
RHandcuffsConfig.MaxJailYears = 15
--What it displays as, default is years
RHandcuffsConfig.JailAmountType = "Années"
--How long it takes to lockpick the cuffs
RHandcuffsConfig.CuffPickTime = 15
--How long it takes to cuff someone
RHandcuffsConfig.CuffTime = 1
--Displays if player is cuffed overhead while aiming at him
RHandcuffsConfig.DisplayOverheadCuffed = false
--Calculates Movement/Penalty, so 2 would make player move half as fast
--Moving penalty while cuffed
RHandcuffsConfig.RestrainedMovePenalty = 1.5
--Moving penalty while dragging
RHandcuffsConfig.DraggingMovePenalty = 2
--Setting this to true will cause the system to bonemanipulate clientside, might cause sync issues but won't require you to install all playermodels on the server
RHandcuffsConfig.BoneManipulateClientside = false
--Range for cuffing
RHandcuffsConfig.CuffRange = 75
--Range while dragging, if player is too far away the dragging will cancel
RHandcuffsConfig.DragMaxRange = 175
--Maximum of velocity for dragging (raise if dragging is slow)
RHandcuffsConfig.DragMaxForce = 30
--Lower this to raise the velocity of dragging (lower if dragging is slow)
RHandcuffsConfig.DragRangeForce = 100
--Does the player has to be cuffed in order to arrest him?
RHandcuffsConfig.RestrainArrest = true
--Can only arrest players through the jailer NPC
RHandcuffsConfig.NPCArrestOnly = false
--Cuffs must be removed before you can unarrest if this is set to true
RHandcuffsConfig.UnarrestMustRemoveCuffs = true
--Give rewards when successfully arrested someone?
RHandcuffsConfig.ArrestReward = true
--Reward amount
RHandcuffsConfig.ArrestRewardAmount = 2000
--Allow to confiscate weapons given through job?
RHandcuffsConfig.AllowConfiscatingJobWeapons = true
--Reward for each weapon
RHandcuffsConfig.ConfiscateRewardAmount = 250
--Reward for each item
RHandcuffsConfig.ConfiscateItemRewardAmount = 150
--Players can't press E on anything while cuffed
RHandcuffsConfig.DisableUseOnRestrain = true
--[[
1 = Only cuffing player can drag
2 = Only jobs in the Whitelisted jobs can drag
3 = Anyone can drag
]]
RHandcuffsConfig.DraggingPermissions = 2
--Key to drag a player
--https://wiki.garrysmod.com/page/Enums/IN
RHandcuffsConfig.KEY = IN_USE
RHandcuffsConfig.SurrenderEnabled = false
--All keys can be found here -> https://wiki.garrysmod.com/page/Enums/KEY
--Key for surrendering
RHandcuffsConfig.SurrenderKey = KEY_T

--You can't surrender while holding these weapons
RHandcuffsConfig.SurrenderWeaponWhitelist = {
	["weapon_arc_phone"] = true
}

--Set this to true if you wanna restrict the cuffs use to only specific jobs
RHandcuffsConfig.RestrictCuffsToWhitelist = true
--Should it auto grant the whitelisted job the handcuffs?
RHandcuffsConfig.GrantHandCuffsWhitelisted = false
--Set this to true if you wanna restrict the jailing to only specific jobs
RHandcuffsConfig.RestrictJailingToWhitelist = true
--Restrict bailing to specific jobs?
RHandcuffsConfig.RestrictBailing = false

--On arrest configs
RHandcuffsConfig.OnArrest = {
	SetTeam = false, --Set team to config: .ArrestTeam
	SetModel = false, --Set Model to config: .ArrestModel
	Restrain = true, --Should player be cuffed in jail?
	CustomFunction = function(Player) end --Custom lua function, ran upon arrest
	
}

--Model to set upon arrest
RHandcuffsConfig.ArrestModel = {
	Model = "models/player/Group01/Female_01.mdl",
	Skin = 1
}

function RHC_InitJobsConfig()
	timer.Simple(3, function()
		--The team it sets on player during jailtime if enabled
		RHandcuffsConfig.ArrestTeam = TEAM_GANG

		--Jobs that can use the cuffs if the cuffs is restricted
		RHandcuffsConfig.WhitelistedJobs = {
			[TEAM_STAFF] = true,
			[TEAM_GENDARME] = true,
			[TEAM_AGN] = true,
			[TEAM_MGN] = true,
			[TEAM_BRI] = true,
			[TEAM_SDR] = true,
			[TEAM_OFFICIER] = true,
			[TEAM_RECRUEGIGN] = true,
			[TEAM_MEDICGIGN] = true,
			[TEAM_SOLDATGIGN] = true,
			[TEAM_SNIPERGIGN] = true,
			[TEAM_INGEGIGN] = true,
			[TEAM_OSUGIGN] = true,
			[TEAM_MARECHAL] = true,
			[TEAM_GENGEN] = true,
			[TEAM_GIGNGENERAL] = true,
			[TEAM_AGS] = true
		}

		--Jobs that can't be cuffed
		RHandcuffsConfig.ImmuneJobs = RHandcuffsConfig.WhitelistedJobs
		--Jobs that are allowed to jail players
		RHandcuffsConfig.JailingJobs = RHandcuffsConfig.WhitelistedJobs

		--Jobs that are allowed to bail out players from jail
		RHandcuffsConfig.BailJobs = {
			[TEAM_POLICE] = true,
			[TEAM_CHIEF] = true,
			[TEAM_MAYOR] = true
		}
	end)
end

--Disables drawing player shadow
--Only use this if the shadows are causing issues
--This is a temp fix, will be fixed in the future
RHandcuffsConfig.DisablePlayerShadow = false
--Disable confiscation system (both for itemstore and weapons)
RHandcuffsConfig.DisableConfiscations = false
--If itemstore is installed, should confiscating illegal items be enabled?
RHandcuffsConfig.ItemStoreIllegalItemsEnabled = false

--Items that are illegal, defined by the entity class
RHandcuffsConfig.ItemStoreIllegalItems = {
	["money_printer"] = true,
	["weapon_ak472"] = true
}

RHandcuffsConfig.BlackListedWeapons = {
	["gmod_camera"] = true,
	["gmod_tool"] = true,
	["idcard"] = true,
	["itemstore_pickup"] = true,
	["keys"] = true,
	["pickpocket"] = true,
	["tbfy_surrendered"] = true,
	["weapon_checker"] = true,
	["weapon_keypadchecker"] = true,
	["weapon_physcannon"] = true,
	["weapon_physgun"] = true,
	["weapon_r_cuffed"] = true,
	["weapon_r_handcuffs"] = true,
	["weapon_r_restrained"] = true
}

--Add all female models here or the handcuffs positioning will be weird
--It's case sensitive, make sure all letters are lowercase
RHandcuffsConfig.FEMALE_MODELS = {"models/player/group01/female_01.mdl", "models/player/group01/female_02.mdl", "models/player/group01/female_03.mdl", "models/player/group01/female_04.mdl", "models/player/group01/female_05.mdl", "models/player/group01/female_06.mdl", "models/player/group03/female_01.mdl", "models/player/group03/female_02.mdl", "models/player/group03/female_03.mdl", "models/player/group03/female_04.mdl", "models/player/group03/female_05.mdl", "models/player/group03/female_06.mdl"}

hook.Add("DarkRPFinishedLoading", "RHC_InitJobs", function()
	if DCONFIG then
		hook.Add("DConfigDataLoaded", "RHC_InitJobs", RHC_InitJobsConfig)
	elseif ezJobs then
		hook.Add("ezJobsLoaded", "RHC_InitJobs", RHC_InitJobsConfig)
	else
		hook.Add("loadCustomDarkRPItems", "RHC_InitJobs", RHC_InitJobsConfig)
	end
end)