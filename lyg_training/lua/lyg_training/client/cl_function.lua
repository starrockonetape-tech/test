--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_training/lua/lyg_training/client/cl_function.lua
	trace: addons/lyg_training/lua/autorun/loader_ep_lyg_training.lua:33: in function 'loadFiles'
	addons/lyg_training/lua/autorun/loader_ep_lyg_training.lua:45: in main chunk
]]

local npc, wall, text
local ply = LocalPlayer()

local function removeEntity(entity)
    if IsValid(entity) then
        entity:Remove()
        return nil
    end
    return entity
end

local function SetPropOpacity(prop, opacity)
    if not IsValid(prop) then return end
    local color = prop:GetColor()
    color.a = math.Clamp(opacity, 0, 255)
    prop:SetColor(color)
end

local function createClientProp(model, pos, ang, material, color)
    local prop = ents.CreateClientProp(model)
    if IsValid(prop) then
        prop:SetPos(pos)
        prop:SetAngles(ang)
        prop:Spawn()
        prop:SetMoveType(MOVETYPE_NONE)
        if material then
            prop:SetMaterial(material)
        end
        if color then
            prop:SetColor(Color(255, 255, 255, 0))
            SetPropOpacity(prop, 128)
        end
    end
    return prop
end



net.Receive("LYGTraining:StartShooterGame", function()
    local pos = net.ReadVector()
    
    wall = removeEntity(wall)
    npc = removeEntity(npc)
    npc = createClientProp("models/vonberruf/gendarmette.mdl", LYGTraining.PosTrainingProps + Vector(430, -290, 0), Angle(0, 40, 0))
    
    if IsValid(npc) then
        npc:ResetSequence(npc:LookupSequence("death_04"))

        timer.Simple(0.2, function()
            if IsValid(npc) then
                npc.DisplayText = true
                text = "Salut !"
            end
        end)

        timer.Simple(2, function()
            if IsValid(npc) then
                npc:SetSequence(npc:LookupSequence("pose_standing_01"))
                text = "Tire sur la boule rouge !"
            end
        end)

        timer.Simple(6, function()
            npc = removeEntity(npc)
        end)
    end

    wall = createClientProp("models/hunter/plates/plate5x8.mdl", LYGTraining.PosTrainingProps + Vector(-500, -170, 70), Angle(90, 0, 0), "models/props_wasteland/wood_fence01a", Color(238,0,0))

    hook.Add("Think", "LYGTraining:CheckPos", function()
        if IsValid(wall) and LocalPlayer():GetPos():Distance(pos) > 100 then
            wall = removeEntity(wall)
            hook.Remove("Think", "LYGTraining:CheckPos")
            
            net.Start("LYGTraining:Actions")
            net.WriteUInt(1,6)
            net.SendToServer()
        end
    end)
end)

hook.Add("PostDrawTranslucentRenderables", "LYGTraining:DrawText", function()
    if IsValid(npc) and npc.DisplayText then
        local ang = LocalPlayer():EyeAngles()
        ang:RotateAroundAxis(ang:Forward(), 90)
        ang:RotateAroundAxis(ang:Right(), 90)
        
        cam.Start3D2D(npc:GetPos() + Vector(0, 0, 90), ang, 0.25)
            draw.SimpleText(text, LYGUI.getFont(12), 0, 0, Color(255, 255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        cam.End3D2D()
    end
end)
