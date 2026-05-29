--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ep_jewelry/lua/autorun/load_ep_jewelry.lua
	trace: [C]
]]

EPJewelry = EPJewelry or {}


function EPJewelry.ClientFile(folder, file)
    if SERVER then
        AddCSLuaFile("ep_jewelry/"..folder .. "/" .. file)
    else
        include("ep_jewelry/"..folder .. "/" .. file)
    end
end

function EPJewelry.SharedFile(folder, file)
    if SERVER then
        AddCSLuaFile("ep_jewelry/"..folder .. "/" .. file)
    end
    include("ep_jewelry/"..folder .. "/" .. file)
end

function EPJewelry.ServerFile(folder, file)
    if SERVER then
        local path = "ep_jewelry/" .. folder .. "/" .. file
        include(path)
    end
end

-------------------
--   Load Files  --
-------------------
EPJewelry.SharedFile("shared", "sh_config.lua")
EPJewelry.SharedFile("languages", "sh_lang.lua")

EPJewelry.ServerFile("server", "sv_core.lua")
EPJewelry.ServerFile("server", "sv_bag.lua")

EPJewelry.ClientFile("client", "cl_core.lua")
EPJewelry.ClientFile("client", "cl_minigame.lua")
EPJewelry.ClientFile("client", "cl_bag.lua")




if SERVER then
    print("----------------------------------------------------------------")
    print("[EPJewelry] Load on SERVER.")
    print("----------------------------------------------------------------")
else
    print("----------------------------------------------------------------")
    print("[EPJewelry] Load on CLIENT.")
    print("----------------------------------------------------------------")
end


