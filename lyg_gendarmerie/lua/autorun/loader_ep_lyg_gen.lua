--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_gendarmerie/lua/autorun/loader_ep_lyg_gen.lua
	trace: [C]
]]

LYGGMEP = LYGGMEP or {}
function LYGGMEP.ClientFile(folder, file)
    if SERVER then
        AddCSLuaFile("lyg_gendarmerie/"..folder .. "/" .. file)
    else
        include("lyg_gendarmerie/"..folder .. "/" .. file)
    end
end

function LYGGMEP.SharedFile(folder, file)
    if SERVER then
        AddCSLuaFile("lyg_gendarmerie/"..folder .. "/" .. file)
    end
    include("lyg_gendarmerie/"..folder .. "/" .. file)
end

function LYGGMEP.ServerFile(folder, file)
    if SERVER then
        local path = "lyg_gendarmerie/" .. folder .. "/" .. file
        include(path)
    end
end


-------------------
--   Load Files  --
-------------------



LYGGMEP.SharedFile("config", "sh_config.lua")
LYGGMEP.SharedFile("config", "sh_config_stuff.lua")

LYGGMEP.ServerFile("core", "sv_data.lua")
LYGGMEP.ServerFile("core", "sv_core.lua")
LYGGMEP.ServerFile("core", "sv_nets.lua")

-- Modules
LYGGMEP.ServerFile("modules/doors", "sv_core.lua")
LYGGMEP.ServerFile("modules/skins", "sv_core.lua")
LYGGMEP.ClientFile("modules/chest", "cl_menu.lua")
LYGGMEP.ServerFile("modules/chest", "sv_core.lua")
LYGGMEP.ServerFile("modules/stuff", "sv_core.lua")
LYGGMEP.ClientFile("modules/finelist", "cl_menu.lua")
LYGGMEP.ServerFile("modules/finelist", "sv_core.lua")
LYGGMEP.ClientFile("modules/camera", "cl_menu.lua")
LYGGMEP.ServerFile("modules/camera", "sv_core.lua")
LYGGMEP.ServerFile("modules/cap", "sv_core.lua")

LYGGMEP.ServerFile("modules/team", "sv_core.lua")
LYGGMEP.ClientFile("modules/team", "cl_core.lua")
LYGGMEP.ClientFile("modules/team/menu", "cl_hud.lua")
LYGGMEP.ClientFile("modules/team/menu", "cl_team_menu.lua")


LYGGMEP.ServerFile("modules/call", "sv_core.lua")
LYGGMEP.ClientFile("modules/call", "cl_core.lua")




print("===================")
print("Gendarmerie EP")
print("===================")
