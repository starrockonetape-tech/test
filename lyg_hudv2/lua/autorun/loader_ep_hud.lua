--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_hudv2/lua/autorun/loader_ep_hud.lua
	trace: [C]
]]

EP = EP or {}
EP.HudMenu = EP.HudMenu or {}

function EP.HudMenu.ClientFile(folder, file)
    if SERVER then
        AddCSLuaFile("ep_hud/"..folder .. "/" .. file)
    else
        include("ep_hud/"..folder .. "/" .. file)
    end
end


function EP.HudMenu.ServerFile(folder, file)
    if SERVER then
        local path = "ep_hud/" .. folder .. "/" .. file
        include(path)
    end
end


-------------------
--   Load Files  --
------------------- 
    EP.config = EPLIB.Datas.Get("LYG", "ConfigCustom") or {}
    EP.HudMenu.itemColors = EPLIB.Datas.Get("LYG", "Wepselector") or {}
    EP.configCrossHair = EPLIB.Datas.Get("LYG", "ConfigCustom_Crosshair") or {}
    EP.HudMenu.ClientFile("wepselector", "cl_wepselector.lua")
    EP.HudMenu.ClientFile("menu", "cl_escape.lua")
    EP.HudMenu.ClientFile("menu", "cl_custom.lua")

    EP.HudMenu.ClientFile("hud", "config.lua")
    EP.HudMenu.ClientFile("hud", "constants.lua")

    EP.HudMenu.ClientFile("hud/client", "cl_functions.lua")
    EP.HudMenu.ClientFile("hud/client", "cl_hooks.lua")
    EP.HudMenu.ClientFile("hud/client", "cl_retry.lua")
    EP.HudMenu.ClientFile("hud/client", "cl_door.lua")
    EP.HudMenu.ServerFile("hud/server", "sv_function.lua")

    if SERVER then
        print("----------------------------------------------------------------")
        print("[EP HudMenu] Load on SERVER.")
    else
        print("----------------------------------------------------------------")
        print("[EP HudMenu] Load on CLIENT.")
    end


