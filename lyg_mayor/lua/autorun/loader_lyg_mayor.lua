--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_mayor/lua/autorun/loader_lyg_mayor.lua
	trace: [C]
]]

LYGLIB = LYGLIB or {}
LYGLIB.Config = LYGLIB.Config or {}


function LYGLIB.ClientFile(folder, file)
    if SERVER then
        AddCSLuaFile("lyg_mayor/"..folder .. "/" .. file)
    else
        include("lyg_mayor/"..folder .. "/" .. file)
    end
end

function LYGLIB.SharedFile(folder, file)
    if SERVER then
        AddCSLuaFile("lyg_mayor/"..folder .. "/" .. file)
    end
    include("lyg_mayor/"..folder .. "/" .. file)
end

function LYGLIB.ServerFile(folder, file)
    if SERVER then
        local path = "lyg_mayor/" .. folder .. "/" .. file
        include(path)
    end
end


-------------------
--   Load Files  --
-------------------
LYGLIB.ClientFile("client", "cl_core.lua")
LYGLIB.ServerFile("server", "sv_lottery.lua")
if SERVER then
    print("----------------------------------------------------------------")
    print("[LYGMAYOR] Load on SERVER.")
else
    print("----------------------------------------------------------------")
    print("[LYGMAYOR] Load on CLIENT.")
end

