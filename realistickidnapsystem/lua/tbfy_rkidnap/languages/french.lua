--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/realistickidnapsystem/lua/tbfy_rkidnap/languages/french.lua
	trace: addons/realistickidnapsystem/lua/tbfy_rkidnap/sh_rkidnap_languages.lua:3: in main chunk
	[C]: in function 'include'
	addons/realistickidnapsystem/lua/autorun/sh_loadrealistickidnapsystem.lua:20: in main chunk
]]

﻿//Translated by AL http://steamcommunity.com/id/alshulgin/
RKidnapConfig.Language = RKidnapConfig.Language or {}
RKidnapConfig.Language["French"] = {
RestrainedBy = "Vous avez été attaché par: %s",
Restrainer = "Vous avez attaché %s.",
ReleasedBy = "Vous avez été relaché par: %s",
Releaser =  "Vous avez relaché %s.",

BlindfoldedBy = "Vos yeux ont été bandés par: %s",
Blindfolder = "Vous avez bandé les yeux de %s.",
UnBlindfoldedBy = "Votre bandeau a été enlevé par: %s",
UnBlindfolder = "Vous avez enlevé le bandeau de %s.",	

GaggedBy = "Vous avez été bâilloné par: %s",
Gagger = "Vous avez bâilloné %s.",
UnGaggedBy = "Vous avez été débâilloné par: %s",
UnGagger = "Vous avez débâilloné %s.",

RobbCD = "%s ne peut plus se faire voler d'argent pendant: %s secondes.",
CantAfford = "%s n'a pas assez d'argent!",
RobberSuccess = "Vous avez volé %s€ à %s.",
RobbedSuccess = "%s vous a volé %s€.",

CantEnterVehicle = "Vous ne pouvez pas entrer dans un véhicule en étant ligoté!",
CantLeaveVehicle = "Vous ne pouvez pas quitter le véhicule car vous êtes ligoté!",
CantSpawnProps = "Vous ne pouvez pas faire apparaitre des props en étant ligoté!",
CantChangeTeam = "Vous ne pouvez pas changer de métier en étant ligoté.",
CantSwitchSeat = "Vous ne pouvez pas changer de place en étant ligoté.",

KnockedOut = "Vous avez été assomé pour: %s secondes",
KnockedOutPlayer = "Joueur Assomé",
UnRestrain = "Relacher",
Drag = "Trainer",
Blindfold = "Bandeau",
Inspect = "Inspecter",
Gag = "Bailloner",
RestrainedText = "Vous êtes attaché!",
SurrenderedText = "Vous vous êtes rendu!",

CantRestrainCuffed = "Vous ne pouvez pas attacher un joueur menotté.",
JobCantBeRestrained = "Ce métier ne peut pas être attaché.",
NoSeats = "Pas de place disponible!",
PlayerPutInDriver = "Le joueur a été mis sur le siège conducteur.",
RestrainingText = "Menottage %s",
DisconnectRestrained = "You disconnected while being restrained, you were returned back to the restrainer.",
}