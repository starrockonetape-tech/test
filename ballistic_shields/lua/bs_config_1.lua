--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ballistic_shields/lua/bs_config.lua
	trace: addons/ballistic_shields/lua/ballistic_shields/cl_bs_util.lua:2: in main chunk
	[C]: in function 'include'
	addons/ballistic_shields/lua/autorun/ballistic_shields_loader.lua:11: in main chunk
]]

include( "ballistic_shields/sh_bs_util.lua" )

--------------------- BALLISTIC SHIELDS V1.1.22 -------------------------
-- BEFORE SENDING A SUPPORT TICKET PLEASE MAKE SURE YOU'VE INSTALLED WORKSHOP
-- CONTENT ON YOUR SERVER! LINK: https://steamcommunity.com/sharedfiles/filedetails/?id=1819166858
-- IF YOU'RE HAVING ANY ISSUES READ THE HOW-TOS SECTION OF THE SCRIPT FOR ANY POSSIBLE SOLUTIONS

---- CONFIG ----
-- AVALAIBLE LANGUAGES - English, French
bshields.config.language = "French"
-- DISABLE HUD
bshields.config.disablehud = false
-- MINIMUM RIOT SHIELD DAMAGE
bshields.config.rshielddmgmin = 2
-- MAXIMUM RIOT SHIELD DAMAGE
bshields.config.rshielddmgmax = 2
-- HEAVY SHIELD EXPLOSION DAMAGE REDUCITON (IN %)
bshields.config.hshieldexpl = 50
-- HEAVY SHIELD MELEE DAMAGE REDUCTION (IN %)
bshields.config.hshieldmelee = 20
-- RIOT SHIELD MELEE DAMAGE REDUCTION (IN %)
bshields.config.rshieldmelee = 60
-- HEAVY SHIELD BREACH COOLDOWN (IN SECONDS)
bshields.config.hshieldcd = 20
-- DOOR RESPAWN TIMER (IN SECONDS)
bshields.config.doorrespawn = 60
-- MAXIMUM AMOUNT OF DEPLOYED SHIELDS
bshields.config.maxshields = 3
-- SHOULD FADING DOORS BE BREACHABLE?
bshields.config.breachfdoors = false
-- ALLOW BREACHING UNOWNED DOORS
bshields.config.breachudoors = true
-- REMOVE DEPLOYED SHIELDS ON JOB CHANGE
bshields.config.removeonjobchange = true
-- REMOVE DEPLOYED SHIELDS ON DEATH
bshields.config.removeondeath = true


-------- CUSTOM TEXTURES, LEAVE "" FOR DEFAULT "POLICE" TEXT. ----------
--- FOR EDITING USE THE 256x256 TEMPLATE INCLUDED IN THE MAIN FOLDER ---

-- HEAVY SHIELD
bshields.config.hShieldTexture = "https://static.lyg.fr/materials/shield.png"
-- RIOT SHIELD
bshields.config.rShieldTexture = "https://static.lyg.fr/materials/shield.png"
-- DEPLOYABLE SHIELD
bshields.config.dShieldTexture = "https://static.lyg.fr/materials/shield.png"
---------- YOU NEED TO RECONNECT IN ORDER TO SEE ANY CHANGES! ----------

-- [CW2 ONLY] YOU NEED THIS ADDON: https://steamcommunity.com/sharedfiles/filedetails/?id=1771994451
-- SHOULD RIOT SHIELD BE BULLETPROOF? --
bshields.config.rshieldbp = true


-- PREVENT THESE MODELS FROM USING RIGHT HAND BONE ATTACHMENT
bshields.config.pmodels = {
	["models/player/ven/tk_501_01/tk_501.mdl"] = true,
	["models/player/ven/tk_501_02/tk_501.mdl"] = true,
	["models/player/ven/tk_incinerator_01/tk_incinerator.mdl"] = true,
	["models/player/ven/tk_incinerator_02/tk_incinerator.mdl"] = true
}
