--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_mining/lua/autorun/loader_ep_lyg_mining.lua
	trace: [C]
]]

EPMining = EPMining or {}


function EPMining.ClientFile(folder, file)
    if SERVER then
        AddCSLuaFile("ep_mining/"..folder .. "/" .. file)
    else
        include("ep_mining/"..folder .. "/" .. file)
    end
end

function EPMining.SharedFile(folder, file)
    if SERVER then
        AddCSLuaFile("ep_mining/"..folder .. "/" .. file)
    end
    include("ep_mining/"..folder .. "/" .. file)
end

function EPMining.ServerFile(folder, file)
    if SERVER then
        local path = "ep_mining/" .. folder .. "/" .. file
        include(path)
    end
end

-------------------
--   Load Files  --
-------------------
EPMining.SharedFile("languages", "sh_lang.lua")
EPMining.SharedFile("shared", "sh_functions.lua")
EPMining.SharedFile("shared", "sh_config.lua")

EPMining.ServerFile("server", "sv_functions.lua")
EPMining.ServerFile("server", "sv_hook.lua")
EPMining.ServerFile("server", "sv_nets.lua")

EPMining.ClientFile("client", "cl_hook.lua")
EPMining.ClientFile("client", "cl_functions.lua")
EPMining.ClientFile("client", "cl_net.lua")
EPMining.ClientFile("client", "cl_notification.lua")

EPMining.ClientFile("client/menu", "cl_dashboard.lua")
EPMining.ClientFile("client/menu", "cl_inventory.lua")








if SERVER then
    print("----------------------------------------------------------------")
    print("[EPMining] Load on SERVER.")
    print("----------------------------------------------------------------")
else
    print("----------------------------------------------------------------")
    print("[EPMining] Load on CLIENT.")
    print("----------------------------------------------------------------")
end

