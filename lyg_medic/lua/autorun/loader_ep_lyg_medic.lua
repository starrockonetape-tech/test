--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_medic/lua/autorun/loader_ep_lyg_medic.lua
	trace: [C]
]]

EPMedic = EPMedic or {}


function EPMedic.ClientFile(folder, file)
	if SERVER then
		AddCSLuaFile("lyg_medic/"..folder .. "/" .. file)
	else
		include("lyg_medic/"..folder .. "/" .. file)
	end
end

function EPMedic.SharedFile(folder, file)
	if SERVER then
		AddCSLuaFile("lyg_medic/"..folder .. "/" .. file)
	end
	include("lyg_medic/"..folder .. "/" .. file)
end

function EPMedic.ServerFile(folder, file)
	if SERVER then
		local path = "lyg_medic/" .. folder .. "/" .. file
		include(path)
	end
end

-------------------
--   Load Files  --
-------------------
EPMedic.SharedFile("shared", "sh_config.lua")

EPMedic.ServerFile("server", "sv_function.lua")
EPMedic.ServerFile("server", "sv_darkrp.lua")

EPMedic.ClientFile("client", "cl_deathpov.lua")
EPMedic.ClientFile("client", "cl_drug.lua")
EPMedic.ClientFile("client", "cl_healthpanel.lua")
EPMedic.ClientFile("client", "cl_healthpov.lua")
EPMedic.ClientFile("client", "cl_hud.lua")
EPMedic.ClientFile("client", "cl_notif.lua")
EPMedic.ClientFile("client", "cl_panel.lua")







if SERVER then
	print("----------------------------------------------------------------")
	print("[EPMedic] Load on SERVER.")
	print("----------------------------------------------------------------")
else
	print("----------------------------------------------------------------")
	print("[EPMedic] Load on CLIENT.")
	print("----------------------------------------------------------------")
end

