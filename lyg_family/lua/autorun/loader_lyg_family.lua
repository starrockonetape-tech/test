--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_family/lua/autorun/loader_lyg_family.lua
	trace: [C]
]]

LYGFM = LYGFM or {}
LYGFM.Config = LYGFM.Config or {}


function LYGFM.ClientFile(folder, file)
    if SERVER then
        AddCSLuaFile("lyg_family/"..folder .. "/" .. file)
    else
        include("lyg_family/"..folder .. "/" .. file)
    end
end

function LYGFM.SharedFile(folder, file)
    if SERVER then
        AddCSLuaFile("lyg_family/"..folder .. "/" .. file)
    end
    include("lyg_family/"..folder .. "/" .. file)
end

function LYGFM.ServerFile(folder, file)
    if SERVER then
        local path = "lyg_family/" .. folder .. "/" .. file
        include(path)
    end
end


-------------------
--   Load Files  --
-------------------


------- config -------
LYGFM.ClientFile("client", "cl_core.lua")
LYGFM.ClientFile("client/menu", "cl_core.lua")
-- LYGFM.ClientFile("client/ranking", "cl_ranking.lua")
LYGFM.ClientFile("client/menu", "cl_dashboard.lua")
LYGFM.ClientFile("client/menu", "cl_ranking.lua")
LYGFM.ClientFile("client/menu", "cl_bank.lua")
LYGFM.ClientFile("client/menu", "cl_logs.lua")
LYGFM.ClientFile("client/menu", "cl_war.lua")

LYGFM.SharedFile("shared", "sh_config.lua")
LYGFM.ServerFile("server", "sv_core.lua")


if SERVER then
    print("----------------------------------------------------------------")
    print("[LYGFM] Load on SERVER.")
else
    print("----------------------------------------------------------------")
    print("[LYGFM] Load on CLIENT.")
end
