--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua
	trace: [C]
]]

LYGComplexe = LYGComplexe or {}
function LYGComplexe.ClientFile(folder, file)
	if SERVER then
		AddCSLuaFile("lyg_complexe/"..folder .. "/" .. file)
		print("lyg_complexe/"..folder .. "/" .. file)
	else
		include("lyg_complexe/"..folder .. "/" .. file)
		print("lyg_complexe/"..folder .. "/" .. file)
	end
end

function LYGComplexe.SharedFile(folder, file)
	if SERVER then
		AddCSLuaFile("lyg_complexe/"..folder .. "/" .. file)
	end
	include("lyg_complexe/"..folder .. "/" .. file)
	print("lyg_complexe/"..folder .. "/" .. file)
end
 
function LYGComplexe.ServerFile(folder, file)
	if SERVER then
		local path = "lyg_complexe/" .. folder .. "/" .. file
		include(path)
		print(path)
	end
end

-------------------
--   Load Files  --
-------------------
hook.Add("InitPostEntity", "LYGComplexe:Load", function()

end)
-- dev
LYGComplexe.SharedFile("shared", "sh_config.lua")
LYGComplexe.SharedFile("shared", "sh_config_custom.lua")
LYGComplexe.SharedFile("shared", "sh_config_props.lua")
LYGComplexe.SharedFile("shared", "sh_config_meth.lua")
LYGComplexe.SharedFile("shared", "sh_config_shop.lua")
LYGComplexe.SharedFile("shared", "sh_config_robbery.lua")
LYGComplexe.SharedFile("shared", "sh_config_jewelry.lua")
LYGComplexe.SharedFile("shared", "sh_config_petroleum.lua")

LYGComplexe.ServerFile("server", "sv_functions.lua")
LYGComplexe.ServerFile("server", "sv_net.lua")
LYGComplexe.ServerFile("server/modules/complexe_instance", "sv_instance.lua")
LYGComplexe.ServerFile("server/modules/complexe_management", "sv_gestion.lua")
LYGComplexe.ServerFile("server/modules/complexe_meth", "sv_core.lua")
LYGComplexe.ServerFile("server/modules/complexe_team", "sv_core.lua")
LYGComplexe.ServerFile("server/modules/complexe_quest", "sv_core.lua")
LYGComplexe.ServerFile("server/modules/complexe_robbery", "sv_robbery.lua")
LYGComplexe.ServerFile("server/modules/complexe_jewelry", "sv_jewelry.lua")
LYGComplexe.ServerFile("server/modules/complexe_petroleum", "sv_petroleum.lua")


LYGComplexe.ClientFile("client", "cl_functions.lua")
LYGComplexe.ClientFile("client/modules/complexe_cars", "cl_car_stand.lua")
LYGComplexe.ClientFile("client/modules/complexe_cars", "cl_cars.lua")
LYGComplexe.ClientFile("client/modules/complexe_custom", "cl_custom_light.lua")
LYGComplexe.ClientFile("client/modules/complexe_instance", "cl_instance.lua")
LYGComplexe.ClientFile("client/modules/complexe_instance", "cl_loading.lua")
LYGComplexe.ClientFile("client/modules/complexe_instance", "cl_info.lua")
LYGComplexe.ClientFile("client/modules/complexe_management", "cl_management.lua")
LYGComplexe.ClientFile("client/modules/complexe_npc_buy", "cl_seller.lua")
LYGComplexe.ClientFile("client/modules/complexe_shop", "cl_shop.lua")
LYGComplexe.ClientFile("client/modules/complexe_meth", "cl_npc.lua")
LYGComplexe.ClientFile("client/modules/complexe_meth", "cl_mission.lua")
LYGComplexe.ClientFile("client/modules/complexe_quest", "cl_core.lua")
LYGComplexe.ClientFile("client/modules/complexe_robbery", "cl_robbery.lua")
LYGComplexe.ClientFile("client/modules/complexe_jewelry", "cl_jewelry.lua")
LYGComplexe.ClientFile("client/modules/complexe_satellite", "cl_satellite.lua")
LYGComplexe.ClientFile("client/modules/complexe_petroleum", "cl_petroleum.lua")



LYGComplexe.ClientFile("client/utils", "cl_zone.lua")

if SERVER then
	print("----------------------------------------------------------------")
	print("[LYGComplexe] Load on SERVER.")
	print("----------------------------------------------------------------")

else
	print("----------------------------------------------------------------")
	print("[LYGComplexe] Load on CLIENT.")
	print("----------------------------------------------------------------")
end

