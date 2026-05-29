--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_businessman/lua/autorun/ep_businessman_loader.lua
	trace: [C]
]]

EPBusiness = EPBusiness or {}


function EPBusiness.ClientFile(folder, file)
    if SERVER then
        AddCSLuaFile("ep_business/"..folder .. "/" .. file)
    else
        include("ep_business/"..folder .. "/" .. file)
    end
end

function EPBusiness.SharedFile(folder, file)
    if SERVER then
        AddCSLuaFile("ep_business/"..folder .. "/" .. file)
    end
    include("ep_business/"..folder .. "/" .. file)
end

function EPBusiness.ServerFile(folder, file)
    if SERVER then
        local path = "ep_business/" .. folder .. "/" .. file
        include(path)
    end
end

-------------------
--   Load Files  --
-------------------
EPBusiness.SharedFile("shared", "sh_config.lua")
EPBusiness.SharedFile("languages", "sh_lang.lua")

EPBusiness.ServerFile("server", "sv_function.lua")
EPBusiness.ServerFile("server", "sv_core.lua")

EPBusiness.ClientFile("client", "cl_function.lua")




if SERVER then
    print("----------------------------------------------------------------")
    print("[EPBusiness] Load on SERVER.")
    print("----------------------------------------------------------------")
else
    print("----------------------------------------------------------------")
    print("[EPBusiness] Load on CLIENT.")
    print("----------------------------------------------------------------")
end

