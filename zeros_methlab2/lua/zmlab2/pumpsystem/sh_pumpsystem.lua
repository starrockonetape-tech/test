--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_methlab2/lua/zmlab2/pumpsystem/sh_pumpsystem.lua
	trace: addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:35: in function 'LoadFiles'
	addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:97: in function 'Initialize'
	addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:162: in function <addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:131>
]]

/*
    Addon id: a36a6eee-6041-4541-9849-360baff995a2
    Version: v1.4.1 (stable)
*/

zmlab2 = zmlab2 or {}
zmlab2.PumpSystem = zmlab2.PumpSystem or {}
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- de36fe693d6bc1cf2a6247f3b2c2da54a609f38a9d0a323873e3358c371907ee
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

// Returns the Pump Duration
function zmlab2.PumpSystem.GetTime(From,To)
    return 4
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 49e923253f59ad9641c34e820018c5fd8209f9b599ea5db1ac07d5683b99009e

// Returns if the From entity can give its liquid to the To Entity
function zmlab2.PumpSystem.AllowConnection(From_ent,To_ent)
    //zclib.Debug("zmlab2.PumpSystem.AllowConnection")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- ba7e3f5f309a94d6b94dbb069546a997f29393d5f6efcfc1acd3010dbcb7008b
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- ba7e3f5f309a94d6b94dbb069546a997f29393d5f6efcfc1acd3010dbcb7008b

    if To_ent.AllowConnection then
        return To_ent:AllowConnection(From_ent)
    else
        return false
    end
end
