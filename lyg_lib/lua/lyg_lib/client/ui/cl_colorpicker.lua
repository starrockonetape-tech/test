--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_lib/lua/lyg_lib/client/ui/cl_colorpicker.lua
	trace: addons/lyg_lib/lua/autorun/___loader_lyg_lib.lua:9: in function 'ClientFile'
	addons/lyg_lib/lua/autorun/___loader_lyg_lib.lua:43: in main chunk
]]

local BG_COLOR     = Color(41, 39, 39, 250)
local INPUT_BG     = Color(50, 50, 55, 180)
local BORDER_COL   = Color(30, 30, 35)
local TEXT_COLOR   = Color(235, 240, 245)
local LABEL_COLOR  = Color(160, 165, 175, 200)
local ACCENT       = EPLIB.Colors.Get("orange") or Color(235, 145, 50)
local CHECK_LIGHT  = Color(220, 220, 220)
local CHECK_DARK   = Color(180, 180, 180)

local mat_grad_r = Material("vgui/gradient-r") 
local mat_grad_u = Material("vgui/gradient-u")  

local function ssx(n) return (ss and ss(n)) or n end

local function getFont(sz, bold)
    if EPLIB and EPLIB.Fonts and EPLIB.Fonts.Get then
        return EPLIB.Fonts.Get(sz or 6, bold and "Gotham Bold" or "Gotham", true)
    end
    return "DermaDefault"
end 

local function drawCheckerboard(x, y, w, h, size)
    size = size or ssx(5)
    local cols, rows = math.ceil(w / size), math.ceil(h / size)
    for r = 0, rows - 1 do
        for c = 0, cols - 1 do
            surface.SetDrawColor((r + c) % 2 == 0 and CHECK_DARK or CHECK_LIGHT)
            local rx, ry = x + c * size, y + r * size
            surface.DrawRect(rx, ry, math.min(size, x + w - rx), math.min(size, y + h - ry))
        end
    end
end

local function drawBarCursor(bx, by, bw, cy)
    draw.RoundedBox(2, bx - ssx(2), cy - ssx(3), bw + ssx(4), ssx(6), Color(0, 0, 0, 220))
    draw.RoundedBox(1, bx - ssx(1), cy - ssx(2), bw + ssx(2), ssx(4), color_white)
end


local PANEL = {}

function PANEL:Init()
    self:SetSize(ssx(300), ssx(360))

    -- HSV + alpha state
    self._hue   = 0
    self._sat   = 1
    self._val   = 1
    self._alpha = 255

    -- options
    self._showAlpha = true

    -- drag tracking
    self._dragSV    = false
    self._dragHue   = false
    self._dragAlpha = false

    -- animated cursor positions (0‑1)
    self._aSvX = 1
    self._aSvY = 0
    self._aHue = 0
    self._aAlp = 0

    -- layout constants
    self._pad    = ssx(10)
    self._gap    = ssx(6)
    self._barW   = ssx(18)
    self._inputH = ssx(28)
    self._prevH  = ssx(32)
    self._radius = 8

    -- fonts
    self._font      = getFont(6, false)
    self._fontBold  = getFont(6, true)
    self._fontSmall = getFont(5, false)

    self:_CreateInputs()
    self:_UpdateInputs()
end

-- ── Rect helpers ─────────────────────────────────────────

function PANEL:_SvRect()
    local p, g, bw = self._pad, self._gap, self._barW
    local aW  = self._showAlpha and (bw + g) or 0
    local btm = self._inputH * 2 + self._prevH + g * 3
    return p, p, self:GetWide() - p * 2 - bw - g - aW, self:GetTall() - p * 2 - btm - g
end

function PANEL:_HueRect()
    local sx, sy, sw, sh = self:_SvRect()
    return sx + sw + self._gap, sy, self._barW, sh
end

function PANEL:_AlphaRect()
    if not self._showAlpha then return 0, 0, 0, 0 end
    local hx, hy, hw, hh = self:_HueRect()
    return hx + hw + self._gap, hy, self._barW, hh
end

-- ── Inputs ───────────────────────────────────────────────

function PANEL:_CreateInputs()
    if self._inp then
        for _, v in pairs(self._inp) do if IsValid(v) then v:Remove() end end
    end
    self._inp = {}

    local me = self
    local function entry(label, numeric)
        local e = vgui.Create("DTextEntry", self)
        e:SetFont(me._font)
        e:SetTextColor(TEXT_COLOR)
        e:SetCursorColor(TEXT_COLOR)
        e:SetHighlightColor(ACCENT)
        e:SetDrawBackground(false)
        e:SetNumeric(numeric or false)
        e:SetTextInset(ssx(5), ssx(12))
        e.Paint = function(s, w, h)
            draw.RoundedBox(4, 0, 0, w, h, INPUT_BG)
            draw.SimpleText(label, me._fontSmall, ssx(5), ssx(2), LABEL_COLOR, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
            s:DrawTextEntryText(TEXT_COLOR, ACCENT, TEXT_COLOR)
        end
        e.OnEnter     = function(s) me:_FromInput(label, s:GetValue()) end
        e.OnLoseFocus = function(s) me:_FromInput(label, s:GetValue()) end
        return e
    end

    self._inp.R   = entry("R", true)
    self._inp.G   = entry("G", true)
    self._inp.B   = entry("B", true)
    self._inp.Hex = entry("#", false)
end

function PANEL:_FromInput(lbl, val)
    if lbl == "R" or lbl == "G" or lbl == "B" then
        local r = math.Clamp(tonumber(self._inp.R:GetValue()) or 0, 0, 255)
        local g = math.Clamp(tonumber(self._inp.G:GetValue()) or 0, 0, 255)
        local b = math.Clamp(tonumber(self._inp.B:GetValue()) or 0, 0, 255)
        self:SetColor(Color(r, g, b, self._alpha))
    elseif lbl == "#" then
        local hex = val:gsub("#", "")
        if #hex >= 6 then
            local r = tonumber("0x" .. hex:sub(1, 2)) or 0
            local g = tonumber("0x" .. hex:sub(3, 4)) or 0
            local b = tonumber("0x" .. hex:sub(5, 6)) or 0
            self:SetColor(Color(r, g, b, self._alpha))
        end
    end
end

function PANEL:_UpdateInputs()
    local c = self:GetColor()
    local function set(e, t) if IsValid(e) and not e:HasFocus() then e:SetText(t) end end
    set(self._inp.R,   tostring(c.r))
    set(self._inp.G,   tostring(c.g))
    set(self._inp.B,   tostring(c.b))
    set(self._inp.Hex, string.format("#%02X%02X%02X", c.r, c.g, c.b))
end

-- ── Public API ───────────────────────────────────────────

function PANEL:SetColor(col)
    local h, s, v = ColorToHSV(col)
    -- preserve hue when dragging into black / white
    if s > 0 and v > 0 then self._hue = h end
    self._sat, self._val = s, v
    if col.a then self._alpha = col.a end
    self:_UpdateInputs()
    if self.OnColorChanged then self:OnColorChanged(self:GetColor()) end
end

function PANEL:GetColor()
    local c = HSVToColor(self._hue, self._sat, self._val)
    c.a = self._alpha
    return c
end

function PANEL:SetShowAlpha(b)
    self._showAlpha = b
    self:InvalidateLayout(true)
end

-- ── Layout ───────────────────────────────────────────────

function PANEL:PerformLayout(w, h)
    local sx, sy, sw, sh = self:_SvRect()
    local p, g = self._pad, self._gap

    local iy = sy + sh + g
    local iw = math.floor((w - p * 2 - g * 2) / 3)

    if IsValid(self._inp.R) then self._inp.R:SetPos(p, iy) self._inp.R:SetSize(iw, self._inputH) end
    if IsValid(self._inp.G) then self._inp.G:SetPos(p + iw + g, iy) self._inp.G:SetSize(iw, self._inputH) end
    if IsValid(self._inp.B) then self._inp.B:SetPos(p + (iw + g) * 2, iy) self._inp.B:SetSize(iw, self._inputH) end
    if IsValid(self._inp.Hex) then self._inp.Hex:SetPos(p, iy + self._inputH + g) self._inp.Hex:SetSize(w - p * 2, self._inputH) end

    self:_UpdateInputs()
end

-- ── Mouse ────────────────────────────────────────────────

function PANEL:OnMousePressed(mc)
    if mc ~= MOUSE_LEFT then return end
    local mx, my = self:CursorPos()

    local sx, sy, sw, sh = self:_SvRect()
    local hx, hy, hw, hh = self:_HueRect()
    local ax, ay, aw, ah = self:_AlphaRect()

    if mx >= sx and mx <= sx + sw and my >= sy and my <= sy + sh then
        self._dragSV = true;  self:MouseCapture(true); self:_PickSV(mx, my)
    elseif mx >= hx and mx <= hx + hw and my >= hy and my <= hy + hh then
        self._dragHue = true; self:MouseCapture(true); self:_PickHue(my)
    elseif self._showAlpha and mx >= ax and mx <= ax + aw and my >= ay and my <= ay + ah then
        self._dragAlpha = true; self:MouseCapture(true); self:_PickAlpha(my)
    end
end

function PANEL:OnMouseReleased()
    self._dragSV, self._dragHue, self._dragAlpha = false, false, false
    self:MouseCapture(false)
end

function PANEL:OnCursorMoved(mx, my)
    if self._dragSV    then self:_PickSV(mx, my)  end
    if self._dragHue   then self:_PickHue(my)      end
    if self._dragAlpha then self:_PickAlpha(my)    end
end

function PANEL:_PickSV(mx, my)
    local x, y, w, h = self:_SvRect()
    self._sat = math.Clamp((mx - x) / w, 0, 1)
    self._val = 1 - math.Clamp((my - y) / h, 0, 1)
    self:_UpdateInputs()
    if self.OnColorChanged then self:OnColorChanged(self:GetColor()) end
end

function PANEL:_PickHue(my)
    local _, y, _, h = self:_HueRect()
    self._hue = math.Clamp((my - y) / h, 0, 1) * 360
    self:_UpdateInputs()
    if self.OnColorChanged then self:OnColorChanged(self:GetColor()) end
end

function PANEL:_PickAlpha(my)
    local _, y, _, h = self:_AlphaRect()
    self._alpha = math.Round(255 * (1 - math.Clamp((my - y) / h, 0, 1)))
    self:_UpdateInputs()
    if self.OnColorChanged then self:OnColorChanged(self:GetColor()) end
end

-- ── Think / Animate ──────────────────────────────────────

function PANEL:Think()
    local dt = FrameTime() * 14
    self._aSvX = Lerp(dt, self._aSvX, self._sat)
    self._aSvY = Lerp(dt, self._aSvY, 1 - self._val)
    self._aHue = Lerp(dt, self._aHue, self._hue / 360)
    self._aAlp = Lerp(dt, self._aAlp, 1 - self._alpha / 255)
end

-- ── Paint ────────────────────────────────────────────────

function PANEL:Paint(w, h)
    -- background
    draw.RoundedBox(self._radius, 0, 0, w, h, BG_COLOR)

    local sx, sy, sw, sh = self:_SvRect()
    local hx, hy, hw, hh = self:_HueRect()
    local p, g = self._pad, self._gap

    -- ── SV Square ────────────────────────
    -- 1) fill with pure hue
    local baseCol = HSVToColor(self._hue, 1, 1)
    surface.SetDrawColor(baseCol)
    surface.DrawRect(sx, sy, sw, sh)

    -- 2) white → transparent  (saturation axis)
    surface.SetDrawColor(255, 255, 255)
    surface.SetMaterial(mat_grad_r)
    surface.DrawTexturedRect(sx, sy, sw, sh)

    -- 3) transparent → black  (value axis)
    surface.SetDrawColor(0, 0, 0)
    surface.SetMaterial(mat_grad_u)
    surface.DrawTexturedRect(sx, sy, sw, sh)

    -- SV border
    surface.SetDrawColor(BORDER_COL)
    surface.DrawOutlinedRect(sx, sy, sw, sh, 1)

    -- SV cursor (animated ring)
    local cx = sx + self._aSvX * sw
    local cy = sy + self._aSvY * sh
    local cr = ssx(7)
    draw.RoundedBox(cr,     cx - cr,     cy - cr,     cr * 2,       cr * 2,       Color(0, 0, 0, 200))
    draw.RoundedBox(cr - 1, cx - cr + 1, cy - cr + 1, (cr - 1) * 2, (cr - 1) * 2, color_white)
    draw.RoundedBox(cr - 3, cx - cr + 3, cy - cr + 3, (cr - 3) * 2, (cr - 3) * 2, self:GetColor())

    -- ── Hue Bar ──────────────────────────
    local segs  = 30
    local segH  = hh / segs
    for i = 0, segs - 1 do
        surface.SetDrawColor(HSVToColor((i / segs) * 360, 1, 1))
        surface.DrawRect(hx, hy + i * segH, hw, math.ceil(segH) + 1)
    end
    surface.SetDrawColor(BORDER_COL)
    surface.DrawOutlinedRect(hx, hy, hw, hh, 1)

    drawBarCursor(hx, hy, hw, hy + self._aHue * hh)

    -- ── Alpha Bar ────────────────────────
    if self._showAlpha then
        local ax, ay, aw, ah = self:_AlphaRect()

        -- checkerboard backdrop
        drawCheckerboard(ax, ay, aw, ah, ssx(5))

        -- color fade: opaque → transparent top→bottom
        local aSegs = 20
        local aSegH = ah / aSegs
        local sc = self:GetColor()
        for i = 0, aSegs - 1 do
            surface.SetDrawColor(sc.r, sc.g, sc.b, 255 * (1 - i / aSegs))
            surface.DrawRect(ax, ay + i * aSegH, aw, math.ceil(aSegH) + 1)
        end

        surface.SetDrawColor(BORDER_COL)
        surface.DrawOutlinedRect(ax, ay, aw, ah, 1)

        drawBarCursor(ax, ay, aw, ay + self._aAlp * ah)
    end

    -- ── Preview swatch ───────────────────
    local prevY = sy + sh + self._inputH * 2 + g * 3
    local prevW = w - p * 2
    local prevH = self._prevH

    drawCheckerboard(p, prevY, prevW, prevH, ssx(6))
    draw.RoundedBox(6, p, prevY, prevW, prevH, self:GetColor())
    surface.SetDrawColor(BORDER_COL)
    surface.DrawOutlinedRect(p, prevY, prevW, prevH, 1)

    -- alpha label on preview
    if self._showAlpha then
        draw.SimpleText(
            "A: " .. tostring(self._alpha),
            self._fontSmall,
            p + prevW - ssx(6), prevY + prevH / 2,
            Color(255, 255, 255, 180),
            TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER
        )
    end
end

vgui.Register("LYG:ColorPicker", PANEL, "DPanel")