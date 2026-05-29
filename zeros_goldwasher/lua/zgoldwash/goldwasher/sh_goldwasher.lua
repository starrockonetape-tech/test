--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_goldwasher/lua/zgoldwash/goldwasher/sh_goldwasher.lua
	trace: addons/zeros_goldwasher/lua/autorun/zgw_load.lua:34: in function 'LoadFiles'
	addons/zeros_goldwasher/lua/autorun/zgw_load.lua:81: in function 'Initialize'
	addons/zeros_goldwasher/lua/autorun/zgw_load.lua:125: in function <addons/zeros_goldwasher/lua/autorun/zgw_load.lua:95>
]]

/*
    Addon id: fc93877c-2829-457a-90c5-e9b83cb3a3e8
    Version: v1.1.5 (stable)
*/

zgw = zgw or {}
zgw.GoldWasher = zgw.GoldWasher or {}


/*

    This system will create the dirt junks which move over the rubber mats and dissolve

*/

function zgw.GoldWasher.GetTravelTime(pos01,pos2)
    local time = pos01:Distance(pos2)

    time = time / 25

    // Gets the speed
    local Speed = 1

    // Apply speed according to GoldWasher upgrade
    time = time / Speed

    return time
end

if SERVER then
    // Create a client Unit model on client which moves with the specified item id to the destination
    util.AddNetworkString("zgw_GoldWasher_task")
    function zgw.GoldWasher.CreateVisual(GoldWasher,start_Pos,end_Pos)
        net.Start("zgw_GoldWasher_task")
        net.WriteEntity(GoldWasher) // Entity
        net.WriteVector(start_Pos) // Start Pos
        net.WriteVector(end_Pos) // End Pos
        net.SendPVS(GoldWasher:GetPos())
    end

    util.AddNetworkString("zgw_GoldWasher_Notify")
    function zgw.GoldWasher.CreateNotify(GoldWasher,pos,amount)
        net.Start("zgw_GoldWasher_Notify")
        net.WriteVector(pos) // Start Pos
        net.WriteInt(amount,16) // End Pos
        net.SendPVS(GoldWasher:GetPos())
    end
end


if CLIENT then

    zgw.GoldWasherTasks = zgw.GoldWasherTasks or {}

    net.Receive("zgw_GoldWasher_task", function(len)
        local ent = net.ReadEntity()
        local spos = net.ReadVector()
        local epos = net.ReadVector()

        if spos and epos and IsValid(ent) then
            zgw.GoldWasher.AddTask(ent,spos,epos)
        end
    end)

    function zgw.GoldWasher.AddTask(GoldWasher,start_pos,end_pos)
        local TimeToTarget = zgw.GoldWasher.GetTravelTime(GoldWasher:LocalToWorld(start_pos),GoldWasher:LocalToWorld(end_pos))

        local numID = start_pos:Length() + GoldWasher:EntIndex() + math.Round(CurTime()) + math.random(9999) + math.random(9999)

        local data = {
            // The Clientmodel, needs to be created if not valid yet
            Junk_ent = nil,

            // When did the zgw_Unit_move net message got received?
            start_time = CurTime(),
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

            // How long will the drone fly
            travel_time = TimeToTarget,

            // Where does the Unit spawn from
            start_pos = start_pos,

            // Where should the Unit fly to
            end_pos = end_pos,

            // Converted TaskID
            task_num = numID,

            GoldWasher = GoldWasher,
        }


        // Create a client phys stone
        if math.random(10) > 5 then
            zgw.GoldWasher.CreateStones(GoldWasher)
        end

        table.insert(zgw.GoldWasherTasks,data)
    end

    local function CreateClientModel(model,pos,scale)
        local ent = ents.CreateClientProp()
        ent:SetPos(pos)
        ent:SetModel(zclib.CacheModel(model))
        ent:SetAngles(Angle(0, 0, 0))
        ent:SetNoDraw(true)
        ent:Spawn()
        ent:Activate()
        ent:SetModelScale(scale)
        return ent
    end

    // Handels the Unit movement
    function zgw.GoldWasher.UnitLogic(data)
        if data.start_pos == nil then return end
        if data.end_pos == nil then return end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 39350e8cd2ff69783bd74a83de8053cb76fb3be04aefe386381d80776547757a


        if IsValid(data.Junk_ent) then

            local dest_time = data.start_time + data.travel_time

            local time_dif = math.Clamp(dest_time - CurTime(),0,100)

            local fract = math.Clamp((1 / data.travel_time) * time_dif, 0, 1)
            fract = 1 - fract

            local startPos, endPos = data.GoldWasher:LocalToWorld(data.start_pos), data.GoldWasher:LocalToWorld(data.end_pos)

            local _pos = LerpVector(fract, startPos,endPos)

            // Look where you going
            local flyDir = data.Junk_ent:GetPos() - _pos
            flyDir = flyDir:Angle()
            flyDir:RotateAroundAxis(flyDir:Up(),180)
            local rot = (math.Round(CurTime() % 360,2) * 200) + data.task_num
            data.Junk_ent:SetAngles(Angle(rot,flyDir.y,rot))


            local scale = data.Junk_ent.DefaultScale
            scale = data.Junk_ent.DefaultScale - (scale / 1) * fract
            data.Junk_ent:SetModelScale(0.25 + scale)

            data.Junk_ent:SetPos(_pos)

            data.Junk_ent:SetNoDraw(false)
        else

            data.Junk_ent = CreateClientModel("models/zerochain/props_goldwash/zgw_dirtjunk.mdl",data.GoldWasher:LocalToWorld(data.start_pos) ,0.5)

            // Scale model so they are allways the same scale no matter what
            local bound_min,bound_max = data.Junk_ent:GetModelBounds()
            local size = bound_max - bound_min
            size = size:Length()
            local scale = 7 / size

            scale = scale * math.Rand(0.9,1.2)

            data.Junk_ent.DefaultScale = scale
            data.Junk_ent:SetModelScale(data.Junk_ent.DefaultScale)

            data.Junk_ent.UnitID = math.random(9999)
        end
    end

    function zgw.GoldWasher.KillTask(id)
        local data = zgw.GoldWasherTasks[id]
        if data and IsValid(data.Junk_ent) then
            SafeRemoveEntity(data.Junk_ent)
        end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 4facbe9c2c330f6d4909153c5b13d5893553aa25685283361b572adeedc27bc2

        zgw.GoldWasherTasks[id] = nil
    end


    // Create / Move tasks which are close by, remove the ones the player cant see / out of distance
    zclib.Hook.Add("Think", "GoldWasher", function()
        for key, data in pairs(zgw.GoldWasherTasks) do

            if not IsValid(data.GoldWasher) then
                zgw.GoldWasher.KillTask(key)
                continue
            end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- d5a7cae7b897b1e9d0f3b6278267dcf9f15fb8cba7ce26619ff3d9508fdf84f3

            if data == nil then
                zgw.GoldWasher.KillTask(key)
                continue
            end
            if data.start_pos == nil then
                zgw.GoldWasher.KillTask(key)
                continue
            end

            if data.end_pos == nil then
                zgw.GoldWasher.KillTask(key)
                continue
            end

            if IsValid(data.Junk_ent) and zclib.util.InDistance(LocalPlayer():GetPos(), data.Junk_ent:GetPos(), 3000) == false then
                if IsValid(data.Junk_ent) then
                    SafeRemoveEntity(data.Junk_ent)
                end
                continue
            end

            if data and (data.start_time + data.travel_time) > CurTime() then
                zgw.GoldWasher.UnitLogic(data)
            else

                if IsValid(data.Junk_ent) then
                    SafeRemoveEntity(data.Junk_ent)
                end
                zgw.GoldWasher.KillTask(key)
            end
        end
    end)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 5fe487fb9242d8a4bfe4f2ad5f94c9c56743e3fe3d6b5657e9bee3dfa78c803e
