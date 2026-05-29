--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/lyg_complexe/client/modules/complexe_instance/cl_info.lua
	trace: addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:7: in function 'ClientFile'
	addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:62: in main chunk
]]


local x, y = scaleSize(10), scaleSize(20)
local backgroundColor = Color(49, 49, 49, 246)
local patternColor = Color(247, 151, 41, 227)
local whiteColor = Color(255, 255, 255, 255)
local whiteColorFaded = Color(255, 255, 255, 169)
local boxColor1 = Color(87, 87, 87, 79)
local boxColor2 = Color(110, 110, 110, 133)
local boxColor3 = Color(236, 207, 75)
local boxColor4 = Color(75, 236, 129)
local boxColor5 = Color(112, 112, 112, 176)
local boxColor6 = Color(19, 19, 19, 131)

hook.Add("HUDPaint", "LYGComplexe", function()

    if LYGComplexe.inComplexe == true then
        local scrW, scrH = ScrW(), ScrH()
        local panelWidth, panelHeight = scaleSize(510), scaleSize(180)
        local xPos = scrW - panelWidth - scaleSize(30)
        local yPos = scrH - panelHeight - scaleSize(30)

        draw.RoundedBox(scaleSize(6), xPos, yPos, panelWidth, panelHeight, backgroundColor)
        EPLIB.UI.drawRoundedMaterial(xPos + scaleSize(20), yPos + scaleSize(20), scaleSize(64), scaleSize(64), scaleSize(8), EPLIB.Materials.Get("line_patern"), patternColor, scaleSize(64), scaleSize(64))
        surface.SetMaterial(EPLIB.Materials.Get("home"))
        surface.SetDrawColor(whiteColor)
        surface.DrawTexturedRect(xPos + scaleSize(27), yPos + scaleSize(27), scaleSize(50), scaleSize(50))
        draw.SimpleText("Complexe", EPLIB.Fonts.Get(9, "Gotham Bold", true), xPos + scaleSize(100), yPos + scaleSize(32), whiteColor, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        draw.SimpleText("Informations sur votre complexe", EPLIB.Fonts.Get(7, "Gotham Bold", true), xPos + scaleSize(100), yPos + scaleSize(60), whiteColorFaded, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

        draw.RoundedBox(scaleSize(6), xPos + scaleSize(20), yPos + scaleSize(100), scaleSize(230), scaleSize(50), boxColor1)
        draw.SimpleText("Matière première", EPLIB.Fonts.Get(7, "Gotham Bold", true), xPos + scaleSize(28), yPos + scaleSize(105), whiteColor, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        draw.RoundedBox(scaleSize(4), xPos + scaleSize(35), yPos + scaleSize(128), scaleSize(200), scaleSize(15), boxColor2)
        draw.RoundedBox(scaleSize(4), xPos + scaleSize(35), yPos + scaleSize(128), scaleSize(LYGComplexe:GetData("meth.rawmaterial")*2), scaleSize(15), boxColor3)

        draw.RoundedBox(scaleSize(6), xPos + scaleSize(260), yPos + scaleSize(100), scaleSize(230), scaleSize(50), boxColor1)
        draw.SimpleText("Production a vendre", EPLIB.Fonts.Get(7, "Gotham Bold", true), xPos + scaleSize(268), yPos + scaleSize(105), whiteColor, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        draw.RoundedBox(scaleSize(4), xPos + scaleSize(275), yPos + scaleSize(128), scaleSize(200), scaleSize(15), boxColor2)
        draw.RoundedBox(scaleSize(4), xPos + scaleSize(275), yPos + scaleSize(128), scaleSize(LYGComplexe:GetData("meth.production")*2), scaleSize(15), boxColor4)
        
        draw.RoundedBox(scaleSize(6), xPos + scaleSize(325), yPos + scaleSize(20), scaleSize(160), scaleSize(35), boxColor2)
        draw.SimpleText("Ressource : " .. LYGComplexe.pData.resource or 0, EPLIB.Fonts.Get(6, "Gotham Bold", true), xPos + scaleSize(403), yPos + scaleSize(37), whiteColor, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end




end)

local lastClickTime = 0
local clickCooldown = 0.5
local useKey = KEY_E

local buttons = {
    {
        pos = Vector(200, 1000, 0), 
        size = Vector(600, 90, 0), 
        color = Color(70, 70, 70), 
        hoverColor = Color(98, 238, 168), 
        text = "Lancer une mission", 
        hoverText = "15.000€ [E] pour lancé la mission", 
        onClick = function()
            net.Start("LYGComplexe:Complexe")
            net.WriteUInt(50, 6)
            net.WriteUInt(2, 2)
            net.SendToServer()
        end
    },
    {
        pos = Vector(200, 1250, 0), 
        size = Vector(600, 90, 0), 
        color = Color(70, 70, 70), 
        hoverColor = Color(120, 255, 120), 
        text = "Lancer une mission", 
        hoverText = "[E] pour lancé la mission", 
        onClick = function() 
            net.Start("LYGComplexe:Complexe")
            net.WriteUInt(50, 6)
            net.WriteUInt(1, 2)
            net.SendToServer()
        end
    }
}

hook.Add("PostDrawTranslucentRenderables", "DrawTextOnWall", function()
    if not LYGComplexe.inComplexe then return end
    local pos = Vector(-1000, 6880, 5098)
    local ang = Angle(0, 0, 90)
    local scale = 0.05

    local entPos = Vector(-1000, 6880, 5098)
    local entAng = Angle(0, 0, 90)

    local ply = LocalPlayer()
    if not IsValid(ply) then return end

    local distance = ply:GetPos():DistToSqr(entPos)
    if distance > 400000 then
        return
    end

    local shootPos = ply:GetShootPos()
    local aimVector = ply:GetAimVector()

    local pos = entPos
    local ang = entAng

    local intersectPos = util.IntersectRayWithPlane(shootPos, aimVector, pos, ang:Up())

    local scale = 0.05
    local cursorX, cursorY = -9999, -9999

    if intersectPos then
        local localHitPos = WorldToLocal(intersectPos, angle_zero, pos, ang)
        cursorX = localHitPos.x / scale
        cursorY = -localHitPos.y / scale
    end

    cam.Start3D2D(pos, ang, scale)
        draw.RoundedBox(6, 0, 0, 1000, 1500, Color(255, 123, 0))
        draw.RoundedBox(6, 0, 10, 1000, 1480, Color(48, 48, 48))
        EPLIB.UI.drawRoundedMaterial(35, 40, 150, 150, 6, EPLIB.Materials.Get("line_patern"), patternColor, 150, 150)
        surface.SetMaterial(EPLIB.Materials.Get("peoples"))
        surface.SetDrawColor(whiteColor)
        surface.DrawTexturedRect(40, 45, 140, 140)
        draw.SimpleText("Production de Meth", EPLIB.Fonts.Get(23), 220, 60, whiteColor, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        draw.SimpleText("informations sur votre production", EPLIB.Fonts.Get(15), 220, 120, Color(255,255,255,162), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

        draw.RoundedBox(6, 50, 300, 900, 200, Color(63, 62, 62))
        draw.RoundedBox(6, 100, 400, 800, 50, Color(36, 36, 36))
        draw.RoundedBox(6, 100, 400, LYGComplexe:GetData("meth.rawmaterial")*8, 50, boxColor3)
        draw.SimpleText("Matiere Première", EPLIB.Fonts.Get(20), 100, 320, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

        draw.RoundedBox(6, 50, 600, 900, 200, Color(63, 62, 62))
        draw.RoundedBox(6, 100, 700, 800, 50, Color(36, 36, 36))
        draw.RoundedBox(6, 100, 700, LYGComplexe:GetData("meth.production")*8, 50, boxColor4)
        draw.SimpleText("Production", EPLIB.Fonts.Get(20), 100, 620, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

        draw.RoundedBox(6, 50, 900, 900, 225, Color(63, 62, 62))
        draw.SimpleText("Récupérer de la Matière Première", EPLIB.Fonts.Get(20), 100, 920, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

        draw.RoundedBox(6, 50, 1150, 900, 225, Color(63, 62, 62))
        draw.SimpleText("Vendre votre production", EPLIB.Fonts.Get(20), 220, 1170, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

        for _, button in ipairs(buttons) do
            local isHovered = (cursorX >= button.pos.x and cursorX <= button.pos.x + button.size.x and cursorY >= button.pos.y and cursorY <= button.pos.y + button.size.y)
            draw.RoundedBox(8, button.pos.x, button.pos.y, button.size.x, button.size.y, isHovered and button.hoverColor or button.color)
            draw.SimpleText(isHovered and button.hoverText or button.text, EPLIB.Fonts.Get(15), button.pos.x + button.size.x / 2, button.pos.y + button.size.y / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            button.isHovered = isHovered
        end
    cam.End3D2D()

    if input.IsKeyDown(useKey) and CurTime() - lastClickTime > clickCooldown then
        for _, button in ipairs(buttons) do
            if button.isHovered then
                button.onClick()
                lastClickTime = CurTime()
                break
            end
        end
    end
end)
