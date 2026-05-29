--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_printer/lua/autorun/ep_printer_loader.lua
	trace: [C]
]]

EPPrinter = EPPrinter or {}


function EPPrinter.ClientFile(folder, file)
    if SERVER then
        AddCSLuaFile("ep_printer/"..folder .. "/" .. file)
    else
        include("ep_printer/"..folder .. "/" .. file)
    end
end

function EPPrinter.SharedFile(folder, file)
    if SERVER then
        AddCSLuaFile("ep_printer/"..folder .. "/" .. file)
    end
    include("ep_printer/"..folder .. "/" .. file)
end

function EPPrinter.ServerFile(folder, file)
    if SERVER then
        local path = "ep_printer/" .. folder .. "/" .. file
        include(path)
    end
end

-------------------
--   Load Files  --
-------------------
EPPrinter.SharedFile("shared", "sh_config.lua")

EPPrinter.ServerFile("server", "sv_nets.lua")
EPPrinter.ServerFile("server", "sv_functions.lua")

EPPrinter.ClientFile("client", "cl_function.lua")
EPPrinter.ClientFile("client", "cl_admin.lua")



if SERVER then
    print("----------------------------------------------------------------")
    print("[EPPrinter] Load on SERVER.")
    print("----------------------------------------------------------------")
else
    print("----------------------------------------------------------------")
    print("[EPPrinter] Load on CLIENT.")
    print("----------------------------------------------------------------")
end

