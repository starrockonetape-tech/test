--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/realistickidnapsystem/lua/tbfy_rkidnap/languages/german.lua
	trace: addons/realistickidnapsystem/lua/tbfy_rkidnap/sh_rkidnap_languages.lua:3: in main chunk
	[C]: in function 'include'
	addons/realistickidnapsystem/lua/autorun/sh_loadrealistickidnapsystem.lua:20: in main chunk
]]

//Translated by oOSpeedyOo (http://steamcommunity.com/id/ggg-speedy/ )
RKidnapConfig.Language = RKidnapConfig.Language or {}
RKidnapConfig.Language["German"] = {
RestrainedBy = "Du wurdest von %s gefesselt",
Restrainer = "Du hast %s gefesselt.",
ReleasedBy = "Du wurdest von %s freigelassen",
Releaser =  "Du hast %s freigelassen.",
 
BlindfoldedBy = "Deine Augen wurden von %s verbunden",
Blindfolder = "Du hast %s die Augen verbunden.",
UnBlindfoldedBy = "Die Augenbinde wurde entfernt von %s",
UnBlindfolder = "Du hast die Augenbinde von %s entfernt.", 
 
GaggedBy = "Du wurdest von %s geknebelt",
Gagger = "Du hast %s geknebelt.",
UnGaggedBy = "Du wurdest von %s entknebelt",
UnGagger = "Du hast %s entknebelt.",
 
RobbCD = "%s kann für weitere %s Sekunden nich beraubt werden.",
CantAfford = "%s hat nicht genügend Geld!",
RobberSuccess = "Du hast erfolgreich $%s von %s gestohlen.",
RobbedSuccess = "%s hat dir $%s gestohlen.",
 
CantEnterVehicle = "Du kannst kein Fahrzeug betreten während du gefesselt bist!",
CantLeaveVehicle = "Du kannst das Fahrzeug nicht verlassen, da du gefesselt bist!",
CantSpawnProps = "Du kannst keine Props spawnen während du gefesselt bist!",
CantChangeTeam = "Du kannst den Job nicht wechseln während du gefesselt bist.",
CantSwitchSeat = "Du kannst den Sitzplatz nicht wechseln während du gefesselt bist.",
 
KnockedOut = "Du bist für weitere %s Sekunden ausgeknockt",
KnockedOutPlayer = "Spieler ausgeknockt",
UnRestrain = "Befreien",
Drag = "Ziehen",
Blindfold = "Augen verbinden",
Inspect = "Inspizieren",
Gag = "Knebeln",
RestrainedText = "Du bist gefesselt!",
SurrenderedText = "Du ergibst dich!",
 
CantRestrainCuffed = "Du kannst keinen Spieler, der in Handschellen ist, fesseln.",
JobCantBeRestrained = "Dieser Job kann nicht gefesselt werden.",
NoSeats = "Keine Sitze verfügbar!",
PlayerPutInDriver = "Spieler wurde in den Fahrersitz gesetzt.",
RestrainingText = "Fessle %s",
DisconnectRestrained = "You disconnected while being restrained, you were returned back to the restrainer.",
}