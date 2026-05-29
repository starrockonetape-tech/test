--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_duplicator/lua/autorun/load_ep_duplicator.lua
	trace: [C]
]]

EPDup = EPDup or {}

-- Fonction responsive pour les interfaces
if CLIENT then
    function ss(size)
        return size * (ScrH() / 1080)
    end
end

local folderbase = "ep_duplicator"
function EPDup.ClientFile(folder, file)
	if SERVER then
		AddCSLuaFile(folderbase.."/"..folder .. "/" .. file)
	else
		include(folderbase.."/"..folder .. "/" .. file)
	end
end

function EPDup.SharedFile(folder, file)
	if SERVER then
		AddCSLuaFile(folderbase.."/"..folder .. "/" .. file)
	end
	include(folderbase.."/"..folder .. "/" .. file)
end

function EPDup.ServerFile(folder, file)
	if SERVER then
		local path = folderbase .. "/" .. folder .. "/" .. file
		include(path)
	end
end


EPDup.ServerFile("server", "sv_core.lua")
EPDup.SharedFile("shared", "sh_config.lua")
EPDup.ClientFile("client", "cl_core.lua")
EPDup.ClientFile("client", "cl_tool.lua")





if SERVER then
	print("----------------------------------------------------------------")
	print("[EPDup] Load on SERVER.")
	print("----------------------------------------------------------------")
else
	print("----------------------------------------------------------------")
	print("[EPDup] Load on CLIENT.")
	print("----------------------------------------------------------------")
end


