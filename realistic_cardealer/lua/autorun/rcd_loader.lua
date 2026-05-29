--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/realistic_cardealer/lua/autorun/rcd_loader.lua
	trace: [C]
]]

/*
    Addon id: 2b813340-177c-4a18-81fa-1b511607ebec
    Version: v1.8.3 (stable)
*/

local files, directories = file.Find("realistic_cardealer/languages/*", "LUA")
for k,v in ipairs(files) do
    include("realistic_cardealer/languages/"..v)
end

include("realistic_cardealer/sh_config.lua")
include("realistic_cardealer/sh_materials.lua")
include("realistic_cardealer/shared/sh_functions.lua")
include("realistic_cardealer/sh_advanced_config.lua")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 2a987c3ca5dbaf32b433ba980380741d2036ab94a1a7c490907192f1509f2029

if SERVER then
    AddCSLuaFile("realistic_cardealer/sh_config.lua")
    AddCSLuaFile("realistic_cardealer/sh_materials.lua")
    AddCSLuaFile("realistic_cardealer/shared/sh_functions.lua")
    AddCSLuaFile("realistic_cardealer/sh_advanced_config.lua")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- dc4da6e877a8d4a4f239de368fbb7fe244bd4ecdbb8992a371907630c4aa5838
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 72039690859a6bdd654927456608d795ae8509ac96316301230f38dc81aaf552
    
    for k,v in ipairs(files) do
        AddCSLuaFile("realistic_cardealer/languages/"..v)
    end
    
    include("realistic_cardealer/sv_sql.lua")
    include("realistic_cardealer/server/sv_core.lua")
    include("realistic_cardealer/server/sv_admin.lua")
    include("realistic_cardealer/server/sv_accident.lua")
    include("realistic_cardealer/server/sv_customization.lua")
    include("realistic_cardealer/server/sv_dealer.lua")
    include("realistic_cardealer/server/sv_job.lua")
    include("realistic_cardealer/server/sv_compatibilities.lua")
    include("realistic_cardealer/server/sv_hooks.lua")
    include("realistic_cardealer/server/sv_insurance.lua")
    include("realistic_cardealer/server/sv_nets.lua")

    AddCSLuaFile("realistic_cardealer/client/cl_fonts.lua")
    AddCSLuaFile("realistic_cardealer/client/cl_functions.lua")
    AddCSLuaFile("realistic_cardealer/client/cl_dealer.lua")
    AddCSLuaFile("realistic_cardealer/client/cl_admin.lua")
    AddCSLuaFile("realistic_cardealer/client/cl_notify.lua")
    AddCSLuaFile("realistic_cardealer/client/cl_speedometers.lua")
    AddCSLuaFile("realistic_cardealer/client/cl_job.lua")
    AddCSLuaFile("realistic_cardealer/client/cl_reseller.lua")
    AddCSLuaFile("realistic_cardealer/client/cl_3d2d_lib.lua")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 70305369d6987e849793f19c9eaa33b33accabcd215f4daeef8397ff44191353

    AddCSLuaFile("realistic_cardealer/vgui/cl_button.lua")
    AddCSLuaFile("realistic_cardealer/vgui/cl_toggle.lua")
    AddCSLuaFile("realistic_cardealer/vgui/cl_dmodel.lua")
    AddCSLuaFile("realistic_cardealer/vgui/cl_slider_button.lua")
    AddCSLuaFile("realistic_cardealer/vgui/cl_slider_vehc.lua")
    AddCSLuaFile("realistic_cardealer/vgui/cl_colormixer.lua")
    AddCSLuaFile("realistic_cardealer/vgui/cl_vehicle_button.lua")
    AddCSLuaFile("realistic_cardealer/vgui/cl_checkbox.lua")
    AddCSLuaFile("realistic_cardealer/vgui/cl_dscroll.lua")
    AddCSLuaFile("realistic_cardealer/vgui/cl_dtextentry.lua")
    AddCSLuaFile("realistic_cardealer/vgui/cl_dcombobox.lua")
    AddCSLuaFile("realistic_cardealer/vgui/cl_accordion.lua")
    AddCSLuaFile("realistic_cardealer/vgui/cl_slider.lua")
    AddCSLuaFile("realistic_cardealer/vgui/cl_circular_avatar.lua")
else
    include("realistic_cardealer/client/cl_fonts.lua")
    include("realistic_cardealer/client/cl_functions.lua")
    include("realistic_cardealer/client/cl_dealer.lua")
    include("realistic_cardealer/client/cl_admin.lua")
    include("realistic_cardealer/client/cl_notify.lua")
    include("realistic_cardealer/client/cl_speedometers.lua")
    include("realistic_cardealer/client/cl_job.lua")
    include("realistic_cardealer/client/cl_reseller.lua")
    include("realistic_cardealer/client/cl_3d2d_lib.lua")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- dc4da6e877a8d4a4f239de368fbb7fe244bd4ecdbb8992a371907630c4aa5838
    
    include("realistic_cardealer/vgui/cl_button.lua")
    include("realistic_cardealer/vgui/cl_toggle.lua")
    include("realistic_cardealer/vgui/cl_dmodel.lua")
    include("realistic_cardealer/vgui/cl_slider_button.lua")
    include("realistic_cardealer/vgui/cl_slider_vehc.lua")
    include("realistic_cardealer/vgui/cl_colormixer.lua")
    include("realistic_cardealer/vgui/cl_vehicle_button.lua")
    include("realistic_cardealer/vgui/cl_checkbox.lua")
    include("realistic_cardealer/vgui/cl_dscroll.lua")
    include("realistic_cardealer/vgui/cl_dtextentry.lua")
    include("realistic_cardealer/vgui/cl_dcombobox.lua")
    include("realistic_cardealer/vgui/cl_accordion.lua")
    include("realistic_cardealer/vgui/cl_slider.lua")
    include("realistic_cardealer/vgui/cl_circular_avatar.lua")
end
