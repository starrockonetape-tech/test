--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_staff/lua/epstaff/modules/hud/cl_core.lua
	trace: addons/lyg_staff/lua/autorun/load_ep_staff.lua:7: in function 'ClientFile'
	addons/lyg_staff/lua/autorun/load_ep_staff.lua:62: in main chunk
]]

local ACCENT = EPLIB.Colors.Get("orange") or Color(235, 145, 50)
local BG_BOX = Color(35, 35, 40, 230)
local TEXT_PRIMARY = Color(235, 240, 245)
local TEXT_DIM = Color(160, 165, 175)
local HEALTH_COL = Color(231, 76, 60)
local ARMOR_COL = Color(52, 152, 219)
local SUSPECT_COL = Color(231, 76, 60, 200)

local function ssx(n) return (ss and ss(n)) or n end

local function getFont(sz, bold)
    if  EPLIB.Fonts and EPLIB.Fonts.Get then
        return EPLIB.Fonts.Get(sz or 7, "Gotham Bold")
    end
    return "DermaDefault"
end

local Rankstaff = table.Copy(LYGInfra.staffGroups)

local ephud = false

concommand.Add("staffhud", function()
    local ply = LocalPlayer()
    if ply:GetNWInt("StaffRank", 0) == 0 then return end
    ephud = not ephud
end)

hook.Add("PostPlayerDraw", "DrawPlayerNames", function(ply)
    if not ephud then return end
    if not IsValid(ply) then return end
    if ply == LocalPlayer() then return end
    if team.GetName(LocalPlayer():Team()) ~= "Staff" and LocalPlayer():GetNWInt("StaffRank", 0) < 9 then
        return
    end

    local distSqr = LocalPlayer():GetPos():DistToSqr(ply:GetPos())
    if distSqr > 1000000 then return end

    local pos = ply:GetPos() + ply:GetUp() * 90
    local ang = LocalPlayer():GetAngles()
    ang:RotateAroundAxis(ang:Forward(), 90)
    ang:RotateAroundAxis(ang:Right(), 90)

    local playerName = ply:GetName()
    local steamid = ply:SteamID64()
    local health = ply:Health()
    local armor = ply:Armor()
    local jobName = ply:getJobTable() and ply:getJobTable().name or team.GetName(ply:Team())
    local jobColor = ply:getJobTable() and ply:getJobTable().color or team.GetColor(ply:Team())
    local kills = ply:Frags()
    local deaths = ply:Deaths()

    local boxW = 380
    local boxH = 140
    local rad = 8
    local pad = 12
    local lineH = 20

    cam.Start3D2D(pos, ang, 0.1)
        
        draw.RoundedBox(rad, -boxW / 2, -pad, boxW, boxH, BG_BOX)
        draw.RoundedBoxEx(rad, -boxW / 2, -pad, boxW, 4, jobColor, true, true, false, false)

        local y = 2
        surface.SetDrawColor(color_white)
        LYGLIB.DrawMaterial("people.png", -180, 0, 20, 20)
        draw.SimpleText(playerName, getFont(8), -150, y, TEXT_PRIMARY, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        
         
        draw.RoundedBox(4, 60, y, 120, 18, Color(jobColor.r, jobColor.g, jobColor.b, 40))
        draw.SimpleText(jobName, getFont(5), 120, y + 10, jobColor, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        
        y = y + lineH + 5

        surface.SetDrawColor(color_white)
        LYGLIB.DrawMaterial("link.png", -180, 23, 20, 20)

        draw.SimpleText(steamid, getFont(6), -150, y, TEXT_PRIMARY, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        y = y + lineH

        
        local barW = boxW - pad * 8
        local barH = 14
        local barX = -barW / 2

        surface.SetDrawColor(color_white)
        LYGLIB.DrawMaterial("heart.png", -180, y - 2, 20, 20)

        draw.RoundedBox(3, barX, y, barW, barH, Color(50, 50, 55))
        draw.RoundedBox(3, barX, y, barW * math.Clamp(health / 100, 0, 1), barH, HEALTH_COL)
       
        y = y + barH + 12

        -- Armor bar with icon
        surface.SetDrawColor(color_white)
        LYGLIB.DrawMaterial("shield.png", -180, y - 2, 20, 20)

        draw.RoundedBox(3, barX, y, barW, barH, Color(50, 50, 55))
        draw.RoundedBox(3, barX, y, barW * math.Clamp(armor / 150, 0, 1), barH, ARMOR_COL)
        y = y + barH + 15

        

        surface.SetDrawColor(HEALTH_COL)
        LYGLIB.DrawMaterial("water-sharp.png", -180, y - 2, 20, 20)

        draw.SimpleText(kills, getFont(8), -150, y, TEXT_PRIMARY, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        surface.SetDrawColor(ARMOR_COL)
        LYGLIB.DrawMaterial("skull.png", -120, y - 2, 20, 20)
        draw.SimpleText(deaths, getFont(8), -90, y, TEXT_PRIMARY, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)


        
        if kills > 10 then
            draw.RoundedBox(6, -80, -pad - 24, 160, 20, SUSPECT_COL)
            draw.SimpleText("SUSPICION FREEKILL", getFont(5, true), 0, -pad - 14, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
    cam.End3D2D()
end)