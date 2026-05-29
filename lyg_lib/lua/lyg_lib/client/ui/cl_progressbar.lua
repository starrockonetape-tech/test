--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_lib/lua/lyg_lib/client/ui/cl_progressbar.lua
	trace: addons/lyg_lib/lua/autorun/___loader_lyg_lib.lua:9: in function 'ClientFile'
	addons/lyg_lib/lua/autorun/___loader_lyg_lib.lua:44: in main chunk
]]



local ACCENT       = EPLIB.Colors.Get("orange") or Color(235, 145, 50)
local BG_COLOR     = Color(35, 35, 38, 220)
local TRACK_COLOR  = Color(55, 55, 60, 180)
local TEXT_COLOR   = Color(235, 240, 245)
local TEXT_DIM     = Color(180, 185, 195)

local function ssx(n) return (ss and ss(n)) or n end

local function getFont(sz, bold)
    if EPLIB and EPLIB.Fonts and EPLIB.Fonts.Get then
        return EPLIB.Fonts.Get(sz or 6, bold and "Gotham Bold" or "Gotham", true)
    end
    return "DermaDefault"
end

local function lerpColor(t, a, b)
    return Color(
        Lerp(t, a.r, b.r),
        Lerp(t, a.g, b.g),
        Lerp(t, a.b, b.b),
        Lerp(t, a.a or 255, b.a or 255)
    )
end


local PANEL = {}

function PANEL:Init()
    self:SetTall(ssx(28))

    self._value       = 0          -- target 0‑1
    self._min         = 0
    self._max         = 100
    self._label       = nil        -- left text
    self._showPct     = true       -- show percentage on the right
    self._suffix      = "%"
    self._radius      = 6
    self._barColor    = nil        -- nil = use accent
    self._animated    = true       -- smooth lerp
    self._striped     = false      -- diagonal stripes
    self._showGlow    = true       -- edge glow on bar tip

    -- fonts
    self._font        = getFont(5, true)
    self._fontValue   = getFont(5, true)

    -- animation
    self._displayVal  = 0          -- current lerped value
    self._pulseTime   = 0          -- for stripe animation
    self._glowAlpha   = 0
end


function PANEL:SetValue(v)
    local old = self._value
    self._value = math.Clamp(tonumber(v) or 0, 0, 1)
    if not self._animated then
        self._displayVal = self._value
    end
    if old ~= self._value and self.OnValueChanged then
        self:OnValueChanged(self._value)
    end
end

function PANEL:GetValue()
    return self._value
end

function PANEL:SetRealValue(v)
    local range = self._max - self._min
    if range <= 0 then range = 1 end
    self:SetValue((v - self._min) / range)
end

function PANEL:SetMinMax(mn, mx)
    self._min = tonumber(mn) or 0
    self._max = tonumber(mx) or 100
end

function PANEL:SetLabel(t)          self._label = t end
function PANEL:GetLabel()           return self._label end
function PANEL:SetShowPercentage(b) self._showPct = b end
function PANEL:SetSuffix(s)         self._suffix = s or "%" end
function PANEL:SetRadius(r)         self._radius = math.max(0, tonumber(r) or 6) end
function PANEL:SetAnimated(b)       self._animated = b end
function PANEL:SetStriped(b)        self._striped = b end
function PANEL:SetShowGlow(b)       self._showGlow = b end
function PANEL:SetFont(f)           self._font = f; self._fontValue = f end

function PANEL:SetBarColor(col)
    self._barColor = col
end

function PANEL:GetBarColor()
    return self._barColor or ACCENT
end

function PANEL:Think()
    local dt = FrameTime()

    if self._animated then
        self._displayVal = Lerp(dt * 8, self._displayVal, self._value)
        if math.abs(self._displayVal - self._value) < 0.001 then
            self._displayVal = self._value
        end
    else
        self._displayVal = self._value
    end

    if self._striped then
        self._pulseTime = self._pulseTime + dt * 40
    end

    local moving = math.abs(self._displayVal - self._value) > 0.005
    self._glowAlpha = Lerp(dt * 6, self._glowAlpha, moving and 1 or 0.4)
end


function PANEL:Paint(w, h)
    local rad    = self._radius
    local barCol = self:GetBarColor()
    local frac   = self._displayVal
    local hasLabel = self._label and self._label ~= ""

    local textH  = hasLabel and ssx(16) or 0
    local barY   = textH
    local barH   = h - textH

    if hasLabel or self._showPct then
        local labelY = 0

        if hasLabel then
            draw.SimpleText(self._label, self._font, 0, labelY, TEXT_COLOR, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        end

        if self._showPct then
            local range = self._max - self._min
            local realVal = self._min + frac * range
            local txt
            if self._suffix == "%" then
                txt = math.Round(frac * 100) .. "%"
            else
                txt = math.Round(realVal, 1) .. (self._suffix or "")
            end
            draw.SimpleText(txt, self._fontValue, w, labelY, barCol, TEXT_ALIGN_RIGHT, TEXT_ALIGN_TOP)
        end
    end

    draw.RoundedBox(rad, 0, barY, w, barH, TRACK_COLOR)

    local fillW = math.max(0, math.Round(frac * w))
    if fillW > 0 then
        local sx, sy = self:LocalToScreen(0, barY)
        render.SetScissorRect(sx, sy, sx + fillW, sy + barH, true)

        local darkBar = Color(barCol.r * 0.7, barCol.g * 0.7, barCol.b * 0.7, barCol.a or 255)
        draw.RoundedBox(rad, 0, barY, w, barH, darkBar)

        local gradSteps = 3
        for i = 0, gradSteps - 1 do
            local stepFrac = i / gradSteps
            local stepX = math.Round(fillW * stepFrac)
            local stepW = fillW - stepX
            local alpha = Lerp(stepFrac, 60, 0)
            draw.RoundedBox(rad, stepX, barY, stepW, barH, Color(barCol.r, barCol.g, barCol.b, alpha))
        end

        draw.RoundedBox(rad, 0, barY, w, barH, barCol)

        render.SetScissorRect(0, 0, 0, 0, false)

        if self._striped and fillW > rad then
            local sx2, sy2 = self:LocalToScreen(0, barY)
            render.SetScissorRect(sx2, sy2, sx2 + fillW, sy2 + barH, true)

            local stripeW   = ssx(12)
            local stripeGap = ssx(8)
            local total     = stripeW + stripeGap
            local offset    = self._pulseTime % total

            surface.SetDrawColor(255, 255, 255, 25)
            for x = -total + offset, w + total, total do
                local x1 = x
                local x2 = x + stripeW
                for dy = 0, barH - 1 do
                    local shear = (dy / barH) * ssx(8)
                    surface.DrawRect(math.floor(x1 + shear), barY + dy, math.floor(x2 - x1), 1)
                end
            end

            render.SetScissorRect(0, 0, 0, 0, false)
        end

        if self._showGlow and fillW > ssx(4) and frac < 0.99 then
            local glowW = ssx(20)
            local glowX = fillW - glowW / 2
            local glowA = math.floor(80 * self._glowAlpha)

            surface.SetDrawColor(barCol.r, barCol.g, barCol.b, glowA)
            for i = 0, glowW do
                local t = i / glowW
                local a = math.sin(t * math.pi) * glowA
                surface.SetDrawColor(barCol.r, barCol.g, barCol.b, math.floor(a))
                surface.DrawRect(math.floor(glowX + i), barY, 1, barH)
            end
        end

        if fillW > rad * 2 then
            local sx3, sy3 = self:LocalToScreen(rad, barY + 1)
            render.SetScissorRect(sx3, sy3, sx3 + fillW - rad * 2, sy3 + math.floor(barH * 0.4), true)
            draw.RoundedBox(rad, rad, barY + 1, fillW - rad * 2, math.floor(barH * 0.4), Color(255, 255, 255, 18))
            render.SetScissorRect(0, 0, 0, 0, false)
        end
    end

    surface.SetDrawColor(0, 0, 0, 30)
    surface.DrawRect(rad, barY, w - rad * 2, 1)

    if barH >= ssx(22) and self._showPct and not hasLabel then
        local range = self._max - self._min
        local realVal = self._min + frac * range
        local txt
        if self._suffix == "%" then
            txt = math.Round(frac * 100) .. "%"
        else
            txt = math.Round(realVal, 1) .. (self._suffix or "")
        end

        draw.SimpleText(txt, self._fontValue, w / 2 + 1, barY + barH / 2 + 1, Color(0, 0, 0, 120), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        draw.SimpleText(txt, self._fontValue, w / 2, barY + barH / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
end

vgui.Register("LYG:ProgressBar", PANEL, "DPanel")