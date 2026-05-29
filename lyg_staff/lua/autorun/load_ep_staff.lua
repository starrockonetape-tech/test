--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_staff/lua/autorun/load_ep_staff.lua
	trace: [C]
]]

EPStaff = EPStaff or {}

function EPStaff.ClientFile(folder, file)
	if SERVER then
		AddCSLuaFile("epstaff/"..folder .. "/" .. file)
	else
		include("epstaff/"..folder .. "/" .. file)
	end
end

function EPStaff.SharedFile(folder, file)
	if SERVER then
		AddCSLuaFile("epstaff/"..folder .. "/" .. file)
	end
	include("epstaff/"..folder .. "/" .. file)
end

function EPStaff.ServerFile(folder, file)
	if SERVER then
		local path = "epstaff/" .. folder .. "/" .. file
		include(path)
	end
end

-------------------
--   Load Files  --
-------------------
-- config
EPStaff.SharedFile("config", "config.lua")
EPStaff.ServerFile("core", "sv_core.lua")




EPStaff.ClientFile("modules/menu_admin", "main.lua")
EPStaff.ClientFile("modules/menu_admin/page", "adming.lua")
EPStaff.ClientFile("modules/menu_admin/page", "cmd.lua")
EPStaff.ClientFile("modules/menu_admin/page", "playerinfo.lua")
EPStaff.ClientFile("modules/menu_admin/page", "player.lua")
EPStaff.ClientFile("modules/menu_admin/page", "customization.lua")
EPStaff.ServerFile("modules/customization", "sv_customization.lua")

EPStaff.ClientFile("modules/jail", "cl_core.lua")

EPStaff.ClientFile("modules/ticket", "cl_core.lua")
EPStaff.ServerFile("modules/ticket", "sv_core.lua")

EPStaff.ClientFile("modules/camview", "cl_camview.lua")
EPStaff.ServerFile("modules/camview", "sv_camview.lua")

EPStaff.ClientFile("modules/seat", "cl_seat.lua")
EPStaff.ServerFile("modules/seat", "sv_seat.lua")
EPStaff.ClientFile("modules/seat", "cl_seat_config.lua")
EPStaff.ServerFile("modules/seat", "sv_seat_config.lua")

EPStaff.ClientFile("modules/records", "cl_records.lua")
EPStaff.ServerFile("modules/records", "sv_records.lua")

EPStaff.ClientFile("modules/oldlib", "cl_main.lua")
EPStaff.ServerFile("modules/oldlib", "sv_main.lua")

EPStaff.ClientFile("modules/hud", "cl_core.lua")

EPStaff.ClientFile("modules/adminchat", "cl_chat.lua")
EPStaff.ServerFile("modules/adminchat", "sv_core.lua")

EPStaff.ClientFile("modules/refund", "cl_refund.lua")
EPStaff.ServerFile("modules/refund", "sv_refund.lua")

EPStaff.ClientFile("modules/inventory", "cl_inventory.lua")
EPStaff.ServerFile("modules/inventory", "sv_inventory.lua")


-- EPStaff.ClientFile("modules/sit", "cl_core.lua")
-- EPStaff.ServerFile("modules/sit", "sv_core.lua")

if SERVER then
	print("----------------------------------------------------------------")
	print("[EPStaff] Load on SERVER.")
	print("----------------------------------------------------------------")

else
	print("----------------------------------------------------------------")
	print("[EPStaff] Load on CLIENT.")
	print("----------------------------------------------------------------")

end


