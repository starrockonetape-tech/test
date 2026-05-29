--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_automod/lua/autorun/loader_ep_lyg_automod.lua
	trace: [C]
]]

LYGAutoMod = LYGAutoMod or {}


function LYGAutoMod.ClientFile(folder, file)
    if SERVER then
        AddCSLuaFile("lyg_automod/"..folder .. "/" .. file)
    else
        include("lyg_automod/"..folder .. "/" .. file)
    end
end

function LYGAutoMod.SharedFile(folder, file)
    if SERVER then
        AddCSLuaFile("lyg_automod/"..folder .. "/" .. file)
    end
    include("lyg_automod/"..folder .. "/" .. file)
end

function LYGAutoMod.ServerFile(folder, file)
    if SERVER then
        local path = "lyg_automod/" .. folder .. "/" .. file
        include(path)
    end
end

LYGAutoMod.ClientFile("client","cl_customcheck.lua")
LYGAutoMod.ClientFile("client","cl_notif.lua")
LYGAutoMod.SharedFile("shared", "sh_config.lua")

