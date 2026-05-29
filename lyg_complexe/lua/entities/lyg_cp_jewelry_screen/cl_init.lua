--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/entities/lyg_cp_jewelry_screen/cl_init.lua
	trace: [C]
]]

include("shared.lua")

-- ═══════════════════════════════════════════════════════════
-- JEWELRY HEIST SCREEN
-- ═══════════════════════════════════════════════════════════

local SLIDES = {
    { img = "ring-cpj.png",      label = "BAGUE EN DIAMANT",   sub = "Bijouterie - Vitrine principale" },
    { img = "ruby-cpj.png",      label = "RUBIS",              sub = "Coffre-fort sécurisé" },
    { img = "or-cpj.png",        label = "COLLIERS EN OR",     sub = "Réserve - Accès restreint" },
}

local COLOR_BG         = Color(12, 12, 14)
local COLOR_OVERLAY    = Color(0, 0, 0, 120)
local COLOR_SCANLINE   = Color(0, 0, 0, 25)
local COLOR_PURPLE     = Color(140, 0, 255)
local COLOR_PURPLE_DIM = Color(140, 0, 255, 80)
local COLOR_ORANGE     = Color(255, 152, 0)
local COLOR_RED        = Color(220, 40, 40)
local COLOR_GREEN      = Color(72, 223, 147)
local COLOR_WHITE      = Color(255, 255, 255)
local COLOR_WHITE_DIM  = Color(255, 255, 255, 140)
local COLOR_STATIC     = Color(255, 255, 255, 8)
local COLOR_HEADER_BG  = Color(0, 0, 0, 200)
local COLOR_BAR_BG     = Color(140, 0, 255, 15)
local COLOR_BTN_BG     = Color(140, 0, 255, 200)
local COLOR_BTN_HOVER  = Color(170, 40, 255, 230)

function ENT:Initialize()
    self.ScreenWidth  = 598
    self.ScreenHeight = 325
    self.ScreenOffset = Vector(1, -0.2, 33)
    self.ScreenAngle  = Angle(270, 0, 90)
    self.ScreenScale  = 0.02

    self.slideIndex     = 1
    self.nextSlideTime  = CurTime() + math.Rand(3, 6)
    self.slideAlpha     = 255
    self.targetAlpha    = 255
    self.glitching      = false
    self.glitchEnd      = 0
    self.glitchOffset   = 0
    self.staticIntensity = 0

    self.btnHover       = false
    self.btnAlpha       = 0
    self.lastClickTime  = 0
end

function ENT:Draw()
    self:DrawModel()

    local lp = LocalPlayer()
    if not IsValid(lp) then return end

    local distSqr = lp:GetPos():DistToSqr(self:GetPos())
    if distSqr > 1500 * 1500 then return end

    local pos = self:GetPos()
        + self:GetForward() * self.ScreenOffset.x
        + self:GetRight()   * self.ScreenOffset.y
        + self:GetUp()      * self.ScreenOffset.z

    local ang = self:GetAngles()
    ang:RotateAroundAxis(self:GetUp(),      self.ScreenAngle.y)
    ang:RotateAroundAxis(self:GetRight(),    self.ScreenAngle.p)
    ang:RotateAroundAxis(self:GetForward(),  self.ScreenAngle.r)

    -- Cursor via ray-plane intersection (same as mining)
    self.cursorX, self.cursorY = nil, nil
    self.isCursorOnBtn = false

    local shootPos = lp:GetShootPos()
    local aimVector = lp:GetAimVector()
    local planeNormal = ang:Up()
    local intersectPos = util.IntersectRayWithPlane(shootPos, aimVector, pos, planeNormal)

    if intersectPos and distSqr < 300 * 300 then
        local localHitPos = WorldToLocal(intersectPos, Angle(0, 0, 0), pos, ang)
        self.cursorX = localHitPos.x / self.ScreenScale
        self.cursorY = -localHitPos.y / self.ScreenScale
    end

    cam.Start3D2D(pos, ang, self.ScreenScale)
        -- Check if player has braquage upgrade (bit 128)
        if not LYGComplexe:HasUpgradeCl(128) then
            self:DrawLockedScreen()
        else
            self:DrawScreen()
        end
    cam.End3D2D()

    -- Client-side click via input
    if not LYGComplexe:HasUpgradeCl(128) then return end
    if self.isCursorOnBtn and lp:KeyDown(IN_USE) and (CurTime() - self.lastClickTime) > 2 then
        self.lastClickTime = CurTime()
        net.Start("LYGComplexe:ScreenUse")
        net.WriteEntity(self)
        net.SendToServer()
    end
end

function ENT:DrawLockedScreen()
    local scale = 10
    local w = self.ScreenWidth  * scale
    local h = self.ScreenHeight * scale
    local x0, y0 = -w / 2, -h / 2

    draw.RoundedBox(0, x0, y0, w, h, Color(12, 12, 14))

    -- Scanlines
    for ly = 0, h, 6 do
        surface.SetDrawColor(COLOR_SCANLINE)
        surface.DrawRect(x0, y0 + ly, w, 2)
    end

    -- Padlock icon
    local lockSize = 200
    local cx, cy = 0, y0 + h / 2 - 80

    -- Lock body
    draw.RoundedBox(24, cx - lockSize / 2, cy, lockSize, lockSize * 0.8, Color(80, 80, 90))
    draw.RoundedBox(20, cx - lockSize / 2 + 10, cy + 10, lockSize - 20, lockSize * 0.8 - 20, Color(60, 60, 70))

    -- Lock shackle
    local shW = lockSize * 0.5
    local shH = lockSize * 0.4
    local shThick = 20
    draw.RoundedBox(shThick, cx - shW / 2, cy - shH, shW, shH + 10, Color(100, 100, 110))
    draw.RoundedBox(shThick - 4, cx - shW / 2 + shThick, cy - shH + shThick, shW - shThick * 2, shH - shThick + 10, Color(12, 12, 14))

    -- Keyhole
    draw.RoundedBox(20, cx - 15, cy + lockSize * 0.25, 30, 30, Color(40, 40, 45))
    draw.RoundedBox(4, cx - 6, cy + lockSize * 0.25 + 28, 12, 30, Color(40, 40, 45))

    -- Lock text
    draw.SimpleText("MODULE VERROUILLÉ", EPLIB.Fonts.Get(28, "Gotham Bold", true), 0, cy + lockSize * 0.8 + 60, Color(220, 60, 60), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)

    local pulse = math.abs(math.sin(CurTime() * 2)) * 60 + 140
    draw.SimpleText("Vous devez avoir le module", EPLIB.Fonts.Get(18, "Gotham Bold", true), 0, cy + lockSize * 0.8 + 130, Color(180, 180, 180, pulse), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
    draw.SimpleText("de braquage", EPLIB.Fonts.Get(18, "Gotham Bold", true), 0, cy + lockSize * 0.8 + 185, Color(140, 0, 255, pulse), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
end

function ENT:DrawScreen()
    local scale = 10
    local w = self.ScreenWidth  * scale
    local h = self.ScreenHeight * scale
    local now = CurTime()
    local x0, y0 = -w / 2, -h / 2

    draw.RoundedBox(0, x0, y0, w, h, COLOR_BG)

    -- Slide transition avec glitch
    if now >= self.nextSlideTime and not self.glitching then
        self.glitching    = true
        self.glitchEnd    = now + math.Rand(0.3, 0.6)
        self.targetAlpha  = 0
        self.staticIntensity = 1
    end

    if self.glitching then
        self.glitchOffset = math.random(-20, 20)

        if now >= self.glitchEnd then
            self.glitching   = false
            self.glitchOffset = 0
            self.targetAlpha = 255

            local newIndex = math.random(1, #SLIDES)
            if newIndex == self.slideIndex and #SLIDES > 1 then
                newIndex = (newIndex % #SLIDES) + 1
            end
            self.slideIndex    = newIndex
            self.nextSlideTime = now + math.Rand(3, 7)
        end
    end

    self.slideAlpha      = Lerp(FrameTime() * 12, self.slideAlpha, self.targetAlpha)
    self.staticIntensity = Lerp(FrameTime() * 6, self.staticIntensity, self.glitching and 1 or 0)

    -- Image du slide
    local slide = SLIDES[self.slideIndex]
    if slide and slide.img then
        local imgPad = 60
        local imgX = x0 + imgPad + self.glitchOffset
        local imgY = y0 + imgPad
        local imgW = w - imgPad * 2
        local imgH = h - imgPad * 2

        local mat = LYGLIB.GetMaterial(slide.img)
        if mat then
            surface.SetMaterial(mat)
            surface.SetDrawColor(255, 255, 255, self.slideAlpha)
            surface.DrawTexturedRect(imgX, imgY, imgW, imgH)
        end
    end

    -- Overlay sombre
    draw.RoundedBox(0, x0, y0, w, h, COLOR_OVERLAY)

    -- Scanlines
    local lineSpacing = 6
    for ly = 0, h, lineSpacing do
        surface.SetDrawColor(COLOR_SCANLINE)
        surface.DrawRect(x0, y0 + ly, w, 2)
    end

    -- Static noise pendant le glitch
    if self.staticIntensity > 0.01 then
        local staticAlpha = math.floor(self.staticIntensity * 60)
        for _ = 1, math.floor(self.staticIntensity * 80) do
            local sx = x0 + math.random(0, w)
            local sy = y0 + math.random(0, h)
            local sw = math.random(4, 40)
            local sh = math.random(1, 3)
            surface.SetDrawColor(255, 255, 255, staticAlpha)
            surface.DrawRect(sx, sy, sw, sh)
        end
    end

    -- Header
    local headerH = 140
    draw.RoundedBox(0, x0, y0, w, headerH, COLOR_HEADER_BG)
    draw.RoundedBox(0, x0, y0 + headerH - 5, w, 5, COLOR_PURPLE)

    draw.SimpleText("BRAQUAGE BIJOUTERIE", EPLIB.Fonts.Get(22, "Gotham Bold", true), x0 + 60, y0 + headerH / 2, COLOR_PURPLE, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

    -- REC indicator
    local recAlpha = math.abs(math.sin(now * 3)) * 255
    draw.RoundedBox(14, x0 + w - 300, y0 + 60, 28, 28, Color(COLOR_RED.r, COLOR_RED.g, COLOR_RED.b, recAlpha))
    draw.SimpleText("REC", EPLIB.Fonts.Get(16, "Gotham Bold", true), x0 + w - 260, y0 + headerH / 2, Color(255, 255, 255, recAlpha), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

    -- Footer
    local footerH = 660
    local footerY = y0 + h - footerH
    draw.RoundedBox(0, x0, footerY, w, footerH, COLOR_HEADER_BG)
    draw.RoundedBox(0, x0, footerY, w, 5, COLOR_PURPLE)

    if slide then
        draw.SimpleText(slide.label or "", EPLIB.Fonts.Get(66, "Gotham Bold", true), x0 + 60, footerY + 75, COLOR_WHITE, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        draw.SimpleText(slide.sub or "", EPLIB.Fonts.Get(36, "Gotham Bold", true), x0 + 60, footerY + 195, COLOR_WHITE_DIM, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
    end

    -- Prix
    local cfg = LYGComplexe.Config.Jewelry
    local priceText = "Coût : " .. string.Comma(cfg.Price) .. "$"
    draw.SimpleText(priceText, EPLIB.Fonts.Get(36, "Gotham Bold", true), x0 + 60, footerY + 300, COLOR_ORANGE, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

    -- Minimum joueurs
    local minText = "Minimum " .. cfg.MinPlayers .. " joueurs requis"
    draw.SimpleText(minText, EPLIB.Fonts.Get(30, "Gotham Bold", true), x0 + 60, footerY + 390, COLOR_WHITE_DIM, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

    -- Bouton LANCER
    local btnW = 1500
    local btnH = 240
    local btnX = x0 + w - btnW - 60
    local btnY = footerY + footerH - btnH - 75

    local lp = LocalPlayer()
    local hasBags = IsValid(lp) and lp:GetEPLibNWVar("bags", 0) > 0

    local btnColor = hasBags and COLOR_GREEN or COLOR_BTN_BG
    local btnText = hasBags and "RAMENER LES SACS" or "LANCER LA MISSION"
    local pulseAlpha = math.abs(math.sin(now * 2)) * 40

    -- Hover detection
    local isHovering = false
    if self.cursorX and self.cursorY then
        isHovering = self.cursorX >= btnX and self.cursorX <= btnX + btnW
                 and self.cursorY >= btnY and self.cursorY <= btnY + btnH
    end
    self.isCursorOnBtn = isHovering
    self.btnAlpha = Lerp(FrameTime() * 10, self.btnAlpha or 0, isHovering and 1 or 0)

    local hoverBoost = self.btnAlpha * 60
    local finalColor = Color(
        math.min(255, btnColor.r + hoverBoost),
        math.min(255, btnColor.g + hoverBoost),
        math.min(255, btnColor.b + hoverBoost),
        math.min(255, btnColor.a + pulseAlpha + hoverBoost)
    )

    draw.RoundedBox(24, btnX, btnY, btnW, btnH, finalColor)
    draw.SimpleText(btnText, EPLIB.Fonts.Get(48, "Gotham Bold", true), btnX + btnW / 2, btnY + btnH / 2, COLOR_WHITE, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

    if isHovering then
        draw.SimpleText("Appuyez sur [E]", EPLIB.Fonts.Get(24, "Gotham Bold", true), btnX + btnW / 2, btnY - 30, COLOR_WHITE_DIM, TEXT_ALIGN_CENTER, TEXT_ALIGN_BOTTOM)
    end

    -- Slide indicator dots
    local dotSize   = 54
    local dotGap    = 72
    local totalDots = #SLIDES
    local dotsW     = totalDots * dotSize + (totalDots - 1) * dotGap
    local dotsX     = x0 + w - 60 - dotsW
    local dotsY     = footerY + 90

    for i = 1, totalDots do
        local dx = dotsX + (i - 1) * (dotSize + dotGap)
        local col = (i == self.slideIndex) and COLOR_PURPLE or COLOR_PURPLE_DIM
        draw.RoundedBox(dotSize / 2, dx, dotsY, dotSize, dotSize, col)
    end

    -- Barres horizontales
    local barCount = 3
    for i = 1, barCount do
        local barY = y0 + headerH + (h - headerH - footerH) * (i / (barCount + 1))
        draw.RoundedBox(0, x0, barY, w, 1, COLOR_BAR_BG)
    end

    -- Stamp confidentiel pendant le glitch
    if self.glitching then
        local stampAlpha = math.random(100, 255)
        draw.SimpleText("CONFIDENTIEL", EPLIB.Fonts.Get(36, "Gotham Bold", true), x0 + w / 2, y0 + h / 2, Color(220, 40, 40, stampAlpha), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
end
