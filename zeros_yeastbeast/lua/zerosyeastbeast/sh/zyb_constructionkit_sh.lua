--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_yeastbeast/lua/zerosyeastbeast/sh/zyb_constructionkit_sh.lua
	trace: addons/zeros_yeastbeast/lua/autorun/zyb_load.lua:34: in function 'LoadFile'
	addons/zeros_yeastbeast/lua/autorun/zyb_load.lua:43: in function 'LoadAllFiles'
	addons/zeros_yeastbeast/lua/autorun/zyb_load.lua:61: in function 'Initialize'
	addons/zeros_yeastbeast/lua/autorun/zyb_load.lua:82: in function <addons/zeros_yeastbeast/lua/autorun/zyb_load.lua:81>
]]

/*
    Addon id: 8bd4ed2c-510f-4d53-987d-80e5314f63a3
    Version: 1.1.8 (stable)
*/

                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 2c549b4e0a8f1dbb5464ae023e438e41c4e3ac47b3a518b13542efae2cbae50f

zyb = zyb or {}
zyb.f = zyb.f or {}
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 80c85496b94ade228d7f4fe1ff854926b332c8f91b045e7029515f4760873b04

-- This checks if we are lookinga t a valid space for building a entity
function zyb.f.ConstructionKit_ValidPos(tr, ply, crate)
    local trEnt = tr.Entity
    local validpos = false
    local validang
    local ConstructionID = crate.ConstructionID

    if IsValid(crate) and zyb.f.InDistance(tr.HitPos, ply:GetPos(),  zyb.config.ConstructionKit.BuildDistance) and zyb.f.InDistance(tr.HitPos, crate:GetPos(),  zyb.config.ConstructionKit.BuildDistance)  then
        if IsValid(trEnt) and trEnt:GetClass() == "zyb_distillery" then
            local cooler = trEnt:GetCooler()
            local condenser = trEnt:GetCondenser()

            if ConstructionID == 2 and not IsValid(cooler) and not IsValid(condenser) then
                validpos = trEnt:GetPos() - trEnt:GetRight() * 69.5
                validang = trEnt:GetAngles()
            elseif ConstructionID == 1 and IsValid(cooler) and not IsValid(condenser) then
                validpos = cooler:GetPos() - cooler:GetRight() * 45
                validang = cooler:GetAngles()
            else
                validpos = false
            end
        else
            validpos = false
        end
    else
        validpos = false
    end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 80c85496b94ade228d7f4fe1ff854926b332c8f91b045e7029515f4760873b04
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

    return validpos,validang
end
