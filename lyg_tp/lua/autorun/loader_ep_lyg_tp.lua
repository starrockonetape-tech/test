--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_tp/lua/autorun/loader_ep_lyg_tp.lua
	trace: [C]
]]

LYGTP = LYGTP or {}


function LYGTP.ClientFile(folder, file)
    if SERVER then
        AddCSLuaFile("lyg_tp/"..folder .. "/" .. file)
    else
        include("lyg_tp/"..folder .. "/" .. file)
    end
end

function LYGTP.SharedFile(folder, file)
    if SERVER then
        AddCSLuaFile("lyg_tp/"..folder .. "/" .. file)
    end
    include("lyg_tp/"..folder .. "/" .. file)
end

function LYGTP.ServerFile(folder, file)
    if SERVER then
        local path = "lyg_tp/" .. folder .. "/" .. file
        include(path)
    end
end

LYGTP.ServerFile("server", "sv_function.lua")

