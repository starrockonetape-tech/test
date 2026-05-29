--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_f4/lua/ep_f4/config/config.lua
	trace: addons/lyg_f4/lua/autorun/load_ep_f4___.lua:15: in function 'SharedFile'
	addons/lyg_f4/lua/autorun/load_ep_f4___.lua:30: in function 'v'
	lua/includes/modules/hook.lua:102: in function 'Run'
	addons/lyg_load/lua/lyg_load/client/cl_load.lua:464: in function 'func'
	lua/includes/extensions/net.lua:34: in function <lua/includes/extensions/net.lua:19>
]]

EPF4.Config = EPF4.Config or {}

EPF4.Config.Calendar = false

EPF4.Config.VipJob = {
	["Agent Secret V.I.P"] = true,
	["Bloods V.I.P"] = true,
	["Braqueur V.I.P"] = true,
	["Cartel V.I.P"] = true,
	["Crips V.I.P"] = true,
	["Enfant Bizarre V.I.P"] = true,
	["Gangster V.I.P"] = true,
	["Kidnappeur V.I.P"] = true,
	["Mafieux V.I.P"] = true,
	["Psychopathe V.I.P"] = true,
	["Terroriste V.I.P"] = true,
	["Tueur a Gages V.I.P"] = true,
	["Yakuza V.I.P"] = true
}

EPF4.Config.WL = {
	["Gendarme"] = true,
	["MGN"] = true,
	["AGN"] = true,
	["SDR"] = true,
	["BRI"] = true,
	["Officier"] = true,
	["Général"] = true,
	["Maréchal"] = true,
	["Recrue GIGN"] = true,
	["Médecin GIGN"] = true,
	["Soldat GIGN"] = true,
	["Sniper GIGN"] = true,
	["Ingénieur GIGN"] = true,
	["Officier Supérieur GIGN"] = true,
	["Général GIGN"] = true,
	["SAMU"] = true
}

EPF4.Config.Gift = {
	[1] = {
		name = "100 000€",
		mdl = "models/props/cs_assault/money.mdl",
		func = function(ply)
			ply:addMoney(100000)
		end,
	},
	[2] = {
		name = "STEN",
		mdl = "models/weapons/w_sten.mdl",
		func = function(ply)
			ply:Give("m9k_sten")
		end
	},
	[3] = {
		name = "100 000€",
		mdl = "models/props/cs_assault/money.mdl",
		func = function(ply)
			ply:addMoney(100000)
		end,
	},
	[4] = {
		name = "100 000€",
		mdl = "models/props/cs_assault/money.mdl",
		func = function(ply)
			ply:addMoney(100000)
		end,
	},
	[5] = {
		name = "Lunettes [Verte]",
		mdl = "models/modified/glasses01.mdl",
		func = function(ply)
			RunConsoleCommand("sh_accessories_give", ply:SteamID(), "glasses3")
		end,
	},
	[6] = {
		name = "100 000€",
		mdl = "models/props/cs_assault/money.mdl",
		func = function(ply)
			ply:addMoney(100000)
		end,
	},
	[7] = {
		name = "x1 Box Winter",
		mdl = "models/voidcases/scifi_crate.mdl",
		func = function(ply)
			RunConsoleCommand("voidcases_giveitem", ply:SteamID64(), 120, 1)
		end,
	},
	[8] = {
		name = "Bonnet [Rouge]",
		mdl = "models/modified/hat04.mdl",
		func = function(ply)
			RunConsoleCommand("sh_accessories_give", ply:SteamID(), "beanie3")
		end,
	},
	[9] = {
		name = "Karambit Lore",
		mdl = "models/weapons/w_csgo_karambit.mdl",
		func = function(ply)
			ply:Give("csgo_karambit_lore")
		end,
	},
	[10] = {
		name = "100 000€",
		mdl = "models/props/cs_assault/money.mdl",
		func = function(ply)
			ply:addMoney(100000)
		end,
	},
	[11] = {
		name = "HK 416",
		mdl = "models/weapons/w_hk_416.mdl",
		func = function(ply)
			ply:Give("m9k_m416")
		end,
	},
	[12] = {
		name = "x1 Box Winter",
		mdl = "models/voidcases/scifi_crate.mdl",
		func = function(ply)
			RunConsoleCommand("voidcases_giveitem", ply:SteamID64(), 120, 1)
		end,
	},
	[13] = {
		name = "250 000€",
		mdl = "models/props/cs_assault/money.mdl",
		func = function(ply)
			ply:addMoney(250000)
		end,
	},
	[14] = {
		name = "Béret",
		mdl = "models/captainbigbutt/skeyler/accessories/glasses04.mdl",
		func = function(ply)
			RunConsoleCommand("sh_accessories_give", ply:SteamID(), "flatcap")
		end,
	},
	[15] = {
		name = "Barret M98B",
		mdl = "models/weapons/w_barrett_m98b.mdl",
		func = function(ply)
			ply:Give("m9k_m98b")
		end,
	},
	[16] = {
		name = "100 000€",
		mdl = "models/props/cs_assault/money.mdl",
		func = function(ply)
			ply:addMoney(100000)
		end,
	},
	[17] = {
		name = "x1 Box Winter",
		mdl = "models/voidcases/scifi_crate.mdl",
		func = function(ply)
			RunConsoleCommand("voidcases_giveitem", ply:SteamID64(), 120, 1)
		end,
	},
	[18] = {
		name = "Écharpe [Verte]",
		mdl = "models/sal/acc/fix/scarf01.mdl",
		func = function(ply)
			RunConsoleCommand("voidcases_giveitem", ply:SteamID64(), 120, 1)
		end,
	},
	[19] = {
		name = "x1 Box Winter",
		mdl = "models/voidcases/scifi_crate.mdl",
		func = function(ply)
			RunConsoleCommand("voidcases_giveitem", ply:SteamID64(), 120, 1)
		end,
	},
	[20] = {
		name = "R4A1 Hiver",
		mdl = "models/weapons/rifleman/ar02/winter/worldmodel.mdl",
		func = function(ply)
			ply:Give("wf_wpn_ar02_camo02")
		end,
	},
	[21] = {
		name = "100 000€",
		mdl = "models/props/cs_assault/money.mdl",
		func = function(ply)
			ply:addMoney(100000)
		end,
	},
	[22] = {
		name = "x1 Box voiture",
		mdl = "models/voidcases/scifi_crate.mdl",
		func = function(ply)
			RunConsoleCommand("voidcases_giveitem", ply:SteamID64(), 42, 1)
		end,
	},
	[23] = {
		name = "AN-94 N",
		mdl = "models/weapons/rifleman/ar02/winter/worldmodel.mdl",
		func = function(ply)
			ply:Give("m9k_an94n")
		end,
	},
	[24] = {
		name = "1 000 000€",
		mdl = "models/props/cs_assault/money.mdl",
		func = function(ply)
			ply:addMoney(1000000)
		end,
	},
}
