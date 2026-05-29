--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/entities/lyg_cp_extractor/cl_init.lua
	trace: [C]
]]

include("shared.lua")

local COLOR_BG       = Color(20, 20, 25, 250)
local COLOR_ORANGE   = EPLIB.Colors.Get("orange")
local COLOR_GREEN    = Color(72, 223, 147)
local COLOR_RED      = Color(220, 60, 60)
local COLOR_WHITE    = Color(255, 255, 255)
local COLOR_GRAY     = Color(180, 180, 180)
local COLOR_BAR_BG   = Color(40, 40, 50)
local COLOR_DARK     = Color(30, 30, 35)
local COLOR_CYAN     = Color(0, 180, 220)
local COLOR_YELLOW   = EPLIB.Colors.Get("orange")

function ENT:Initialize()
    self.lerpBarrels = 0
    self.lerpHealth = 100
    self.lerpTemp = 20
    self.holdProgress = 0 
    self.holdStartTime = nil
end

local HOLD_DURATION = 1.5 

local function DrawCircle(cx, cy, radius, startAngle, endAngle, segments, color)
    local verts = {}
    table.insert(verts, {x = cx, y = cy})
    for i = 0, segments do
        local a = math.rad(startAngle + (endAngle - startAngle) * (i / segments))
        table.insert(verts, {
            x = cx + math.cos(a) * radius,
            y = cy + math.sin(a) * radius,
        })
    end
    surface.SetDrawColor(color)
    draw.NoTexture()
    surface.DrawPoly(verts)
end

local function DrawRing(cx, cy, outerR, innerR, startAngle, endAngle, segments, color)
    local verts = {}
    for i = 0, segments do
        local a = math.rad(startAngle + (endAngle - startAngle) * (i / segments))
        table.insert(verts, {
            x = cx + math.cos(a) * outerR,
            y = cy + math.sin(a) * outerR,
        })
    end
    for i = segments, 0, -1 do
        local a = math.rad(startAngle + (endAngle - startAngle) * (i / segments))
        table.insert(verts, {
            x = cx + math.cos(a) * innerR,
            y = cy + math.sin(a) * innerR,
        })
    end
    surface.SetDrawColor(color)
    draw.NoTexture()
    surface.DrawPoly(verts)
end

function ENT:Draw()
    self:DrawModel()

    local lp = LocalPlayer()
    if not IsValid(lp) then return end

    local distSqr = lp:GetPos():DistToSqr(self:GetPos())
    if distSqr > 800 * 800 then return end

    if not self.GetBarrels then return end

    local barrels = self:GetBarrels()
    local maxBarrels = self:GetMaxBarrels()
    local producing = self:GetProducing()
    local health = self:GetHealth()
    local maxHealth = self:GetMaxHealth()
    local temp = self:GetTemperature()
    local overheating = self:GetOverheating()
    local isOwner = lp:SteamID64() == self:GetOwnerSID()

    self.lerpBarrels = Lerp(FrameTime() * 5, self.lerpBarrels or 0, barrels)
    self.lerpHealth = Lerp(FrameTime() * 5, self.lerpHealth or maxHealth, health)
    self.lerpTemp = Lerp(FrameTime() * 5, self.lerpTemp or 20, temp)

    if isOwner and distSqr < 200 * 200 and not overheating then
        if lp:KeyDown(IN_USE) then
            if not self.holdStartTime then
                self.holdStartTime = CurTime()
            end
            self.holdProgress = math.Clamp((CurTime() - self.holdStartTime) / HOLD_DURATION, 0, 1)
        else
            self.holdStartTime = nil
            self.holdProgress = Lerp(FrameTime() * 8, self.holdProgress or 0, 0)
        end
    else
        self.holdStartTime = nil
        self.holdProgress = Lerp(FrameTime() * 8, self.holdProgress or 0, 0)
    end

    local pos = self:GetPos() + self:GetUp() * 50 + self:GetRight() * 15
    local ang = self:GetAngles()
    ang:RotateAroundAxis(ang:Up(), 0)
    ang:RotateAroundAxis(self:GetRight(), 0)
    local drawAng = Angle(0, ang.y + 0, 90)

    cam.Start3D2D(pos, drawAng, 0.05)
        local w, h = 550, 420
        local x0, y0 = -w / 2, -h / 2

        draw.RoundedBox(16, x0, y0, w, h, COLOR_BG)

        local accentColor = overheating and COLOR_RED or COLOR_ORANGE
        draw.RoundedBoxEx(8, x0, y0, w, 8, accentColor, true, true, false, false)
        draw.SimpleText("EXTRACTEUR", EPLIB.Fonts.Get(12, "Gotham Bold", true), x0 + 60, y0 + 28, COLOR_WHITE, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

        local statusText, statusColor
        if overheating then
            local pulse = math.abs(math.sin(CurTime() * 4)) * 100 + 155
            statusText = "⚠ SURCHAUFFE !"
            statusColor = Color(220, 60, 60, pulse)
        elseif producing then
            statusText = "EXTRACTION..."
            statusColor = COLOR_GREEN
        elseif barrels >= maxBarrels then
            statusText = "PLEIN"
            statusColor = COLOR_ORANGE
        else
            statusText = "EN ATTENTE"
            statusColor = COLOR_GRAY
        end
        draw.SimpleText(statusText, EPLIB.Fonts.Get(8, "Gotham Bold", true), x0 + w - 20, y0 + 34, statusColor, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)

        local hpY = y0 + 60
        draw.SimpleText("VIE", EPLIB.Fonts.Get(6, "Gotham Bold", true), x0 + 20, hpY, COLOR_GRAY, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        draw.SimpleText(math.floor(self.lerpHealth) .. " / " .. maxHealth, EPLIB.Fonts.Get(6, "Gotham Bold", true), x0 + w - 20, hpY, COLOR_GRAY, TEXT_ALIGN_RIGHT, TEXT_ALIGN_TOP)

        local hpBarY = hpY + 22
        local hpBarW = w - 40
        local hpBarH = 16
        local hpRatio = math.Clamp(self.lerpHealth / math.max(1, maxHealth), 0, 1)

        draw.RoundedBox(8, x0 + 20, hpBarY, hpBarW, hpBarH, COLOR_BAR_BG)
        if hpRatio > 0 then
            local hpColor = hpRatio > 0.5 and COLOR_GREEN or (hpRatio > 0.25 and COLOR_YELLOW or COLOR_RED)
            draw.RoundedBox(8, x0 + 20, hpBarY, hpBarW * hpRatio, hpBarH, hpColor)
        end

        local oilY = hpBarY + hpBarH + 18
        draw.SimpleText("PÉTROLE", EPLIB.Fonts.Get(6, "Gotham Bold", true), x0 + 20, oilY, COLOR_GRAY, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        draw.SimpleText(barrels .. " / " .. maxBarrels .. " barils", EPLIB.Fonts.Get(6, "Gotham Bold", true), x0 + w - 20, oilY, COLOR_WHITE, TEXT_ALIGN_RIGHT, TEXT_ALIGN_TOP)

        local oilBarY = oilY + 22
        local oilBarW = w - 40
        local oilBarH = 16
        local oilRatio = math.Clamp(self.lerpBarrels / math.max(1, maxBarrels), 0, 1)

        draw.RoundedBox(8, x0 + 20, oilBarY, oilBarW, oilBarH, COLOR_BAR_BG)
        if oilRatio > 0 then
            local oilColor = oilRatio >= 1 and COLOR_RED or COLOR_ORANGE
            draw.RoundedBox(8, x0 + 20, oilBarY, oilBarW * oilRatio, oilBarH, oilColor)
        end

        if producing then
            local remaining = math.max(0, self:GetNextBarrelTime() - CurTime())
            local mins = math.floor(remaining / 60)
            local secs = math.floor(remaining % 60)
            draw.SimpleText(string.format("Prochain baril : %02d:%02d", mins, secs), EPLIB.Fonts.Get(5, "Gotham Bold", true), x0 + w / 2, oilBarY + oilBarH + 12, COLOR_GRAY, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
        end

        local tempY = oilBarY + oilBarH + 35
        local tempNorm = math.Clamp((self.lerpTemp - 20) / 100, 0, 1) 

        draw.SimpleText("TEMPÉRATURE", EPLIB.Fonts.Get(6, "Gotham Bold", true), x0 + 20, tempY, COLOR_GRAY, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        draw.SimpleText(math.floor(self.lerpTemp) .. "°C", EPLIB.Fonts.Get(6, "Gotham Bold", true), x0 + w - 20, tempY, tempNorm > 0.6 and COLOR_RED or COLOR_WHITE, TEXT_ALIGN_RIGHT, TEXT_ALIGN_TOP)

        local tempBarY = tempY + 22
        local tempBarW = w - 40
        local tempBarH = 16

        draw.RoundedBox(8, x0 + 20, tempBarY, tempBarW, tempBarH, COLOR_BAR_BG)

        local dangerStart = 0.6
        draw.RoundedBox(0, x0 + 20 + tempBarW * dangerStart, tempBarY, tempBarW * (1 - dangerStart), tempBarH, Color(220, 60, 60, 40))

        if tempNorm > 0 then
            local tempColor
            if tempNorm < 0.4 then
                tempColor = COLOR_CYAN
            elseif tempNorm < 0.6 then
                tempColor = COLOR_YELLOW 
            else
                local pulse = math.abs(math.sin(CurTime() * 3)) * 50
                tempColor = Color(220 + pulse, 60, 60)
            end
            draw.RoundedBox(8, x0 + 20, tempBarY, tempBarW * tempNorm, tempBarH, tempColor)
        end

        draw.SimpleText("DANGER", EPLIB.Fonts.Get(4, "Gotham Bold", true), x0 + 20 + tempBarW * dangerStart + 5, tempBarY + tempBarH / 2, Color(255, 100, 100, 120), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

        if overheating then
            local pulse = math.abs(math.sin(CurTime() * 4)) * 100 + 155
            draw.SimpleText("⚠ REFROIDISSEZ AVEC [E] !", EPLIB.Fonts.Get(7, "Gotham Bold", true), x0 + w / 2, tempBarY + tempBarH + 14, Color(220, 60, 60, pulse), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
        end

        if isOwner and distSqr < 200 * 200 then
            local circleX = x0 + w / 2
            local circleY = y0 + h - 75

            if not overheating and barrels > 0 then
                local outerR = 28
                local innerR = 20
                DrawRing(circleX, circleY, outerR, innerR, -90, 270, 40, COLOR_BAR_BG)

                if self.holdProgress > 0.01 then
                    local endAng = -90 + self.holdProgress * 360
                    DrawRing(circleX, circleY, outerR, innerR, -90, endAng, 40, COLOR_GREEN)
                end

                draw.SimpleText("[E]", EPLIB.Fonts.Get(7, "Gotham Bold", true), circleX, circleY, COLOR_WHITE, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
                draw.SimpleText("Maintenir pour ramasser", EPLIB.Fonts.Get(5, "Gotham Bold", true), circleX, circleY + 38, COLOR_GRAY, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
            elseif overheating then
                DrawCircle(circleX, circleY, 28, 0, 360, 30, Color(220, 60, 60, 80))
                draw.SimpleText("[E]", EPLIB.Fonts.Get(7, "Gotham Bold", true), circleX, circleY, COLOR_RED, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
                draw.SimpleText("Refroidir", EPLIB.Fonts.Get(5, "Gotham Bold", true), circleX, circleY + 38, COLOR_RED, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
            elseif barrels <= 0 then
                draw.SimpleText("Vide", EPLIB.Fonts.Get(6, "Gotham Bold", true), circleX, circleY, COLOR_GRAY, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            end

            local pickBtnW = 220
            local pickBtnH = 36
            local pickBtnX = x0 + w / 2 - pickBtnW / 2
            local pickBtnY = y0 + h - 22

            local pickBg = Color(220, 60, 60)

            draw.RoundedBox(8, pickBtnX, pickBtnY, pickBtnW, pickBtnH, pickBg)
            draw.SimpleText("RAMASSER [R]", EPLIB.Fonts.Get(6, "Gotham Bold", true), pickBtnX + pickBtnW / 2, pickBtnY + pickBtnH / 2, COLOR_WHITE, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end

    cam.End3D2D()
end

function ENT:IsPickupHovering(bx, by, bw, bh)
    if not self.cursorX or not self.cursorY then return false end
    return self.cursorX >= bx and self.cursorX <= bx + bw
       and self.cursorY >= by and self.cursorY <= by + bh
end

function ENT:Think()
    local lp = LocalPlayer()
    if not IsValid(lp) then return end
    if lp:SteamID64() ~= self:GetOwnerSID() then return end
    if lp:GetPos():DistToSqr(self:GetPos()) > 300 * 300 then return end

    if input.IsKeyDown(KEY_R) then
        if not self._pickupCooldown or CurTime() > self._pickupCooldown then
            self._pickupCooldown = CurTime() + 1.5
            net.Start("LYGComplexe:PickupExtractor")
            net.WriteUInt(self:EntIndex(), 16)
            net.SendToServer()
        end
    end
end
