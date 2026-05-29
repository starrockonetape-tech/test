--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/darkrpmodification/lua/darkrp_customthings/families.lua
	trace: addons/darkrpmodification/lua/darkrp_customthings/jobs.lua:1442: in main chunk
	[C]: in function 'doInclude'
	gamemodes/darkrp/gamemode/libraries/modificationloader.lua:138: in function 'loadCustomDarkRPItems'
	gamemodes/darkrp/gamemode/libraries/modificationloader.lua:149: in function 'Call'
	gamemodes/darkrp/gamemode/cl_init.lua:57: in main chunk
]]

AddCSLuaFile()

local black = Color(0, 0, 0)
local function familyKevlar(ply)
	ply:SetHealth(100)
	ply:SetArmor(150)
end

local lockpickKeypad = {
	"keypad_cracker",
	"lockpick"
}

TEAM_BAKO = DarkRP.createJob("Bako", {
	color = black,
	model = "models/player/Suits/male_07_closed_coat_tie.mdl",
	description = [[Vous agissez illégalement.]],
	weapons = {},
	command = "bako",
	max = 16,
	salary = 150,
	admin = 0,
	hasLicense = false,
	candemote = false,
	PlayerLoadout = familyKevlar
})

TEAM_BLIYATZZ = DarkRP.createJob("Bliyatzz", {
	color = black,
	model = "models/player/Suits/male_07_closed_tie.mdl",
	description = [[Vous agissez illégalement.]],
	weapons = {},
	command = "bliyatzz",
	max = 16,
	salary = 150,
	admin = 0,
	hasLicense = false,
	candemote = false,
	PlayerLoadout = familyKevlar
})

TEAM_BRATVA = DarkRP.createJob("La Bratva", {
	color = black,
	model = "models/sentry/sentryeightmob/mafia/sentrychibossmale6pm.mdl",
	description = [[Vous agissez illégalement.]],
	weapons = lockpickKeypad,
	command = "bratva",
	max = 8,
	salary = 150,
	admin = 0,
	hasLicense = false,
	candemote = false,
	PlayerLoadout = familyKevlar
})

TEAM_COLMAN = DarkRP.createJob("Colman", {
	color = black,
	model = "models/drem/cch/male_09.mdl",
	description = [[Vous agissez illégalement.]],
	weapons = {},
	command = "colman",
	max = 16,
	salary = 150,
	admin = 0,
	hasLicense = false,
	candemote = false,
	PlayerLoadout = familyKevlar
})

TEAM_COSANOSTRA = DarkRP.createJob("Cosa Nostra", {
	color = black,
	model = "models/sentry/sentryeightmob/mafia/sentrybusi3male9pm.mdl",
	description = [[Vous agissez illégalement.]],
	weapons = {},
	command = "cosanostra",
	max = 16,
	salary = 150,
	admin = 0,
	hasLicense = false,
	candemote = false,
	PlayerLoadout = familyKevlar
})

TEAM_ESPERADOS = DarkRP.createJob("Los Esperados", {
	color = black,
	model = "models/sentry/sentryeightmob/misc/sentryhighsecmale6pm.mdl",
	description = [[Vous agissez illégalement.]],
	weapons = {},
	command = "esperados",
	max = 16,
	salary = 150,
	admin = 0,
	hasLicense = false,
	candemote = false,
	PlayerLoadout = familyKevlar
})

TEAM_GUAPO = DarkRP.createJob("Guapo", {
	color = black,
	model = "models/sentry/sentryeightmob/misc/sentrysoucent2male1pm.mdl",
	description = [[Vous agissez illégalement.]],
	weapons = {},
	command = "guapo",
	max = 16,
	salary = 150,
	admin = 0,
	hasLicense = false,
	candemote = false,
	PlayerLoadout = familyKevlar
})

TEAM_HELLSANGELS = DarkRP.createJob("Hells Angels", {
	color = black,
	model = "models/sentry/gtav/mexican/pologoon1pm.mdl",
	description = [[Vous agissez illégalement.]],
	weapons = {},
	command = "hellsangels",
	max = 16,
	salary = 150,
	admin = 0,
	hasLicense = false,
	candemote = false,
	PlayerLoadout = familyKevlar
})

TEAM_KITTYGANG = DarkRP.createJob("Kitty Gang", {
	color = black,
	model = "models/sentry/sentryeightmob/mafia/senyakuzamale4pm.mdl",
	description = [[Vous agissez illégalement.]],
	weapons = {},
	command = "kittygang",
	max = 12,
	salary = 150,
	admin = 0,
	hasLicense = false,
	candemote = false,
	PlayerLoadout = familyKevlar
})

TEAM_MANESS = DarkRP.createJob("Maness", {
	color = black,
	model = "models/sentry/sentryeightmob/misc/sentrybusi2male5pm.mdl",
	description = [[Vous agissez illégalement.]],
	weapons = {},
	command = "maness",
	max = 16,
	salary = 150,
	admin = 0,
	hasLicense = false,
	candemote = false,
	PlayerLoadout = familyKevlar
})

TEAM_MS13 = DarkRP.createJob("MS-13", {
	color = black,
	model = "models/sentry/gtav/mexican/vagfunpm.mdl",
	description = [[Vous agissez illégalement.]],
	weapons = {},
	command = "ms13",
	max = 12,
	salary = 150,
	admin = 0,
	hasLicense = false,
	candemote = false,
	PlayerLoadout = familyKevlar
})

TEAM_PEAKYBLINDERS = DarkRP.createJob("Peaky Blinders", {
	color = black,
	model = "models/sentry/sentryeightmob/mafia/sentrykorlitmale1pm.mdl",
	description = [[Vous agissez illégalement.]],
	weapons = {},
	command = "peakyblinders",
	max = 12,
	salary = 150,
	admin = 0,
	hasLicense = false,
	candemote = false,
	PlayerLoadout = familyKevlar
})

TEAM_PINKPANTHER = DarkRP.createJob("Pink Panther", {
	color = black,
	model = "models/fearless/wsuit09.mdl",
	description = [[Vous agissez illégalement.]],
	weapons = lockpickKeypad,
	command = "pinkpanther",
	max = 16,
	salary = 150,
	admin = 0,
	hasLicense = false,
	candemote = false,
	PlayerLoadout = familyKevlar
})

TEAM_REIJIN = DarkRP.createJob("Reijin", {
	color = black,
	model = "models/sentry/gtav/mexican/aztecapm.mdl",
	description = [[Vous agissez illégalement.]],
	weapons = {},
	command = "reijin",
	max = 12,
	salary = 150,
	admin = 0,
	hasLicense = false,
	candemote = false,
	PlayerLoadout = familyKevlar
})

TEAM_TURKISHMAFIA = DarkRP.createJob("Turkish Mafia", {
	color = black,
	model = "models/sentry/gtav/mexican/mexboss1pm.mdl",
	description = [[Vous agissez illégalement.]],
	weapons = {},
	command = "turkishmafia",
	max = 8,
	salary = 150,
	admin = 0,
	hasLicense = false,
	candemote = false,
	PlayerLoadout = familyKevlar
})

TEAM_VARZAK = DarkRP.createJob("Varzak", {
	color = black,
	model = "models/fearless/cr.mdl",
	description = [[Vous agissez illégalement.]],
	weapons = {},
	command = "varzak",
	max = 16,
	salary = 150,
	admin = 0,
	hasLicense = false,
	candemote = false,
	PlayerLoadout = familyKevlar
})

TEAM_WOLF = DarkRP.createJob("The Wolf", {
	color = black,
	model = "models/sentry/sentryeightmob/mafia/sentryprosmale6pm.mdl",
	description = [[Vous agissez illégalement.]],
	weapons = {},
	command = "wolf",
	max = 16,
	salary = 150,
	admin = 0,
	hasLicense = false,
	candemote = false,
	PlayerLoadout = familyKevlar
})

TEAM_XADV = DarkRP.createJob("Xadv", {
	color = black,
	model = "models/sentry/sentryeightmob/mafia/sentrykorbossmale9pm.mdl",
	description = [[Vous agissez illégalement.]],
	weapons = {},
	command = "xadv",
	max = 12,
	salary = 150,
	admin = 0,
	hasLicense = false,
	candemote = false,
	PlayerLoadout = familyKevlar
})

hook.Add("pVaultConfigLoaded", "familiesBank", function()
	perfectVault.Config.Criminals[TEAM_BAKO] = true
	perfectVault.Config.Criminals[TEAM_BLIYATZZ] = true
	perfectVault.Config.Criminals[TEAM_BRATVA] = true
	perfectVault.Config.Criminals[TEAM_COLMAN] = true
	perfectVault.Config.Criminals[TEAM_COSANOSTRA] = true
	perfectVault.Config.Criminals[TEAM_ESPERADOS] = true
	perfectVault.Config.Criminals[TEAM_GUAPO] = true
	perfectVault.Config.Criminals[TEAM_HELLSANGELS] = true
	perfectVault.Config.Criminals[TEAM_KITTYGANG] = true
	perfectVault.Config.Criminals[TEAM_MANESS] = true
	perfectVault.Config.Criminals[TEAM_MS13] = true
	perfectVault.Config.Criminals[TEAM_PEAKYBLINDERS] = true
	perfectVault.Config.Criminals[TEAM_PINKPANTHER] = true
	perfectVault.Config.Criminals[TEAM_REIJIN] = true
	perfectVault.Config.Criminals[TEAM_TURKISHMAFIA] = true
	perfectVault.Config.Criminals[TEAM_VARZAK] = true
	perfectVault.Config.Criminals[TEAM_WOLF] = true
	perfectVault.Config.Criminals[TEAM_XADV] = true
end)
