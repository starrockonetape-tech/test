--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_lib/lua/autorun/___loader_lyg_lib.lua
	trace: [C]
]]

LYGLIB = LYGLIB or {}
LYGLIB.Config = LYGLIB.Config or {}


function LYGLIB.ClientFile(folder, file)
    if SERVER then
        AddCSLuaFile("lyg_lib/"..folder .. "/" .. file)
    else
        include("lyg_lib/"..folder .. "/" .. file)
    end
end

function LYGLIB.SharedFile(folder, file)
    if SERVER then
        AddCSLuaFile("lyg_lib/"..folder .. "/" .. file)
    end
    include("lyg_lib/"..folder .. "/" .. file)
end

function LYGLIB.ServerFile(folder, file)
    if SERVER then
        local path = "lyg_lib/" .. folder .. "/" .. file
        include(path)
    end
end


-------------------
--   Load Files  --
-------------------

LYGLIB.ClientFile("client", "cl_responsive.lua")
LYGLIB.ClientFile("client", "cl_circle.lua")
LYGLIB.ClientFile("client", "cl_img.lua")
LYGLIB.ClientFile("client", "cl_core.lua")

------- ui -------
LYGLIB.ClientFile("client/ui", "cl_button.lua")
LYGLIB.ClientFile("client/ui", "cl_frame.lua")
LYGLIB.ClientFile("client/ui", "cl_textentry.lua")
LYGLIB.ClientFile("client/ui", "cl_slider.lua")
LYGLIB.ClientFile("client/ui", "cl_dropdown.lua")
LYGLIB.ClientFile("client/ui", "cl_colorpicker.lua")
LYGLIB.ClientFile("client/ui", "cl_progressbar.lua")
LYGLIB.ClientFile("client/lib", "cl_frame_3D2D.lua")
LYGLIB.ServerFile("server", "sv_embed.lua")

if SERVER then
    print("----------------------------------------------------------------")
    print("[LYGLIB] Load on SERVER.")
else
    print("----------------------------------------------------------------")
    print("[LYGLIB] Load on CLIENT.")
end

