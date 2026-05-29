--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_goldwasher/lua/zgoldwash/map/cl_stonephys.lua
	trace: addons/zeros_goldwasher/lua/autorun/zgw_load.lua:48: in function 'LoadFiles'
	addons/zeros_goldwasher/lua/autorun/zgw_load.lua:74: in function 'Initialize'
	addons/zeros_goldwasher/lua/autorun/zgw_load.lua:125: in function <addons/zeros_goldwasher/lua/autorun/zgw_load.lua:95>
]]

/*
    Addon id: fc93877c-2829-457a-90c5-e9b83cb3a3e8
    Version: v1.1.5 (stable)
*/

if SERVER then return end
zgw = zgw or {}
zgw.GoldWasher = zgw.GoldWasher or {}
zgw.Shovel = zgw.Shovel or {}
zgw.StonePhys = zgw.StonePhys or {}

zgw.StoneObjects = zgw.StoneObjects or {}

// Creates a bunch of stones for the goldwasher action
function zgw.GoldWasher.CreateStones(GoldWasher)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

    /*
    local pos = GoldWasher:LocalToWorld(Vector(30, math.random(-5, 5), 28))
    if zclib.util.InDistance(LocalPlayer():GetPos(), pos, 1000) then
        zgw.StonePhys.Create(pos, GoldWasher:GetForward())
    end
    */

    local delay = 0
    for i = 1, math.random(1, 4) do
        timer.Simple(delay, function()
            if not IsValid(GoldWasher) then return end
            local pos = GoldWasher:LocalToWorld(Vector(30, math.random(-5, 5), 30))

            if zclib.util.InDistance(LocalPlayer():GetPos(), pos, 1000) then
                zgw.StonePhys.Create(pos, GoldWasher:GetForward())
            end
        end)

        delay = delay + 0.15
    end
end

// Creates a bunch of stones for the shovel action
function zgw.Shovel.CreateStones(pos)
    if zclib.util.InDistance(LocalPlayer():GetPos(), pos, 1000) then
        for i = 1, math.random(1, 6) do
            zgw.StonePhys.Create(pos, Angle(math.Rand(0, 360), math.Rand(0, 360), math.Rand(0, 360)):Forward() * 2)
        end
    end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 5fe487fb9242d8a4bfe4f2ad5f94c9c56743e3fe3d6b5657e9bee3dfa78c803e


function zgw.StonePhys.Create(pos, fDir)
    local ent = ents.CreateClientProp(zclib.CacheModel("models/zerochain/props_goldwash/zgw_dirtjunk.mdl"))
    ent:SetPos(pos)
    ent:SetAngles(Angle(math.Rand(0, 360), math.Rand(0, 360), math.Rand(0, 360)))
    ent:SetMaterial("zerochain/props_goldwash/zgw_stone")
    ent:SetModelScale(math.Rand(0.5,1))
    ent:Spawn()

    ent:PhysicsInit(SOLID_VPHYSICS)
    ent:SetCollisionGroup(COLLISION_GROUP_DEBRIS)
    ent:SetMoveType(MOVETYPE_VPHYSICS)
    ent:SetRenderMode(RENDERMODE_NORMAL)

    local phys = ent:GetPhysicsObject()
    if IsValid(phys) then
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

        phys:SetMass(1)
        phys:Wake()
        phys:EnableMotion(true)
        phys:SetDragCoefficient( 200 )

        local tickrate = 66.6 * engine.TickInterval()
        tickrate = tickrate * 64
        tickrate = math.Clamp(tickrate, 15, 64)

        local f_dir = fDir * tickrate
        phys:ApplyForceCenter(phys:GetMass() * f_dir)
    end

    table.insert(zgw.StoneObjects, {
        ent = ent,
        explodetime = CurTime() + math.Rand(0.5,5),
        exploded = false
    })
end

function zgw.StonePhys.PhysicsHandler()
    if table.Count(zgw.StoneObjects) > 0 then
        local ply = LocalPlayer()

        for k, v in pairs(zgw.StoneObjects) do
            if IsValid(v.ent) then

                local phys = v.ent:GetPhysicsObject()
                if IsValid(phys) and phys:IsMotionEnabled() == true then
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- b7ef7eb9f43b248071d1526b297611893613fab832ee148f25ac2c954adb953a

                    local vel = phys:GetVelocity()
                    if vel and vel:Length() < 3 then
                        phys:EnableMotion(false)
                    end
                end

                if not zclib.util.InDistance(ply:GetPos(), v.ent:GetPos(),1000) or v.exploded then

                    if IsValid(v.ent) then
                        SafeRemoveEntity(v.ent)
                    end

                    table.remove(zgw.StoneObjects, k)
                elseif (CurTime() >= v.explodetime and v.exploded == false) then
                    v.exploded = true
                end
            end
        end
    end
end

zclib.Hook.Add("Think", "StonePhys", zgw.StonePhys.PhysicsHandler)
