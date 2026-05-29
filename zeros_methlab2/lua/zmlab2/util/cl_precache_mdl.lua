--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_methlab2/lua/zmlab2/util/cl_precache_mdl.lua
	trace: addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:47: in function 'LoadFiles'
	addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:88: in function 'Initialize'
	addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:162: in function <addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:131>
]]

/*
    Addon id: a36a6eee-6041-4541-9849-360baff995a2
    Version: v1.4.1 (stable)
*/

if SERVER then return end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- cefe21caade65f1c45fc908ed5197b9ddd05639f38d53489f61b7da0be6c911a

timer.Simple(2,function()
    for k,v in pairs(zmlab2.config.Equipment.List) do zclib.CacheModel(v.model) end
    for k,v in pairs(zmlab2.config.Tent) do zclib.CacheModel(v.model) end
    zclib.CacheModel("models/zerochain/props_methlab/zmlab2_pipe_vent.mdl")
    zclib.CacheModel("models/zerochain/props_methlab/zmlab2_crate.mdl")
    zclib.CacheModel("models/hunter/misc/sphere025x025.mdl")
end)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- cefe21caade65f1c45fc908ed5197b9ddd05639f38d53489f61b7da0be6c911a
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 49e923253f59ad9641c34e820018c5fd8209f9b599ea5db1ac07d5683b99009e
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 66bb3c50f04e66f4742d40f853d8c1a1ea6d03f6af1097f48fd69172f40c300e
