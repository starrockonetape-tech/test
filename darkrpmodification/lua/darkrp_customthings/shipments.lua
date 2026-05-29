--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/darkrpmodification/lua/darkrp_customthings/shipments.lua
	trace: gamemodes/darkrp/gamemode/libraries/modificationloader.lua:138: in function 'loadCustomDarkRPItems'
	gamemodes/darkrp/gamemode/libraries/modificationloader.lua:149: in function 'Call'
	gamemodes/darkrp/gamemode/cl_init.lua:57: in main chunk
]]

--[[-------------------------------------------------------------------------
DarkRP custom shipments and guns
-----------------------------------------------------------------------------

This file contains your custom shipments and guns.
This file should also contain shipments and guns from DarkRP that you edited.

Note: If you want to edit a default DarkRP shipment, first disable it in darkrp_config/disabled_defaults.lua
	Once you've done that, copy and paste the shipment to this file and edit it.

The default shipments and guns can be found here:
https://github.com/FPtje/DarkRP/blob/master/gamemode/config/addentities.lua

For examples and explanation please visit this wiki page:
https://darkrp.miraheze.org/wiki/DarkRP:CustomShipmentFields

Add shipments and guns under the following line:
---------------------------------------------------------------------------]]

-- Copyright © LiveYourGame, 2022



--[[-------------------------------------------------------------------------
Quincailler
---------------------------------------------------------------------------]]
local quincTbl = {TEAM_QUINCAILLER}

-- Restrains
DarkRP.createShipment("Attaches Serflex", {
	model = "models/weapons/w_crowbar.mdl",
	entity = "weapon_r_restrains",
	amount = 1,
	price = 50000,
	allowed = quincTbl
})

-- Couteaux
local vanillaKnives = {
	["bayonet"] = 15000,
	["bowie"] = 20000,
	["butterfly"] = 8000,
	["falchion"] = 18000,
	["flip"] = 10000,
	["gut"] = 13000,
	["karambit"] = 200000,
	["m9"] = 200000
}

for k, v in pairs(vanillaKnives) do
	DarkRP.createShipment(string.sub(k, 1, 1):upper() .. string.sub(k, 2), {
		model = "models/weapons/w_csgo_" .. k .. ".mdl",
		entity = "csgo_" .. k,
		price = v,
		amount = 1,
		allowed = quincTbl
	})
end

DarkRP.createShipment("Dagues | Tigger Tooth", {
	model = "models/weapons/w_csgo_push.mdl",
	entity = "csgo_daggers_tiger",
	price = 30000,
	amount = 1,
	allowed = quincTbl
})

DarkRP.createShipment("Baïonnette M9 | Fade", {
	model = "models/weapons/w_csgo_m9.mdl",
	entity = "csgo_m9_fade",
	amount = 1,
	price = 40000,
	allowed = quincTbl
})

DarkRP.createShipment("Papillon | Marble Fade", {
	model = "models/weapons/w_csgo_butterfly.mdl",
	entity = "csgo_butterfly_marblefade",
	amount = 1,
	price = 35000,
	allowed = quincTbl
})

DarkRP.createShipment("Karambit | Autotronic", {
	model = "models/weapons/w_csgo_karambit.mdl",
	entity = "csgo_karambit_autotronic",
	amount = 1,
	price = 30000,
	allowed = quincTbl
})

--[[-------------------------------------------------------------------------
Armes
---------------------------------------------------------------------------]]

local function createShipments(weps, sellers)
	for i = 1, #weps do
		DarkRP.createShipment(weps[i][1], {
			model = weps[i][3],
			entity = weps[i][2],
			price = weps[i][4],
			amount = 1,
			allowed = sellers
		})
	end
end

local armuWeps = {
	-- Pistols
	{"Colt Python", "m9k_coltpython", "models/weapons/w_colt_python.mdl", 40000},
	{"M29 Satan", "m9k_m29satan", "models/weapons/w_m29_satan.mdl", 40000},
	{"Raging Bull", "m9k_ragingbull", "models/weapons/w_taurus_raging_bull.mdl", 40000},
	{"Remington 1858", "m9k_remington1858", "models/weapons/w_remington_1858.mdl", 40000},
	{"Colt 1911", "m9k_colt1911", "models/weapons/s_dmgf_co1911.mdl", 50000},
	{"Desert Eagle", "m9k_deagle", "models/weapons/w_tcom_deagle.mdl", 50000},
	{"HK45C", "m9k_hk45", "models/weapons/w_hk45c.mdl", 50000},
	{"M92 Beretta", "m9k_m92beretta", "models/weapons/w_beretta_m92.mdl", 50000},
	{"SIG Sauer P229R", "m9k_sig_p229r", "models/weapons/w_sig_229r.mdl", 50000},
	{"Glock 18", "m9k_glock", "models/weapons/w_dmg_glock.mdl", 60000},
	{"HK USP", "m9k_usp", "models/weapons/w_pist_fokkususp.mdl", 60000},
	{"P08 Luger", "m9k_luger", "models/weapons/w_luger_p08.mdl", 60000},
	-- SMGs
	{"FN P90", "m9k_smgp90", "models/weapons/w_fn_p90.mdl", 70000},
	{"HK UMP45", "m9k_ump45", "models/weapons/w_hk_ump45.mdl", 70000},
	{"KAC PDW", "m9k_kac_pdw", "models/weapons/w_kac_pdw.mdl", 70000},
	{"Tommy Gun", "m9k_thompson", "models/weapons/w_tommy_gun.mdl", 70000},
	{"HK MP5", "m9k_mp5", "models/weapons/w_hk_mp5.mdl", 80000},
	{"MP40", "m9k_mp40", "models/weapons/w_mp40smg.mdl", 80000},
	{"MP5SD", "m9k_mp5sd", "models/weapons/w_hk_mp5sd.mdl", 80000},
	{"STEN", "m9k_sten", "models/weapons/w_sten.mdl", 80000},
	{"HK MP7", "m9k_mp7", "models/weapons/w_mp7_silenced.mdl", 90000},
	{"KRISS Vector", "m9k_vector", "models/weapons/w_kriss_vector.mdl", 90000},
	{"Magpul PDR", "m9k_magpulpdr", "models/weapons/w_magpul_pdr.mdl", 90000},
	{"MP9", "m9k_mp9", "models/weapons/w_brugger_thomet_mp9.mdl", 90000}
}
createShipments(armuWeps, {TEAM_ARMURIER})

local trafiWeps = {
	-- Rifles
	{"AK-74", "m9k_ak74", "models/weapons/w_tct_ak47.mdl", 100000},
	{"G36", "m9k_g36", "models/weapons/w_hk_g36c.mdl", 100000},
	{"M14", "m9k_m14sp", "models/weapons/w_snip_m14sp.mdl", 100000},
	{"M16A4 ACOG", "m9k_m16a4_acog", "models/weapons/w_dmg_m16ag.mdl", 100000},
	{"FN FAL", "m9k_fal", "models/weapons/w_fn_fal.mdl", 110000},
	{"HK G3A3", "m9k_g3a3", "models/weapons/w_hk_g3.mdl", 110000},
	{"SCAR", "m9k_scar", "models/weapons/w_fn_scar_h.mdl", 110000},
	{"TAR-21", "m9k_tar21", "models/weapons/w_imi_tar21.mdl", 110000},
	{"ACR", "m9k_acr", "models/weapons/w_masada_acr.mdl", 120000},
	{"AK-47", "m9k_ak47", "models/weapons/w_ak47_m9k.mdl", 120000},
	{"HK 416", "m9k_m416", "models/weapons/w_hk_416.mdl", 120000},
	{"M4A1 Iron", "m9k_m4a1", "models/weapons/w_m4a1_iron.mdl", 120000},
	-- Snipers
	{"Barret M98B", "m9k_m98b", "models/weapons/w_barrett_m98b.mdl", 130000},
	{"Intervention", "m9k_intervention", "models/weapons/w_snip_int.mdl", 140000},
	{"Thompson Contender G2", "m9k_contender", "models/weapons/w_g2_contender.mdl", 140000},
	{"AI AW50", "m9k_aw50", "models/weapons/w_acc_int_aw50.mdl", 150000},
	{"M24", "m9k_m24", "models/weapons/w_snip_m24_6.mdl", 150000},
	-- Shotguns
	{"Benelli M3", "m9k_m3", "models/weapons/w_benelli_m3.mdl", 100000},
	{"Remington 870", "m9k_remington870", "models/weapons/w_remington_870_tact.mdl", 100000},
	{"Ithaca M37", "m9k_ithacam37", "models/weapons/w_ithaca_m37.mdl", 110000},
	{"Mossberg 590", "m9k_mossberg590", "models/weapons/w_mossberg_590.mdl", 110000},
	{"Winchester 87", "m9k_1887winchester", "models/weapons/w_winchester_1887.mdl", 120000}
}
createShipments(trafiWeps, {TEAM_TRAFIQUANT})

-- Autres

local allSellers = {TEAM_ARMURIER, TEAM_TRAFIQUANT, TEAM_QUINCAILLER}

DarkRP.createShipment("Kevlar Leger", {
	model = "models/combine_vests/bogvest.mdl",
	entity = "light kevlar armor",
	price = 20000,
	amount = 1,
	allowed = allSellers
})

DarkRP.createShipment("Kevlar moyen", {
	model = "models/combine_vests/bogvest.mdl",
	entity = "medium kevlar armor",
	price = 40000,
	amount = 1,
	allowed = allSellers
})

DarkRP.createShipment("Lockpick", {
	model = "models/weapons/w_crowbar.mdl",
	entity = "lockpick",
	price = 10000,
	amount = 1,
	allowed = allSellers
})

DarkRP.createShipment("KeyPad Cracker", {
	model = "models/weapons/w_c4.mdl",
	entity = "keypad_cracker",
	price = 10000,
	amount = 1,
	allowed = allSellers
})

--[[-------------------------------------------------------------------------
Gendarmerie
---------------------------------------------------------------------------]]
DarkRP.createShipment("Kevlar Gendarme", {
	model = "models/props_c17/suitcase_passenger_physics.mdl",
	entity = "gen_kevlar",
	price = 1000,
	amount = 1,
	allowed = {TEAM_GENDARME, TEAM_AGN, TEAM_BRI, TEAM_MGN, TEAM_SDR, TEAM_OFFICIER, TEAM_GENGEN, TEAM_MARECHAL}
})

DarkRP.createShipment("Paquetage", {
	model = "models/props/de_prodigy/ammo_can_02.mdl",
	entity = "gign_package",
	price = 5000,
	amount = 1,
	allowed = {TEAM_RECRUEGIGN, TEAM_MEDICGIGN, TEAM_INGEGIGN, TEAM_SOLDATGIGN, TEAM_SNIPERGIGN, TEAM_OSUGIGN, TEAM_GIGNGENERAL}
})

-- AGN
local agnWeps = {
    -- Pistols
    {"Glock 18", "m9k_glock", "models/weapons/w_dmg_glock.mdl"},
    {"SIG Sauer P229R", "m9k_sig_p229r", "models/weapons/w_sig_229r.mdl"},
    {"HK USP", "m9k_usp", "models/weapons/w_pist_fokkususp.mdl"},
    {"M92 Beretta", "m9k_m92beretta", "models/weapons/w_beretta_m92.mdl"},
  -- Rifles
    {"Ar gar", "wf_wpn_ar23", "models/weapons/rifleman/ar23/worldmodel.mdl"},
    {"RGX 180", "wf_wpn_ar27", "models/weapons/rifleman/ar27/worldmodel.mdl"},
    {"WX-Scorpion", "wf_wpn_smg38", "models/weapons/engineer/smg38/worldmodel.mdl"},
    {"Vector", "wf_wpn_smg44", "models/weapons/engineer/smg44/worldmodel.mdl"},
    {"Scar", "m9k_scar", "models/weapons/w_fn_scar_h.mdl"},
    {"TAR-21", "m9k_tar21", "models/weapons/w_imi_tar21.mdl"},
    {"M16A4 ACOG", "m9k_m16a4_acog", "models/weapons/w_dmg_m16ag.mdl"},
    {"HK 416", "m9k_m416", "models/weapons/w_hk_416.mdl"},
    {"M4A1 Iron", "m9k_m4a1", "models/weapons/w_m4a1_iron.mdl"},
    {"MP5SD", "m9k_mp5sd", "models/weapons/w_hk_mp5sd.mdl"},
    {"G36", "m9k_g36", "models/weapons/w_hk_g36c.mdl"},
	{"ACR", "m9k_acr", "models/weapons/w_masada_acr.mdl"},
-- Shotguns
    {"Ithaca", "m9k_ithacam37", "models/weapons/w_ithaca_m37.mdl"},
    {"Mossberg 590", "m9k_mossberg590", "models/weapons/w_mossberg_590.mdl"},
    {"Benelli M3", "m9k_m3", "models/weapons/w_benelli_m3.mdl"},
    {"Remington 870", "m9k_remington870", "models/weapons/w_remington_870_tact.mdl"}
}


local agnTbl = {TEAM_AGN, TEAM_OFFICIER, TEAM_GENGEN}

for i = 1, #agnWeps do
	DarkRP.createShipment("[AGN] " .. agnWeps[i][1], {
		model = agnWeps[i][3],
		entity = agnWeps[i][2],
		price = 100,
		amount = 1,
		allowed = agnTbl
	})
end


