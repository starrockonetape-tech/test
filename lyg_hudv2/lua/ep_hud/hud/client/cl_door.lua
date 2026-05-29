--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_hudv2/lua/ep_hud/hud/client/cl_door.lua
	trace: addons/lyg_hudv2/lua/autorun/loader_ep_hud.lua:8: in function 'ClientFile'
	addons/lyg_hudv2/lua/autorun/loader_ep_hud.lua:37: in main chunk
]]

EP = EP or {}
EP.HudMenu = EP.HudMenu or {}
EP.HudMenu.color3 = Color(255, 255, 255)

function EP.HudMenu.SW(v)
    return (v / 1920) * ScrW()
end

function EP.HudMenu.SH(v)
    return (v / 1080) * ScrH()
end

function EP.HudMenu.GetValidString(input)
    return input or ""
end

local function GetDrawPosAng(door, isFront)
    local dimens = door:OBBMaxs() - door:OBBMins()
    local center = door:OBBCenter()
    local min, j
    for i = 1, 3 do
        if not min or dimens[i] <= min then
            j = i
            min = dimens[i]
        end
    end
    local norm = Vector()
    norm[j] = 1
    local lang = Angle(0, norm:Angle().y + 90, 90)
    local lpos = center + Vector(0, 0, 0) + lang:Up() * ((min / 2) - 0.1)
    local ang = door:LocalToWorldAngles(lang)
    local dot = ang:Up():Dot(LocalPlayer():GetShootPos() - door:WorldSpaceCenter())
    if not isFront then
        lang:RotateAroundAxis(lang:Right(), 180)
        lpos = center + Vector(0, 0, 0) + lang:Up() * ((min / 2) - 0.1)
        ang = door:LocalToWorldAngles(lang)
    end
    local pos = door:LocalToWorld(lpos)
    return pos, ang
end

function EP.HudMenu.DrawDoorInfo()
    local ply = LocalPlayer()
    local e = ply:GetEyeTrace().Entity
    if e:IsVehicle() then return end
    if IsValid(e) and e:isKeysOwnable() and e:GetPos():DistToSqr(ply:GetPos()) < 40000 then
        local d = {owner = e:getDoorOwner(), coOwners = e:getKeysCoOwners()}
        if IsValid(d.owner) then
            d.owner = string.upper(d.owner:getDarkRPVar("rpname"))
        else
            d.owner = "Achetable [F2]"
        end
        EP.HudMenu.RenderDoorText(e, d, true)
        EP.HudMenu.RenderDoorText(e, d, false)
    end
end

function EP.HudMenu.RenderDoorText(ent, data, b)
    local pos, ang = GetDrawPosAng(ent, b)
    cam.Start3D2D(pos, ang, 0.1)
        EP.HudMenu.DoorInfo(ent, data)
    cam.End3D2D()
end

function EP.HudMenu.DoorInfo(ent, data)
    local t = string.upper(EP.HudMenu.GetValidString(ent:getKeysTitle()))
    local o = not ent:getDoorData().nonOwnable
    if o then
        if t ~= "" and not ent:getKeysDoorGroup() then
            draw.SimpleText(EP.HudMenu.GetValidString(data.owner), EPLIB.Fonts.Get(13), 0, EP.HudMenu.SH(-170), EP.HudMenu.color3, TEXT_ALIGN_CENTER, 1)
            draw.SimpleText(EP.HudMenu.GetValidString(t), EPLIB.Fonts.Get(13), 0, EP.HudMenu.SH(-270), EP.HudMenu.color3, TEXT_ALIGN_CENTER, 1)
        elseif ent:getKeysDoorGroup() then
            draw.SimpleText(ent:getKeysDoorGroup(), EPLIB.Fonts.Get(13), 0, EP.HudMenu.SH(-175), EP.HudMenu.color3, TEXT_ALIGN_CENTER, 1)
        else
            draw.SimpleText(EP.HudMenu.GetValidString(data.owner), EPLIB.Fonts.Get(13), 0, EP.HudMenu.SH(-175), EP.HudMenu.color3, TEXT_ALIGN_CENTER, 1)
        end
        if data.coOwners then
            for i, c in pairs(data.coOwners) do
              
                local co = Player(i)
                if not IsValid(co) then continue end
                local y = i * (ent:GetClass() == "func_door" and 35 or 30) - 170
                draw.SimpleText(tostring(co:getDarkRPVar("rpname")), EPLIB.Fonts.Get(7), 0, EP.HudMenu.SH(y), EP.HudMenu.color3, TEXT_ALIGN_CENTER)
            end
        end
    end
end

hook.Add("PostDrawTranslucentRenderables", "EPHUD:HudMenuDoors", function()
    EP.HudMenu.DrawDoorInfo()
end)

function EP.HudMenu.DrawCarHUD(vehicle)
    local ply = LocalPlayer()
    
    if ply:InVehicle() then return end 

    draw.SimpleText("Propriétaire", EPLIB.Fonts.Get(12), ScrW() / 2, ScrH() / 2.5 - 38, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

    local owner = vehicle:getDoorOwner()
    
    if IsValid(owner) and owner:getDarkRPVar("rpname") then
        draw.SimpleText(owner:getDarkRPVar("rpname"), EPLIB.Fonts.Get(10), ScrW() / 2, ScrH() / 2.5, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    else
        draw.SimpleText("F2 pour acheter", EPLIB.Fonts.Get(10), ScrW() / 2, ScrH() / 2.5, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
end


hook.Add("HUDPaint", "EPHUD:CarHUD", function()
    local ply = LocalPlayer()
    local e = ply:GetEyeTrace().Entity

    if not IsValid(e) or e:GetPos():DistToSqr(ply:GetPos()) > 40000 then return end
    if e:IsVehicle() then
        EP.HudMenu.DrawCarHUD(e)
    end
end)