--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_f4/lua/autorun/load_ep_f4___.lua
	trace: [C]
]]

EPF4 = EPF4 or {}

function EPF4.ClientFile(folder, file)
	if SERVER then
		AddCSLuaFile("ep_f4/"..folder .. "/" .. file)
	else
		include("ep_f4/"..folder .. "/" .. file)
	end
end

function EPF4.SharedFile(folder, file)
	if SERVER then
		AddCSLuaFile("ep_f4/"..folder .. "/" .. file)
	end
	include("ep_f4/"..folder .. "/" .. file)
end

function EPF4.ServerFile(folder, file)
	if SERVER then
		local path = "ep_f4/" .. folder .. "/" .. file
		include(path)
	end
end

-------------------
--   Load Files  --
-------------------
hook.Add("LYGLoad:EndLoad", "EPF4:Load", function()

	EPF4.SharedFile("config", "config.lua")
	EPF4.ClientFile("core", "cl_main.lua")
	EPF4.ServerFile("core", "sv_net.lua")
	EPF4.ServerFile("core", "sv_main.lua")

	EPF4.ClientFile("modules/jobs", "cl_panel.lua")
	EPF4.ClientFile("modules/items", "cl_panel.lua")
	EPF4.ClientFile("modules/cmd", "cl_panel.lua")
	EPF4.ClientFile("modules/calendar", "cl_panel.lua")
end)
	-- EPF4.SharedFile("config", "config.lua")
	-- EPF4.ClientFile("core", "cl_main.lua")
	-- EPF4.ServerFile("core", "sv_net.lua")
	-- EPF4.ServerFile("core", "sv_main.lua")

	-- EPF4.ClientFile("modules/jobs", "cl_panel.lua")
	-- EPF4.ClientFile("modules/items", "cl_panel.lua")
	-- EPF4.ClientFile("modules/cmd", "cl_panel.lua")
	-- EPF4.ClientFile("modules/calendar", "cl_panel.lua")

	
-- EPF4.SharedFile("config", "config.lua")
-- EPF4.SharedFile("config", "config_shop.lua")
-- EPF4.ClientFile("core", "cl_main.lua")
-- EPF4.ServerFile("core", "sv_net.lua")
-- EPF4.ServerFile("core", "sv_main.lua")

-- EPF4.ClientFile("modules/jobs", "cl_panel.lua")
-- EPF4.ClientFile("modules/items", "cl_panel.lua")
-- EPF4.ClientFile("modules/cmd", "cl_panel.lua")
-- EPF4.ClientFile("modules/calendar", "cl_panel.lua")
-- EPF4.ClientFile("modules/igshop", "cl_panel.lua")

if SERVER then
	print("----------------------------------------------------------------")
	print("[EPF4] Load on SERVER.")
	print("----------------------------------------------------------------")

else
	print("----------------------------------------------------------------")
	print("[EPF4] Load on CLIENT.")
	print("----------------------------------------------------------------")

end
