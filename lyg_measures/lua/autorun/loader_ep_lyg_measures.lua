--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_measures/lua/autorun/loader_ep_lyg_measures.lua
	trace: [C]
]]

LYGMeasures = LYGMeasures or {}


function LYGMeasures.ClientFile(folder, file)
    if SERVER then
        AddCSLuaFile("lyg_measures/"..folder .. "/" .. file)
    else
        include("lyg_measures/"..folder .. "/" .. file)
    end
end

function LYGMeasures.SharedFile(folder, file)
    if SERVER then
        AddCSLuaFile("lyg_measures/"..folder .. "/" .. file)
    end
    include("lyg_measures/"..folder .. "/" .. file)
end

function LYGMeasures.ServerFile(folder, file)
    if SERVER then
        local path = "lyg_measures/" .. folder .. "/" .. file
        include(path)
    end
end

LYGMeasures.ClientFile("client","cl_core.lua")
LYGMeasures.SharedFile("shared", "sh_config.lua")
LYGMeasures.ServerFile("server", "sv_core.lua")

