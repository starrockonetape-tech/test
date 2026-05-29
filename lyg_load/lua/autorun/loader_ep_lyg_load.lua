--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_load/lua/autorun/loader_ep_lyg_load.lua
	trace: [C]
]]

LYGLoad = LYGLoad or {}
LYGLoad.Config = LYGLoad.Config or {}


function LYGLoad.ClientFile(folder, file)
    if SERVER then
        AddCSLuaFile("lyg_load/"..folder .. "/" .. file)
    else
        include("lyg_load/"..folder .. "/" .. file)
    end
end

function LYGLoad.SharedFile(folder, file)
    if SERVER then
        AddCSLuaFile("lyg_load/"..folder .. "/" .. file)
    end
    include("lyg_load/"..folder .. "/" .. file)
end

function LYGLoad.ServerFile(folder, file)
    if SERVER then
        local path = "lyg_load/" .. folder .. "/" .. file
        include(path)
    end
end


-------------------
--   Load Files  --
-------------------

LYGLoad.SharedFile("client", "cl_config.lua")
LYGLoad.ClientFile("client", "cl_load.lua")
LYGLoad.ServerFile("server", "sv_config.lua")
LYGLoad.ServerFile("server", "sv_function.lua")


if SERVER then
    print("----------------------------------------------------------------")
    print("[LYGLoad] Load on SERVER.")
else
    print("----------------------------------------------------------------")
    print("[LYGLoad] Load on CLIENT.")
end

