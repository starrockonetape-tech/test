--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_img/lua/autorun/loader_lyg_img.lua
	trace: [C]
]]

LYGLIB = LYGLIB or {}
LYGLIB.Config = LYGLIB.Config or {}


function LYGLIB.ClientFile(folder, file)
    if SERVER then
        AddCSLuaFile("lyg_img/"..folder .. "/" .. file)
    else
        include("lyg_img/"..folder .. "/" .. file)
    end
end

function LYGLIB.SharedFile(folder, file)
    if SERVER then
        AddCSLuaFile("lyg_img/"..folder .. "/" .. file)
    end
    include("lyg_img/"..folder .. "/" .. file)
end

function LYGLIB.ServerFile(folder, file)
    if SERVER then
        local path = "lyg_img/" .. folder .. "/" .. file
        include(path)
    end
end


-------------------
--   Load Files  --
-------------------
LYGLIB.ClientFile("client", "cl_core.lua")
LYGLIB.ServerFile("server", "sv_core.lua")
if SERVER then
    print("----------------------------------------------------------------")
    print("[LYGIMG] Load on SERVER.")
else
    print("----------------------------------------------------------------")
    print("[LYGIMG] Load on CLIENT.")
end

