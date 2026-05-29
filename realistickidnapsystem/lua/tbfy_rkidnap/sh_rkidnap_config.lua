--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/realistickidnapsystem/lua/tbfy_rkidnap/sh_rkidnap_config.lua
	trace: addons/realistickidnapsystem/lua/autorun/sh_loadrealistickidnapsystem.lua:19: in main chunk
]]

RKidnapConfig = RKidnapConfig or {}
--Languages available:
RKidnapConfig.LanguageToUse = "French"
-- How much can you maximum steal from a player?
RKidnapConfig.MaxMoneySteal = 5000
-- Should it steal a random amount?
RKidnapConfig.MoneyStealRandomAmount = true
-- How long before players can be robbed of money again
RKidnapConfig.MoneyStealCD = 500
-- Range for restraining
RKidnapConfig.RestrainRange = 75
-- Max drag range
RKidnapConfig.DragMaxRange = 175
-- Maximum of velocity for dragging (raise if dragging is slow)
RKidnapConfig.DragMaxForce = 30
-- Lower this to raise the velocity of dragging (lower if dragging is slow)
RKidnapConfig.DragRangeForce = 100
-- How long it takes to restrain someone
RKidnapConfig.RestrainTime = 3
-- Calculates Movement/Penalty, so 2 would make player move half as fast
-- Moving penalty while restrained
RKidnapConfig.RestrainedMovePenalty = 3
-- Moving penalty while dragging
RKidnapConfig.DraggingMovePenalty = 3
-- Displays if player is restrained overhead while aiming at him
RKidnapConfig.DisplayOverheadRestrained = false
-- Setting this to true will cause the system to bonemanipulate clientside, might cause sync issues but won't require you to install all playermodels on the server
RKidnapConfig.BoneManipulateClientside = false
-- How long should a player be knocked out?
RKidnapConfig.KnockoutTime = 20
-- Allows to gravgun knocked out players ragdolls
RKidnapConfig.AllowGravGunRagdolls = true
-- Key to press on a player to open up option menu
-- https:-- wiki.garrysmod.com/page/Enums/IN
RKidnapConfig.KEY = IN_USE
-- Should players who disconnect while being restrained be returned to the restrainer upon reconnecting?
RKidnapConfig.TeleportBackDisconnectedPlayers = false
-- Should players be able to escape their restraints?
RKidnapConfig.AllowRestrainEscape = true
RKidnapConfig.SurrenderEnabled = false
-- Key for surrendering
RKidnapConfig.SurrenderKey = KEY_T
-- You can't surrender while holding these weapons 
RKidnapConfig.SurrenderWeaponWhitelist = {}
-- Restrict to whitelisted jobs
RKidnapConfig.RestrictToJobs = false

local function RKidnap_init()
	timer.Simple(3, function()
		-- These jobs are allowed if .RestrictToJobs = true
		-- It will still check the data for these jobs even if .RestrictToJobs = false
		-- So you can setup specific permissions for teams here
		local defaultcfg = {
			RestrainTime = 3,
			CanGag = true,
			CanBlind = true,
			CanSteal = true,
			CanKnockout = false
		}

		RKidnapConfig.Jobs = {
			[TEAM_GANG] = defaultcfg,
			[TEAM_MOB] = {
				RestrainTime = 3,
				CanGag = true,
				CanBlind = true,
				CanSteal = true,
				CanKnockout = true
			}
		}

		-- Jobs that can't be restrained
		RKidnapConfig.ImmuneJobs = {
			[TEAM_STAFF] = true		}
	end)
end

hook.Add("DarkRPFinishedLoading", "RKidnap_init", function()
	hook.Add("loadCustomDarkRPItems", "RKidnap_init", RKidnap_init)
end)

-- Disables drawing player shadow
-- Only use this if the shadows are causing issues
-- This is a temp fix, will be fixed in the future
RKidnapConfig.DisablePlayerShadow = false
-- Should players be allowed to steal weapons from restrained players?
RKidnapConfig.AllowStealingWeapons = false
-- Should it be possible to steal weapons given through job?
RKidnapConfig.AllowStealingJobWeapons = false

RKidnapConfig.BlackListedWeapons = {
	["gmod_camera"] = true,
	["gmod_tool"] = true,
	["idcard"] = true,
	["itemstore_pickup"] = true,
	["keys"] = true,
	["pickpocket"] = true,
	["surrender"] = true,
	["weapon_checker"] = true,
	["weapon_fists"] = true,
	["weapon_keypadchecker"] = true,
	["weapon_physcannon"] = true,
	["weapon_physgun"] = true,
	["weapon_r_cuffed"] = true,
	["weapon_r_handcuffs"] = true,
	["weapon_r_restrained"] = true,
}

-- Add all female models here or the restrain positioning will be weird
-- It's case sensitive, make sure all letters are lowercase
RKidnapConfig.FEMALE_MODELS = {
	"models/player/group01/female_01.mdl",
	"models/player/group01/female_02.mdl",
	"models/player/group01/female_03.mdl",
	"models/player/group01/female_04.mdl",
	"models/player/group01/female_05.mdl",
	"models/player/group01/female_06.mdl",
	"models/player/group03/female_01.mdl",
	"models/player/group03/female_02.mdl",
	"models/player/group03/female_03.mdl",
	"models/player/group03/female_04.mdl",
	"models/player/group03/female_05.mdl",
	"models/player/group03/female_06.mdl"
}

-- Allows adjustment of models that the default blindfold doesn't fit on
-- RKS_AdjustBlindfold[MODELPATH] = {SIZE, LEFT/RIGHT, UP/DOWN, FORWARD/BACKWARD}
RKidnapConfig.AdjustBlindfold = {
	["models/player/group01/male_03.mdl"] = {1, 0, 4, 1},
	["models/player/group01/male_06.mdl"] = {1.07, 0.05, 4.3, 1},
	["models/player/group01/male_09.mdl"] = {1.04, 0.05, 4.3, 0.5}
}

-- Allows adjustment of models that the default gag doesn't fit on
RKidnapConfig.AdjustGag = {
	["models/player/group01/male_03.mdl"] = {1, 0, 0.7, 1.3},
	["models/player/group01/male_06.mdl"] = {1.07, 0, 0.7, 1.6}
}