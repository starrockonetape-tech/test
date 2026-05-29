--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_lib/lua/lyg_lib/client/ui/cl_slider.lua
	trace: addons/lyg_lib/lua/autorun/___loader_lyg_lib.lua:9: in function 'ClientFile'
	addons/lyg_lib/lua/autorun/___loader_lyg_lib.lua:41: in main chunk
]]

local BG_COLOR     = Color(61, 61, 61, 96)
local TRACK_COLOR  = Color(55, 55, 60, 255)
local FILL_COLOR   = EPLIB.Colors.Get("orange") or Color(255, 100, 0)
local KNOB_SHADOW  = Color(0, 0, 0, 120)
local KNOB_INNER   = Color(220, 230, 255)
local TEXT_COLOR   = Color(235, 240, 245)
local TEXT_COLORA   = Color(235, 240, 245, 135)

local function ssx(n) return (ss and ss(n)) or n end
local function round(n, d) local m = 10 ^ (d or 0) return math.floor(n * m + 0.5) / m end

local PANEL = {}

function PANEL:Init()
    self:SetSize(ssx(260), ssx(64))
    self:SetCursor("sizewe")

    self.Min, self.Max = 0, 1
    self.Decimals = 2
    self.Suffix = ""
    self.Label = "Value"
    self.Value = 0

    self._frac = 0
    self._drag = false
    self._trackY = 0
    self._pad = ssx(10)
    self._trackH = ssx(8)
    self._knob = ssx(20)

    self:SetKeyboardInputEnabled(true)
end

-- API
function PANEL:SetLabel(t) self.Label = t or "" end
function PANEL:SetSuffix(s) self.Suffix = s or "" end
function PANEL:SetDecimals(d) self.Decimals = math.Clamp(tonumber(d) or 0, 0, 6) end
function PANEL:SetMinMax(min, max)
    self.Min, self.Max = tonumber(min) or 0, tonumber(max) or 1
    if self.Min == self.Max then self.Max = self.Min + 1 end
    self:SetValue(self.Value) 
end

function PANEL:ValueToFrac(v) return math.Clamp((v - self.Min) / (self.Max - self.Min), 0, 1) end
function PANEL:FracToValue(f) return round(self.Min + math.Clamp(f, 0, 1) * (self.Max - self.Min), self.Decimals) end

function PANEL:SetValue(v)
    local nv = math.Clamp(tonumber(v) or 0, self.Min, self.Max)
    if nv == self.Value then return end
    self.Value = nv
    if self.OnValueChanged then self:OnValueChanged(self.Value) end
end

function PANEL:GetValue() return self.Value end

function PANEL:PerformLayout(w, h)
    self._pad = ssx(16)
    self._trackH = ssx(8)
    self._knob = ssx(20)

    self._trackY = math.floor(h * 0.6)
end

function PANEL:UpdateDragFromCursor()
    local x = self:LocalCursorPos()
    local w = self:GetWide()
    local pad = self._pad
    local trackW = math.max(1, w - pad * 2)
    local f = math.Clamp((x - pad) / trackW, 0, 1)
    self:SetValue(self:FracToValue(f))
end

local function insideTrack(self, mx, my)
    local pad, y, th = self._pad, self._trackY, self._trackH
    return mx >= pad and mx <= (self:GetWide() - pad) and my >= (y - th*1.5) and my <= (y + th*1.5)
end

function PANEL:OnMousePressed(mc)
    if mc ~= MOUSE_LEFT then return end
    local mx, my = self:CursorPos()
    if not insideTrack(self, mx, my) then return end
    self._drag = true
    self:MouseCapture(true)
    self:UpdateDragFromCursor()
end

function PANEL:OnMouseReleased(mc)
    if mc ~= MOUSE_LEFT then return end
    self._drag = false
    self:MouseCapture(false)
end

function PANEL:OnCursorMoved()
    if self._drag then self:UpdateDragFromCursor() end
end

function PANEL:OnMouseWheeled(delta)
    local step = (self.Max - self.Min) / (10 ^ self.Decimals)
    if input.IsKeyDown(KEY_LSHIFT) or input.IsKeyDown(KEY_RSHIFT) then
        step = step * 0.2
    end
    self:SetValue(self.Value + step * (delta > 0 and 1 or -1))
    return true
end

function PANEL:OnKeyCodePressed(code)
    local step = (self.Max - self.Min) / (10 ^ self.Decimals)
    if input.IsKeyDown(KEY_LSHIFT) or input.IsKeyDown(KEY_RSHIFT) then
        step = step * 0.2
    end
    if code == KEY_RIGHT then self:SetValue(self.Value + step)
    elseif code == KEY_LEFT then self:SetValue(self.Value - step)
    end
end

function PANEL:Think()
    local target = self:ValueToFrac(self.Value)
    self._frac = Lerp(FrameTime() * 16, self._frac, target)
end

function PANEL:Paint(w, h)
    draw.RoundedBox(6, 0, 0, w, h, BG_COLOR)

    local pad = self._pad
    local trackY = self._trackY
    local trackH = self._trackH

    draw.RoundedBox(trackH / 2, pad, trackY - trackH / 2, w - pad * 2, trackH, TRACK_COLOR)

    local fillW = (w - pad * 2) * self._frac
    draw.RoundedBox(trackH / 2, pad, trackY - trackH / 2, fillW, trackH, FILL_COLOR)

    local kx = pad + fillW
    local ky = trackY
    local ks = self._knob
    surface.SetDrawColor(KNOB_SHADOW)
    surface.DrawRect(kx - ks / 2, ky - ks / 2 + ssx(2), ks, ks)
    draw.RoundedBox(ks / 2, kx - ks / 2, ky - ks / 2, ks, ks, color_white)
    draw.RoundedBox(ks / 2, kx - ks / 2 + ssx(4), ky - ks / 2 + ssx(4), ks - ssx(8), ks - ssx(8), KNOB_INNER)

    local label = self.Label or ""
    local valStr = string.format("%." .. tostring(self.Decimals) .. "f", self.Value) .. (self.Suffix or "")
    draw.SimpleText(label, EPLIB.Fonts.Get(6, "Gotham bold", true), pad, pad - pad / 4, TEXT_COLOR, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
    draw.SimpleText(valStr, EPLIB.Fonts.Get(6, "Gotham bold", true), w - pad,  pad - pad / 4, TEXT_COLORA, TEXT_ALIGN_RIGHT, TEXT_ALIGN_TOP)
end

vgui.Register("LYG:Slider", PANEL, "DPanel")
