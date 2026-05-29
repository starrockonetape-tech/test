--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_staff/lua/epstaff/config/config.lua
	trace: addons/lyg_staff/lua/autorun/load_ep_staff.lua:15: in function 'SharedFile'
	addons/lyg_staff/lua/autorun/load_ep_staff.lua:29: in main chunk
]]

EPStaff.Config = EPStaff.Config or {}

EPStaff.Config.AdminWep = {
	{
		wep_id = "wf_wpn_sr02_camo03",
		color = Color(255,0,0)
	},
	{
		wep_id = "cw_l115",
		color = Color(255,0,0)
	},
	{
		wep_id = "wf_wpn_smg38_rad01",
		color = Color(255,136,0)
	},
	{
		wep_id = "wf_wpn_smg38_camo09",
		color = Color(255,136,0)
	},
	{
		wep_id = "wf_wpn_smg04_camo02",
		color = Color(255,136,0)
	},
	{
		wep_id = "wf_wpn_smg44_desert01",
		color = Color(255,136,0)
	},
	{
		wep_id = "wf_wpn_pt05",
		color = Color(152,63,163)
	},
	{
		wep_id = "wf_wpn_pt14_lava01",
		color = Color(152,63,163)
	},
	{
		wep_id = "wf_wpn_shg44_gold01",
		color = Color(130,255,81)
	},
	{
		wep_id = "wf_wpn_shg07_crown02",
		color = Color(130,255,81)
	},
	{
		wep_id = "wf_wpn_smg31_gold01",
		color = Color(0,153,255)
	},
	{
		wep_id = "wf_wpn_ar27",
		color = Color(0,153,255)
	},
	{
		wep_id = "wf_wpn_ar04_xmas02",
		color = Color(0,153,255)
	},
	{
		wep_id = "wf_wpn_ar27_rad01",
		color = Color(0,153,255)
	},

	{
		wep_id = "cw_famasg2_official",
		color = Color(0,153,255)
	},
	{
		wep_id = "middlefinger",
		color = Color(251,255,0)
	},
	{
		wep_id = "adminstick",
		color = Color(251,255,0)
	},
}


EPStaff.SitConfig = {
	[1] = {
		name = "Salle 1",
		admin_spot = { pos = Vector(0, 0, 0), ang = Angle(0, 0, 0) },
		player_spot = { pos = Vector(50, 0, 0), ang = Angle(0, 180, 0) }
	},
	[2] = {
		name = "Salle 2",
		admin_spot = { pos = Vector(100, 0, 0), ang = Angle(0, 0, 0) },
		player_spot = { pos = Vector(150, 0, 0), ang = Angle(0, 180, 0) }
	}
}

-- Configuration des salles pour le système de Seat (groupe ticket)
-- admin_spot  : là où se téléporte le staff
-- player_spot : place principale du joueur en ticket
-- extra_spots : places supplémentaires pour les joueurs ajoutés manuellement
EPStaff.Config.Seats = {
	[1] = {
		name        = "Salle 1",
		admin_spot  = { pos = Vector(0,   0, 0), ang = Angle(0,   0, 0) },
		player_spot = { pos = Vector(60,  0, 0), ang = Angle(0, 180, 0) },
		extra_spots = {
			{ pos = Vector(60,  35, 0), ang = Angle(0, 180, 0) },
			{ pos = Vector(60, -35, 0), ang = Angle(0, 180, 0) },
		},
	},
	[2] = {
		name        = "Salle 2",
		admin_spot  = { pos = Vector(200,  0, 0), ang = Angle(0,   0, 0) },
		player_spot = { pos = Vector(260,  0, 0), ang = Angle(0, 180, 0) },
		extra_spots = {
			{ pos = Vector(260,  35, 0), ang = Angle(0, 180, 0) },
			{ pos = Vector(260, -35, 0), ang = Angle(0, 180, 0) },
		},
	},
}
