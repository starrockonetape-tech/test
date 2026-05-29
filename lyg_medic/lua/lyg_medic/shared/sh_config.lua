--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_medic/lua/lyg_medic/shared/sh_config.lua
	trace: addons/lyg_medic/lua/autorun/loader_ep_lyg_medic.lua:16: in function 'SharedFile'
	addons/lyg_medic/lua/autorun/loader_ep_lyg_medic.lua:29: in main chunk
]]


EP = EP or {}
EP.Medic = EP.Medic or {}
EP.Medic.Config = EP.Medic.Config or {}

-- Equipement qui est give par le Firstaidekit

EP.Medic.Config.FAK = {"bandage", "heart_massage", "first_aid_kit", "syringe_antidote"}

-- Afficher l'ecrant de mort

EP.Medic.Config.Death = true



EP.Medic.Config.TEAM = {
	["SAMU"] = true,
	["Médecin GIGN"] = true,
	["Officier Supérieur GIGN"] = true,
	["Général GIGN"] = true,
	["MGN"] = true,
	["Officier"] = true,
	["Général"] = true,
	["Maréchal"] = true,
}

EP.Medic.Config.TEAMGM = {
	["Médecin GIGN"] = true,
	["Officier Supérieur GIGN"] = true,
	["Général GIGN"] = true,
	["MGN"] = true,
	["Officier"] = true,
	["Maréchal"] = true,
	["Général"] = true,
}
