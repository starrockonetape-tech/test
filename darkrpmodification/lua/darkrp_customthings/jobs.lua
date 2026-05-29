--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/darkrpmodification/lua/darkrp_customthings/jobs.lua
	trace: gamemodes/darkrp/gamemode/libraries/modificationloader.lua:138: in function 'loadCustomDarkRPItems'
	gamemodes/darkrp/gamemode/libraries/modificationloader.lua:149: in function 'Call'
	gamemodes/darkrp/gamemode/cl_init.lua:57: in main chunk
]]

--[[-------------------------------------------------------------------------
DarkRP custom jobs
-----------------------------------------------------------------------------
This file contains your custom jobs.
This file should also contain jobs from DarkRP that you edited.

Note: If you want to edit a default DarkRP job, first disable it in darkrp_config/disabled_defaults.lua
      Once you've done that, copy and paste the job to this file and edit it.

The default jobs can be found here:
https://github.com/FPtje/DarkRP/blob/master/gamemode/config/jobrelated.lua

For examples and explanation please visit this wiki page:
https://darkrp.miraheze.org/wiki/DarkRP:CustomJobFields

Add your custom jobs under the following line:
---------------------------------------------------------------------------]]

-- Copyright © LiveYourGame, 2022

local green = Color(20, 150, 20)
local yellow = Color(241, 196, 15)
local orange = Color(230, 126, 34)
local red = Color(231, 76, 60)
local grey = Color(149, 165, 166)
local black = Color(0, 0, 0)
local blue = Color(0, 0, 145)
local skyblue = Color(0, 127, 255)

local function loadout(armor)
	return function(ply) ply:SetHealth(100) ply:SetArmor(armor) end
end

local loadouts = {
	[50] = loadout(50),
	[150] = loadout(150),
	[200] = loadout(200),
	[250] = loadout(250)
}

local defaultSkins = {
	"models/player/suits/male_01_shirt.mdl",
	"models/player/suits/male_02_shirt.mdl",
	"models/player/suits/male_03_shirt.mdl",
	"models/player/suits/male_04_shirt.mdl",
	"models/player/suits/male_05_shirt_tie.mdl",
	"models/player/suits/male_06_shirt.mdl",
	"models/player/suits/male_07_shirt.mdl",
	"models/player/suits/male_08_shirt.mdl",
	"models/player/suits/male_09_shirt.mdl"
}

local function demoteJob(ply)
	DarkRP.notifyAll(0, 4, "Le " .. team.GetName(ply:Team()):lower() .. " est mort.")
	ply:changeTeam(GAMEMODE.DefaultTeam, true)
end

local category

--[[-------------------------------------------------------------------------
Gouvernement
---------------------------------------------------------------------------]]

category = "Gouvernement"

TEAM_MAYOR = DarkRP.createJob("Maire", {
	color = orange,
	model = "models/player/breen.mdl",
	description = [[Vous représentez l'autorité municipale.]],
	weapons = {},
	command = "maire",
	max = 1,
	salary = 10000,
	admin = 0,
	vote = false,
	mayor = true,
	hasLicense = false,
	candemote = false,
	category = category,
	PlayerDeath = demoteJob
})

TEAM_SECRETAIRE = DarkRP.createJob("Secretaire Du Maire", {
	color = green,
	model = {
		"models/fearless/gsuit18.mdl",
		"models/fearless/rosa.mdl"
	},
	description = [[Vous organiser et assurer l'accueil des usagers du service public dans les meilleurs conditions.]],
	weapons = {},
	command = "secretaire",
	max = 1,
	salary = 3000,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

TEAM_GARDE = DarkRP.createJob("Garde Du Maire", {
	color = black,
	model = "models/fearless/02.mdl",
	description = [[Votre but est de protéger le Maire ainsi que mettre en oeuvre l'ensemble des mesures nécessaires à l'organisation matérielle et à la sécurité des déplacements du Maire.]],
	weapons = {},
	command = "garde",
	max = 4,
	salary = 4500,
	admin = 0,
	hasLicense = true,
	candemote = false,
	category = category,
	PlayerLoadout = loadouts[50]
})

TEAM_AVOCAT = DarkRP.createJob("Avocat", {
	color = green,
	model = {
		"models/fearless/mayor1.mdl",
		"models/fearless/mayor2.mdl",
		"models/fearless/dgsuit12.mdl",
		"models/fearless/gsuit18.mdl",
		"models/fearless/gsuit15.mdl"
	},
	description = [[Votre mission consiste à assister et à représenter en justice une personne qui se présente à lui et à défendre ses intérêts devant les différentes juridictions.]],
	weapons = {},
	command = "avocat",
	max = 2,
	salary = 8000,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

--[[-------------------------------------------------------------------------
Gendarmerie
---------------------------------------------------------------------------]]

category = "Services secrets"

TEAM_AGS = DarkRP.createJob("Agent Secret V.I.P", {
	color = black,
	model = {
		"models/fearless/02.mdl",
		"models/fearless/mafia02.mdl",
		"models/player/bloodz/slow_1.mdl",
		"models/player/cripz/slow_1.mdl",
		"models/player/Group03/male_02.mdl",
		"models/player/Group03/male_03.mdl",
		"models/player/suits/male_01_shirt.mdl",
		"models/player/suits/robber_shirt.mdl",
	},
	description = [[Personne qui travaille dans le plus grand secret pour l'espionnage d'une organisation ou d'un gouvernement.]],
	weapons = {
		"ags_badge",
		"dsr_taser",
		"keypad_cracker",
		"lockpick",
		"m9k_usp",
		"weapon_r_handcuffs"
	},
	command = "secret",
	max = 2,
	salary = 8000,
	admin = 0,
	hasLicense = true,
	candemote = false,
	category = category,
	chief = true,
	PlayerLoadout = loadout(100)
})

category = "Gendarmerie"

-- Gendarmes
TEAM_GENDARME = DarkRP.createJob("Gendarme", {
	color = blue,
	model = {
		"models/player/eliot/gendmod_02.mdl",
		"models/player/eliot/gendmod_01.mdl",
		"models/player/eliot/gendmod_03.mdl"
	},
	description = [[Militaire appartenant à une formation de la gendarmerie nationale.]],
	weapons = {},
	command = "gendarme",
	max = 0,
	salary = 6000,
	admin = 0,
	hasLicense = true,
	candemote = false,
	category = category,
	chief = true
})

TEAM_MGN = DarkRP.createJob("MGN", {
	color = blue,
	model = {
		"models/player/eliot/gendmod_02.mdl",
		"models/player/eliot/gendmod_01.mdl",
		"models/player/eliot/gendmod_03.mdl"
	},
	description = [[Médecin de la Gendarmerie]],
	weapons = {},
	command = "mgn",
	max = 8,
	salary = 8000,
	admin = 0,
	hasLicense = true,
	candemote = false,
	category = category,
	chief = true
})

TEAM_AGN = DarkRP.createJob("AGN", {
	color = blue,
	model = {
		"models/player/eliot/gendmod_02.mdl",
		"models/player/eliot/gendmod_01.mdl",
		"models/player/eliot/gendmod_03.mdl"
	},
	description = [[Armurier de la Gendarmerie]],
	weapons = {},
	command = "agn",
	max = 8,
	salary = 8000,
	admin = 0,
	hasLicense = true,
	chief = true,
	candemote = false,
	category = category
})

TEAM_SDR = DarkRP.createJob("SDR", {
	color = blue,
	model = {
		"models/player/eliot/gendmod_02.mdl",
		"models/player/eliot/gendmod_01.mdl",
		"models/player/eliot/gendmod_03.mdl"
	},
	description = [[Sureté des routes]],
	weapons = {},
	command = "sdr",
	max = 8,
	salary = 8000,
	admin = 0,
	hasLicense = true,
	chief = true,
	candemote = false,
	category = category
})

TEAM_BRI = DarkRP.createJob("BRI", {
	color = blue,
	model = {
		"models/player/eliot/gendmod_02.mdl",
		"models/darkley/motard_01.mdl",
		"models/darkley/motard_02.mdl",
		"models/darkley/motard_03.mdl"
	},
	description = [[Brigade Rapide d'intervention]],
	weapons = {},
	command = "bri",
	max = 8,
	salary = 8000,
	admin = 0,
	hasLicense = true,
	chief = true,
	candemote = false,
	category = category
})

TEAM_OFFICIER = DarkRP.createJob("Officier", {
	color = blue,
	model = {
		"models/player/eliot/gendmod_02.mdl",
		"models/player/eliot/gendmod_01.mdl",
		"models/player/eliot/gendmod_03.mdl"
	},
	description = [[Officier Supérieur de la Gendarmerie]],
	weapons = {},
	command = "officier",
	max = 3,
	salary = 12000,
	admin = 0,
	hasLicense = true,
	chief = true,
	candemote = false,
	category = category
})

TEAM_GENGEN = DarkRP.createJob("Général", {
	color = blue,
	model = {
		"models/player/eliot/gendmod_03.mdl"
	},
	description = [[Officier Général de la Gendarmerie]],
	weapons = {},
	command = "gengen",
	max = 2,
	salary = 16000,
	admin = 0,
	hasLicense = true,
	chief = true,
	candemote = false,
	category = category
})

-- Maréchal
TEAM_MARECHAL = DarkRP.createJob("Maréchal", {
	color = blue,
	model = {
		"models/player/eliot/gendmod_02.mdl",
		"models/player/massillia/prefect_01.mdl",
		"models/furious/player/policeint/policeint_male_04.mdl"
	},
	description = [[Maréchal, commandant des Gendarmerie]],
	weapons = {},
	command = "marechal",
	max = 1,
	salary = 20000,
	admin = 0,
	hasLicense = true,
	chief = true,
	candemote = false,
	category = category
})

-- GIGN
TEAM_RECRUEGIGN = DarkRP.createJob("Recrue GIGN", {
	color = blue,
	model = "models/gignja/nypd_swat_06gign.mdl",
	description = [[Groupe d'intervention de la gendarmerie nationale. Unité d'élite de la gendarmerie nationale spécialisée dans la lutte contre le terrorisme et la libération d'otages.]],
	weapons = {},
	command = "recruegign",
	max = 10,
	salary = 10000,
	admin = 0,
	hasLicense = true,
	chief = true,
	candemote = false,
	category = category
})

TEAM_MEDICGIGN = DarkRP.createJob("Médecin GIGN", {
	color = blue,
	model = {
		"models/gignja/nypd_swat_06gign.mdl"
	},
	description = [[Groupe d'intervention de la gendarmerie nationale. Unité d'élite de la gendarmerie nationale spécialisée dans la lutte contre le terrorisme et la libération d'otages.]],
	weapons = {},
	command = "medicgign",
	max = 4,
	salary = 14000,
	admin = 0,
	hasLicense = true,
	chief = true,
	candemote = false,
	category = category
})

TEAM_SOLDATGIGN = DarkRP.createJob("Soldat GIGN", {
	color = blue,
	model = {
		"models/gignja/nypd_swat_06gign.mdl"
	},
	description = [[Groupe d'intervention de la gendarmerie nationale. Unité d'élite de la gendarmerie nationale spécialisée dans la lutte contre le terrorisme et la libération d'otages.]],
	weapons = {},
	command = "soldatgign",
	max = 4,
	salary = 14000,
	admin = 0,
	hasLicense = true,
	chief = true,
	candemote = false,
	category = category
})

TEAM_SNIPERGIGN = DarkRP.createJob("Sniper GIGN", {
	color = blue,
	model = {
		"models/gignja/nypd_swat_06gign.mdl"
	},
	description = [[Groupe d'intervention de la gendarmerie nationale. Unité d'élite de la gendarmerie nationale spécialisée dans la lutte contre le terrorisme et la libération d'otages.]],
	weapons = {},
	command = "snipergign",
	max = 3,
	salary = 14000,
	admin = 0,
	hasLicense = true,
	chief = true,
	candemote = false,
	category = category
})

TEAM_INGEGIGN = DarkRP.createJob("Ingénieur GIGN", {
	color = blue,
	model = {
		"models/gignja/nypd_swat_06gign.mdl"
	},
	description = [[Groupe d'intervention de la gendarmerie nationale. Unité d'élite de la gendarmerie nationale spécialisée dans la lutte contre le terrorisme et la libération d'otages.]],
	weapons = {},
	command = "ingegign",
	max = 4,
	salary = 14000,
	admin = 0,
	hasLicense = true,
	chief = true,
	candemote = false,
	category = category
})

TEAM_OSUGIGN = DarkRP.createJob("Officier Supérieur GIGN", {
	color = blue,
	model = {
		"models/gignja/nypd_swat_06gign.mdl"
	},
	description = [[Groupe d'intervention de la gendarmerie nationale. Unité d'élite de la gendarmerie nationale spécialisée dans la lutte contre le terrorisme et la libération d'otages.]],
	weapons = {},
	command = "osugign",
	max = 3,
	salary = 18000,
	admin = 0,
	hasLicense = true,
	chief = true,
	candemote = false,
	category = category
})

TEAM_GIGNGENERAL = DarkRP.createJob("Général GIGN", {
	color = blue,
	model = {
		"models/gignja/nypd_swat_06gign.mdl"
	},
	description = [[Groupe d'intervention de la gendarmerie nationale. Unité d'élite de la gendarmerie nationale spécialisée dans la lutte contre le terrorisme et la libération d'otages.]],
	weapons = {},
	command = "gigngeneral",
	max = 2,
	salary = 20000,
	admin = 0,
	hasLicense = true,
	chief = true,
	candemote = false,
	category = category
})

--[[-------------------------------------------------------------------------
Farm
---------------------------------------------------------------------------]]

category = "Farm"


TEAM_BITMINER = DarkRP.createJob("Mineur de Bitcoin", {
	color = orange,
	model = defaultSkins,
	description = [[Individu vérifiant les transactions et opérations effectuées par les utilisateurs sur le réseau.]],
	weapons = {},
	command = "bitminer",
	max = 3,
	salary = 7500,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

TEAM_BUSINESS = DarkRP.createJob("Businessman", {
	color = orange,
	model = defaultSkins,
	description = [[Vous êtes un homme d'affaires.]],
	weapons = {},
	command = "businessman",
	max = 8,
	salary = 7500,
	admin = 0,
	hasLicense = false,
	category = category
})

TEAM_MINEUR = DarkRP.createJob("Chercheur d'or", {
	color = orange,
	model = defaultSkins,
	description = [[Personne travaillant dans la mine]],
	weapons = {"zgw_shovel"},
	command = "mineur",
	max = 4,
	salary = 7500,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})


TEAM_BRASSEUR = DarkRP.createJob("Maître brasseur", {
	color = orange,
	model = defaultSkins,
	description = [[Vous fabriquez de la bière.]],
	weapons = {},
	command = "brasseur",
	max = 4,
	salary = 7500,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

--[[-------------------------------------------------------------------------
Banque
---------------------------------------------------------------------------]]

category = "Banque"

TEAM_PBANQUIER = DarkRP.createJob("Patron de la Banque", {
	color = orange,
	model = {
		"models/player/suits/male_03_open.mdl",
		"models/player/suits/male_09_open_waistcoat.mdl"
	},
	description = [[Il dirige les employés de la banque et porte la responsabilité des résultats obtenus.]],
	weapons = {},
	command = "pbanquier",
	max = 1,
	salary = 10000,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

TEAM_BANQUIER = DarkRP.createJob("Banquier", {
	color = orange,
	model = {
		"models/player/suits/male_04_shirt_tie.mdl",
		"models/player/suits/male_02_shirt_tie.mdl",
		"models/player/suits/male_01_shirt_tie.mdl"
	},
	description = [[Personne dont la profession est de diriger, administrer ou gérer une banque ou un établissement de crédit.]],
	weapons = {},
	command = "banquier",
	max = 3,
	salary = 7500,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})



--[[-------------------------------------------------------------------------
Voleurs
---------------------------------------------------------------------------]]


category = "Métiers de la rue"

TEAM_VOLEUR = DarkRP.createJob("Voleur", {
	color = orange,
	model = defaultSkins,
	description = [[Personne qui soustrait frauduleusement ce qui appartient à autrui.]],
	weapons = {
		"lockpick",
		"swep_pickpocket"
	},
	command = "voleur",
	max = 2,
	salary = 100,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

TEAM_CAMBRIOLEUR = DarkRP.createJob("Cambrioleur", {
	color = orange,
	model = {
		"models/player/suits/male_01_shirt.mdl",
		"models/player/suits/male_02_shirt.mdl",
		"models/player/suits/male_03_shirt.mdl",
		"models/player/suits/male_04_shirt.mdl",
		"models/player/suits/male_05_shirt_tie.mdl",
		"models/player/suits/male_06_shirt.mdl",
		"models/player/suits/male_07_shirt.mdl",
		"models/player/suits/male_08_shirt.mdl",
		"models/player/suits/male_09_shirt.mdl"
	},
	description = [[Personne qui soustrait frauduleusement ce qui appartient à autrui.]],
	weapons = {
		"keypad_cracker",
		"lockpick",
		"realistic_hook"
	},
	command = "cambrioleur",
	max = 2,
	salary = 100,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

--[[-------------------------------------------------------------------------
Gangs
---------------------------------------------------------------------------]]

category = "Gangs / Gangsters"

-- Gangsters
TEAM_CGANGSTER = DarkRP.createJob("Chef des Gangsters", {
	color = black,
	model = "models/player/alyx.mdl",
	description = [[Membre d'un gang, d'une association de malfaiteurs.]],
	weapons = {},
	command = "cgangster",
	max = 1,
	salary = 400,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

TEAM_GANGSTER = DarkRP.createJob("Gangster", {
	color = black,
	model = {
		"models/player/Group03/Female_01.mdl",
		"models/player/Group03/Female_02.mdl",
		"models/player/Group03/Female_03.mdl",
		"models/player/Group03/Female_04.mdl",
		"models/player/Group03/Female_06.mdl",
		"models/player/group03/Male_01.mdl",
		"models/player/Group03/Male_02.mdl",
		"models/player/Group03/Male_03.mdl",
		"models/player/Group03/Male_04.mdl"
	},
	description = [[Membre d'un gang, d'une association de malfaiteurs.]],
	weapons = {},
	command = "gangster",
	max = 6,
	salary = 400,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

TEAM_GANGSTERV = DarkRP.createJob("Gangster V.I.P", {
	color = black,
	model = {
		"models/player/Group03/Female_01.mdl",
		"models/player/Group03/Female_02.mdl",
		"models/player/Group03/Female_03.mdl",
		"models/player/Group03/Female_04.mdl",
		"models/player/Group03/Female_06.mdl",
		"models/player/group03/Male_01.mdl",
		"models/player/Group03/Male_02.mdl",
		"models/player/Group03/Male_03.mdl",
		"models/player/Group03/Male_04.mdl"
	},
	description = [[Membre d'un gang, d'une association de malfaiteurs.]],
	weapons = {
		"m9k_ak47"
	},
	command = "gangsterv",
	max = 4,
	salary = 400,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category,
	PlayerLoadout = loadouts[150]
})

category = "Gangs / Mafia"

-- Mafieux
TEAM_CMAFIA = DarkRP.createJob("Parrain", {
	color = black,
	model = "models/vito.mdl",
	description = [[Association secrète sicilienne ayant de nombreuses ramifications notamment en Italie et aux États-Unis qui utilise des moyens illicites pour servir ses intérêts.]],
	weapons = {},
	command = "cmafia",
	max = 1,
	salary = 400,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

TEAM_MAFIA = DarkRP.createJob("Mafieux", {
	color = black,
	model = {
		"models/fearless/mafia02.mdl",
		"models/fearless/mafia04.mdl",
		"models/fearless/mafia06.mdl",
		"models/fearless/mafia07.mdl",
		"models/fearless/mafia09.mdl"
	},
	description = [[Association secrète sicilienne ayant de nombreuses ramifications notamment en Italie et aux États-Unis qui utilise des moyens illicites pour servir ses intérêts.]],
	weapons = {},
	command = "mafia",
	max = 6,
	salary = 200,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

TEAM_MAFIAV = DarkRP.createJob("Mafieux V.I.P", {
	color = black,
	model = {
		"models/fearless/mafia02.mdl",
		"models/fearless/mafia04.mdl",
		"models/fearless/mafia06.mdl",
		"models/fearless/mafia07.mdl",
		"models/fearless/mafia09.mdl"
	},
	description = [[Association secrète sicilienne ayant de nombreuses ramifications notamment en Italie et aux États-Unis qui utilise des moyens illicites pour servir ses intérêts.]],
	weapons = {
		"m9k_ak47"
	},
	command = "mafiav",
	max = 4,
	salary = 300,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category,
	PlayerLoadout = loadouts[150]
})

category = "Gangs / Yakuzas"

-- Yakuzas
TEAM_CYAKUZA = DarkRP.createJob("Chef des Yakuza", {
	color = black,
	model = {
		"models/sd/players/[dbs_grappler].mdl",
		"models/sd/players/[dbs_grappler_2].mdl"
	},
	description = [[Membre de la mafia japonaise.]],
	weapons = {},
	command = "cyakuza",
	max = 1,
	salary = 400,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

TEAM_YAKUZA = DarkRP.createJob("Yakuza", {
	color = black,
	model = {
		"models/sd/players/[dbs_quick]-head_quick_dbs.mdl",
		"models/sd/players/[dbs_quick]-head_striker_dbs.mdl",
		"models/sd/players/[dbs_quick]-head_quick_dbs_2.mdl",
		"models/sd/players/[dbs_striker]-head_quick_dbs.mdl",
		"models/sd/players/[dbs_striker]-head_quick_dbs_2.mdl",
		"models/sd/players/[dbs_striker]-head_striker_dbs.mdl",
		"models/sd/players/[dbs_brawler_2]-head_brawler_dbs.mdl",
		"models/sd/players/[dbs_brawler]-head_brawler_dbs.mdl"
	},
	description = [[Membre de la mafia japonaise.]],
	weapons = {},
	command = "yakuza",
	max = 6,
	salary = 200,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

TEAM_YAKUZAV = DarkRP.createJob("Yakuza V.I.P", {
	color = black,
	model = {
		"models/sd/players/[dbs_quick]-head_quick_dbs.mdl",
		"models/sd/players/[dbs_quick]-head_striker_dbs.mdl",
		"models/sd/players/[dbs_quick]-head_quick_dbs_2.mdl",
		"models/sd/players/[dbs_striker]-head_quick_dbs.mdl",
		"models/sd/players/[dbs_striker]-head_quick_dbs_2.mdl",
		"models/sd/players/[dbs_striker]-head_striker_dbs.mdl",
		"models/sd/players/[dbs_brawler_2]-head_brawler_dbs.mdl",
		"models/sd/players/[dbs_brawler]-head_brawler_dbs.mdl"
	},
	description = [[Membre de la mafia japonaise.]],
	weapons = {
		"m9k_ak47"
	},
	command = "yakuzav",
	max = 4,
	salary = 300,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category,
	PlayerLoadout = loadouts[150]
})

category = "Gangs / Braqueurs"

-- Braqueurs
TEAM_CBRAQUEUR = DarkRP.createJob("Chef des Braqueurs", {
	color = black,
	model = {
		"models/player/suits/robber_shirt.mdl",
		"models/player/suits/robber_tie.mdl",
		"models/player/suits/robber_open.mdl"
	},
	description = [[Auteur d'un braquage et malfaiteur qui commet des attaques à main armée.]],
	weapons = {},
	command = "cbraqueur",
	max = 1,
	salary = 400,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

TEAM_BRAQUEUR = DarkRP.createJob("Braqueur", {
	color = black,
	model = {
		"models/player/suits/robber_shirt.mdl",
		"models/player/suits/robber_tie.mdl",
		"models/player/suits/robber_open.mdl"
	},
	description = [[Auteur d'un braquage et malfaiteur qui commet des attaques à main armée.]],
	weapons = {},
	command = "braqueur",
	max = 6,
	salary = 200,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

TEAM_BRAQUEURV = DarkRP.createJob("Braqueur V.I.P", {
	color = black,
	model = {
		"models/player/suits/robber_shirt.mdl",
		"models/player/suits/robber_tie.mdl",
		"models/player/suits/robber_open.mdl"
	},
	description = [[Auteur d'un braquage et malfaiteur qui commet des attaques à main armée.]],
	weapons = {
		"m9k_ak47"
	},
	command = "braqueurv",
	max = 4,
	salary = 300,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category,
	PlayerLoadout = loadouts[150]
})

category = "Gangs / Cartel"

-- Cartel
TEAM_CCARTEL = DarkRP.createJob("Chef du Cartel", {
	color = black,
	model = "models/player/alyx.mdl",
	description = [[Groupement d'intérêt dans l'industrie ou la politique.]],
	weapons = {},
	command = "ccartel",
	max = 1,
	salary = 300,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

TEAM_CARTEL = DarkRP.createJob("Cartel", {
	color = black,
	model = {
		"models/fearless/dbsuit07.mdl",
		"models/fearless/dbsuit09.mdl"
	},
	description = [[Groupement d'intérêt dans l'industrie ou la politique.]],
	weapons = {},
	command = "cartel",
	max = 6,
	salary = 200,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

TEAM_CARTELV = DarkRP.createJob("Cartel V.I.P", {
	color = black,
	model = {
		"models/fearless/dbsuit07.mdl",
		"models/fearless/dbsuit09.mdl"
	},
	description = [[Groupement d'intérêt dans l'industrie ou la politique.]],
	weapons = {
		"m9k_ak47"
	},
	command = "cartelv",
	max = 4,
	salary = 400,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category,
	PlayerLoadout = loadouts[150]
})

category = "Gangs / Crips"

-- Crips
TEAM_CCRIPS = DarkRP.createJob("Chef Crips", {
	color = black,
	model = "models/player/cripz/slow_3.mdl",
	description = [[Gang originaire de South Central Los Angeles, sur la côte ouest des États-Unis.]],
	weapons = {},
	command = "ccrips",
	max = 1,
	salary = 400,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

TEAM_CRIPS = DarkRP.createJob("Crips", {
	color = black,
	model = {
		"models/player/cripz/slow_1.mdl",
		"models/player/cripz/slow_2.mdl"
	},
	description = [[Gang originaire de South Central Los Angeles, sur la côte ouest des États-Unis.]],
	weapons = {},
	command = "crips",
	max = 6,
	salary = 200,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

TEAM_CRIPSV = DarkRP.createJob("Crips V.I.P", {
	color = black,
	model = {
		"models/player/cripz/slow_1.mdl",
		"models/player/cripz/slow_2.mdl"
	},
	description = [[Gang originaire de South Central Los Angeles, sur la côte ouest des États-Unis.]],
	weapons = {
		"m9k_ak47"
	},
	command = "cripsv",
	max = 4,
	salary = 300,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category,
	PlayerLoadout = loadouts[150]
})

category = "Gangs / Bloods"

-- Bloods
TEAM_CBLOODS = DarkRP.createJob("Chef Bloods", {
	color = black,
	model = "models/player/bloodz/slow_3.mdl",
	description = [[Gang de rue fondé en 1972 à Los Angeles en Californie.]],
	weapons = {},
	command = "cbloods",
	max = 1,
	salary = 400,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

TEAM_BLOODS = DarkRP.createJob("Bloods", {
	color = black,
	model = {
		"models/player/bloodz/slow_2.mdl",
		"models/player/bloodz/slow_1.mdl"
	},
	description = [[Gang de rue fondé en 1972 à Los Angeles en Californie.]],
	weapons = {},
	command = "bloods",
	max = 6,
	salary = 200,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

TEAM_BLOODSV = DarkRP.createJob("Bloods V.I.P", {
	color = black,
	model = {
		"models/player/bloodz/slow_2.mdl",
		"models/player/bloodz/slow_1.mdl"
	},
	description = [[Gang de rue fondé en 1972 à Los Angeles en Californie.]],
	weapons = {
		"m9k_ak47"
	},
	command = "bloodsv",
	max = 4,
	salary = 300,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category,
	PlayerLoadout = loadouts[150]
})

--[[-------------------------------------------------------------------------
Services
---------------------------------------------------------------------------]]

category = "Services"

TEAM_SAMU = DarkRP.createJob("SAMU", {
	color = skyblue,
	model = {
		"models/player/portal/Male_02_Medic.mdl",
		"models/player/portal/Male_04_Medic.mdl",
		"models/player/portal/Male_05_Medic.mdl",
		"models/player/portal/Male_06_Medic.mdl",
		"models/player/portal/Male_07_Medic.mdl",
		"models/player/portal/Male_08_Medic.mdl",
		"models/player/portal/Male_09_Medic.mdl"
	},
	description = [[Vous soignez et réanimez les citoyens.]],
	weapons = {
		"defibrillator",
		"dsr_medkit"
	},
	command = "samu",
	max = 5,
	salary = 12500,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category,
	medic = true
})

TEAM_ARMURIER = DarkRP.createJob("Armurier", {
	color = orange,
	model = "models/player/leet.mdl",
	description = [[Personne qui fabrique ou vend des armes.]],
	weapons = {},
	command = "armurier",
	max = 2,
	salary = 5000,
	admin = 0,
	hasLicense = true,
	candemote = false,
	category = category
})

TEAM_TRAFIQUANT = DarkRP.createJob("Trafiquant d'armes", {
	color = orange,
	model = "models/player/leet.mdl",
	description = [[Vous vendez des armes lourdes.]],
	weapons = {},
	command = "trafiquant",
	max = 2,
	salary = 5000,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

TEAM_QUINCAILLER = DarkRP.createJob("Quincailler", {
	color = orange,
	model = "models/player/odessa.mdl",
	description = [[Personne qui vend ou fabrique de la quincaillerie.]],
	weapons = {},
	command = "quincailler",
	max = 4,
	salary = 5000,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

TEAM_COOK = DarkRP.createJob("Cuisinier", {
	color = green,
	model = "models/fearless/chef1.mdl",
	description = [[Personne qui sait faire la cuisine.]],
	weapons = {
		"weapon_hl2pan",
		"weapon_hl2pot"
	},
	command = "cuisinier",
	max = 2,
	salary = 7500,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category,
	cook = true
})

TEAM_SMOOTHIE = DarkRP.createJob("Vendeur de smoothies", {
	color = green,
	model = defaultSkins,
	description = [[Vous frabriquez et vendez vos Smoothies.]],
	weapons = {"zfs_knife"},
	command = "smoothie",
	max = 3,
	salary = 7500,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

TEAM_TOWER = DarkRP.createJob("Dépanneur", {
	color = green,
	model = "models/player/magnusson.mdl",
	description = [[]],
	weapons = {
		"sv_wrench",
		"tow_attach"
	},
	command = "tower",
	max = 2,
	salary = 12000,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

TEAM_BUS = DarkRP.createJob("Chauffeur de Bus", {
	color = green,
	model = defaultSkins,
	description = [[Conducteur de Bus.]],
	weapons = {},
	command = "bus",
	max = 1,
	salary = 12000,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})


TEAM_EVENT = DarkRP.createJob("Event",{
	color = green,
	model = {
		"models/player/bloodz/slow_1.mdl",
		"models/player/cripz/slow_1.mdl"
	},
	description = [[]],
	weapons = {},
	command = "event",
	max = 85,
	salary = 0,
	admin = 0,
	hasLicense = false,
	PlayerLoadout = loadout(250),
	candemote = false,
})

--[[-------------------------------------------------------------------------
Drogues
---------------------------------------------------------------------------]]

category = "Drogues"

TEAM_METHEXP = DarkRP.createJob("Fabricant de Meth Expérimenté", {
	color = orange,
	model = defaultSkins,
	description = [[Personne qui fabrique illégalement de la drogue.]],
	weapons = {},
	command = "methexp",
	max = 2,
	salary = 200,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

TEAM_ZGO2_PRO = DarkRP.createJob("Fabricant de Weed", {
	color = orange,
	model = defaultSkins,
	description = [[Personne qui fabrique illégalement de la drogue.]],
	weapons = {"zgo2_multitool","zgo2_backpack"},
	command = "weed",
	max = 3,
	salary = 200,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

TEAM_BICRAVEUR = DarkRP.createJob("Bicraveur", {
	color = orange,
	model = defaultSkins,
	description = [[Revendeur de drogue, dealer.]],
	weapons = {},
	command = "bicraveur",
	max = 2,
	salary = 100,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

--[[-------------------------------------------------------------------------
Autres
---------------------------------------------------------------------------]]

category = "Autre"

TEAM_KIDNAPPEUR = DarkRP.createJob("Kidnappeur V.I.P", {
	color = yellow,
	model = defaultSkins,
	description = [[Votre but est d'enlever quelqu'un en vue d'obtenir une rançon ou une contrepartie quelconque.]],
	weapons = {
		"csgo_bayonet",
		"scalpel",
		"weapon_r_baton"
	},
	command = "kidnappeur",
	max = 2,
	salary = 100,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

TEAM_PSYCHOPATHE = DarkRP.createJob("Psychopathe V.I.P", {
	color = yellow,
	model = {
		"models/player/suits/male_01_shirt.mdl",
		"models/player/suits/male_02_shirt.mdl",
		"models/player/suits/male_03_shirt.mdl",
		"models/player/suits/male_04_shirt.mdl",
		"models/player/suits/male_05_shirt_tie.mdl",
		"models/player/suits/male_06_shirt.mdl",
		"models/player/suits/male_07_shirt.mdl",
		"models/player/suits/male_08_shirt.mdl",
		"models/player/suits/male_09_shirt.mdl"
	},
	description = [[Personne souffrant d'un important trouble du comportement. Il agit de manière très impulsive, dans le de but de détruire psychologiquement et/ou physiquement quelqu'un.]],
	weapons = {
		"m9k_machete",
		"weapon_hl2brokenbottle",
		"weapon_hl2pipe"
	},
	command = "psychopathe",
	max = 2,
	salary = 100,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

TEAM_ENFANT = DarkRP.createJob("Enfant Bizarre V.I.P", {
	color = yellow,
	model = {
		"models/player/portal_and_mika/kid.mdl"
	},
	description = [[Vous êtes un enfant possédé par l'esprit d'un tueur en série.]],
	weapons = {"csgo_huntsman_case"},
	command = "enfant",
	max = 2,
	salary = 300,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

TEAM_TERRORISTE = DarkRP.createJob("Terroriste V.I.P", {
	color = grey,
	model = defaultSkins,
	description = [[Personne qui utilise la terreur et la violence pour imposer ses idées politiques ou son autorité.]],
	weapons = {
		"csgo_bayonet",
		"m9k_ak47",
		"m9k_ied_detonator",
		"m9k_suicide_bomb"
	},
	command = "terroriste",
	max = 1,
	salary = 100,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category,
	PlayerDeath = demoteJob,
	PlayerLoadout = loadouts[200]
})

TEAM_TUEUR = DarkRP.createJob("Tueur a Gages V.I.P", {
	color = black,
	model = {
		"models/player/suits/male_01_shirt.mdl",
		"models/player/suits/male_02_shirt.mdl",
		"models/player/suits/male_03_shirt.mdl",
		"models/player/suits/male_04_shirt.mdl",
		"models/player/suits/male_05_shirt_tie.mdl",
		"models/player/suits/male_06_shirt.mdl",
		"models/player/suits/male_07_shirt.mdl",
		"models/player/suits/male_08_shirt.mdl",
		"models/player/suits/male_09_shirt.mdl"
	},
	description = [[Personne qui se fait rémunérer pour assassiner d'autres personnes.]],
	weapons = {
		"hitman_googles",
		"m9k_glock",
		"m9k_m98b",
		"realistic_hook"
	},
	command = "tueur",
	max = 2,
	salary = 1000,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

TEAM_ORGANE = DarkRP.createJob("Trafiquant d'organes", {
	color = orange,
	model = defaultSkins,
	description = [[Exercice illégal du commerce d'organes, il comprend le prélèvement d'un organe ou d'un tissu humain sur des personnes vivantes ou décédées, en vue d'une transplantation]],
	weapons = {"scalpel"},
	command = "organe",
	max = 4,
	salary = 50,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

--[[-------------------------------------------------------------------------
Sécurité
---------------------------------------------------------------------------]]

category = "Sécurité"

TEAM_ADS = DarkRP.createJob("Agent De Securite", {
	color = black,
	model = {
		"models/player/guard_pack/guard_01.mdl",
		"models/player/guard_pack/guard_02.mdl",
		"models/player/guard_pack/guard_03.mdl",
		"models/player/guard_pack/guard_04.mdl",
		"models/player/guard_pack/guard_05.mdl",
		"models/player/guard_pack/guard_06.mdl",
		"models/player/guard_pack/guard_07.mdl",
		"models/player/guard_pack/guard_08.mdl",
		"models/player/guard_pack/guard_09.mdl"
	},
	description = [[Employé chargé des tâches de gardiennage des bâtiments. Il est là pour surveiller mais également pour protéger, aussi bien les personnes que les biens.]],
	weapons = {},
	command = "securite",
	max = 5,
	salary = 5500,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category,
	PlayerLoadout = loadouts[50]
})

--[[-------------------------------------------------------------------------
Chomeur
---------------------------------------------------------------------------]]
TEAM_CITIZEN = DarkRP.createJob("Chomeur", {
	color = green,
	model = defaultSkins,
	description = [[Personne qui est involontairement privée de travail.]],
	weapons = {},
	command = "chomeur",
	max = 0,
	salary = 100,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category
})

--[[-------------------------------------------------------------------------
Staff
---------------------------------------------------------------------------]]

category = "Staff"

TEAM_STAFF = DarkRP.createJob("Staff", {
	color = Color(98, 0, 114),
	model = "models/fearless/suit07.mdl",
	description = [[Membre du Staff.]],
	weapons = {
		"adminstick",
		"itemstore_checker",
		"weapon_keypadchecker",
		"weapon_r_handcuffs",
		"keypad_cracker",
		"lockpick"
	},
	command = "staff",
	max = 0,
	salary = 50000,
	admin = 0,
	hasLicense = false,
	candemote = false,
	category = category,
	customCheck = function(ply) 
		if SERVER then
			return ply:IsStaff() 
		end
	end,
})

include("darkrp_customthings/families.lua")

-- Misc DarkRP defines
GAMEMODE.DefaultTeam = TEAM_CITIZEN

GAMEMODE.CivilProtection = {
	[TEAM_GENDARME] = true,
	[TEAM_MGN] = true,
	[TEAM_AGN] = true,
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
	[TEAM_GIGNGENERAL] = true
}

DarkRP.addHitmanTeam(TEAM_TUEUR)
