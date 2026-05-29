--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_methlab2/lua/zmlab2/pollutionsystem/sh_pollutionsystem.lua
	trace: addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:35: in function 'LoadFiles'
	addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:103: in function 'Initialize'
	addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:162: in function <addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:131>
]]

/*
    Addon id: a36a6eee-6041-4541-9849-360baff995a2
    Version: v1.4.1 (stable)
*/

zmlab2 = zmlab2 or {}
zmlab2.PollutionSystem = zmlab2.PollutionSystem or {}
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

zmlab2.PollutionSystem.PolutedAreas = zmlab2.PollutionSystem.PolutedAreas or {}

function zmlab2.PollutionSystem.GetSize()
    return 100
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

// Returns the Pump Duration
function zmlab2.PollutionSystem.GetPosition(raw_pos)
    local size = zmlab2.PollutionSystem.GetSize()
    return Vector(math.Round(zclib.util.SnapValue(size,raw_pos.x)),math.Round(zclib.util.SnapValue(size,raw_pos.y)),math.Round(zclib.util.SnapValue(size,raw_pos.z)))
end

function zmlab2.PollutionSystem.FindNearest(pos,dist)
    local id
    if zmlab2.PollutionSystem.PolutedAreas and #zmlab2.PollutionSystem.PolutedAreas > 0 then
        for k,v in pairs(zmlab2.PollutionSystem.PolutedAreas) do
            if v == nil then continue end
            if v.pos == nil then continue end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 66bb3c50f04e66f4742d40f853d8c1a1ea6d03f6af1097f48fd69172f40c300e

            //debugoverlay.Sphere(v.pos,10,1,Color( 255, 255, 255 ,50),true)

            if zclib.util.InDistance(v.pos, pos, dist) then
                //debugoverlay.Sphere(v.pos,25,1,Color( 0, 255, 0 ,50),true)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- de36fe693d6bc1cf2a6247f3b2c2da54a609f38a9d0a323873e3358c371907ee

                id = k
                break
            end
        end
    end
    return id
end
