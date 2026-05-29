--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/realistickidnapsystem/lua/tbfy_rkidnap/languages/english.lua
	trace: addons/realistickidnapsystem/lua/tbfy_rkidnap/sh_rkidnap_languages.lua:3: in main chunk
	[C]: in function 'include'
	addons/realistickidnapsystem/lua/autorun/sh_loadrealistickidnapsystem.lua:20: in main chunk
]]

RKidnapConfig.Language = RKidnapConfig.Language or {}
RKidnapConfig.Language["English"] = {
RestrainedBy = "You have been restrained by: %s",
Restrainer = "You successfully restrained %s.",
ReleasedBy = "You have been released by: %s",
Releaser =  "You successfully released %s.",

BlindfoldedBy = "You have been blindfolded by: %s",
Blindfolder = "You successfully blindfolded %s.",
UnBlindfoldedBy = "You have been unblindfolded by: %s",
UnBlindfolder = "You successfully unblindfolded %s.",	

GaggedBy = "You have been gagged by: %s",
Gagger = "You successfully gagged %s.",
UnGaggedBy = "You have been ungagged by: %s",
UnGagger = "You successfully ungagged %s.",

RobbCD = "%s can't be robbed of money for another: %s seconds.",
CantAfford = "%s doesn't have that much money!",
RobberSuccess = "You have successfully stolen $%s from %s.",
RobbedSuccess = "%s successfully stole $%s from you.",

CantEnterVehicle = "You can't enter a vehicle while restrained!",
CantLeaveVehicle = "You can't leave the vehicle because you're restrained!",
CantSpawnProps = "You can't spawn props while restrained!",
CantChangeTeam = "Can't change team while restrained.",
CantSwitchSeat = "You can't change seats while restrained.",

KnockedOut = "You are knocked out for another: %s seconds",
KnockedOutPlayer = "Knocked out Player",
UnRestrain = "Unrestrain",
Drag = "Drag",
Blindfold = "Blindfold",
Inspect = "Inspect",
Gag = "Gag",
RestrainedText = "You are restrained!",
SurrenderedText = "You have surrendered!",

CantRestrainCuffed = "You can't restrain a cuffed player.",
JobCantBeRestrained = "This job can't be restrained.",
NoSeats = "No seats available!",
PlayerPutInDriver = "Player was put in driver seat.",
RestrainingText = "Restraining %s",
DisconnectRestrained = "You disconnected while being restrained, you were returned back to the restrainer.",
}
