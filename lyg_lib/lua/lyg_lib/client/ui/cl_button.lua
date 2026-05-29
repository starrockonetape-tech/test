--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_lib/lua/lyg_lib/client/ui/cl_button.lua
	trace: addons/lyg_lib/lua/autorun/___loader_lyg_lib.lua:9: in function 'ClientFile'
	addons/lyg_lib/lua/autorun/___loader_lyg_lib.lua:38: in main chunk
]]

local ACCENT       = EPLIB.Colors.Get("orange") or Color(235, 145, 50)
local BG_COLOR     = Color(61, 61, 61, 96)
local BG_HOVER     = Color(75, 75, 80, 140)
local BG_PRESS     = Color(50, 50, 55, 200)
local TEXT_COLOR   = Color(235, 240, 245)
local TEXT_DIM     = Color(180, 185, 195)
local DISABLED_BG  = Color(45, 45, 48, 120)
local DISABLED_TXT = Color(120, 120, 125, 150)
local OUTLINE_COL  = Color(90, 90, 95, 200)
local SHADOW_COL   = Color(0, 0, 0, 60)

local function ssx(n) return (ss and ss(n)) or n end

local function getFont(sz, bold)
    if EPLIB and EPLIB.Fonts and EPLIB.Fonts.Get then
        return EPLIB.Fonts.Get(sz or 7, bold and "Gotham Bold" or "Gotham", true)
    end
    return "DermaDefault"
end

local function lerpColor(t, a, b)
    return Color(
        Lerp(t, a.r, b.r),
        Lerp(t, a.g, b.g),
        Lerp(t, a.b, b.b),
        Lerp(t, a.a, b.a)
    )
end


local STYLES = {
    primary = {
        bg       = function() return ACCENT end,
        bgHover  = function() return Color(ACCENT.r + 15, ACCENT.g + 15, ACCENT.b + 15, ACCENT.a) end,
        bgPress  = function() return Color(ACCENT.r - 20, ACCENT.g - 20, ACCENT.b - 20, ACCENT.a) end,
        text     = function() return color_white end,
        border   = false,
    },
    secondary = {
        bg       = function() return BG_COLOR end,
        bgHover  = function() return BG_HOVER end,
        bgPress  = function() return BG_PRESS end,
        text     = function() return TEXT_COLOR end,
        border   = false,
    },
    outline = {
        bg       = function() return Color(0, 0, 0, 0) end,
        bgHover  = function() return Color(ACCENT.r, ACCENT.g, ACCENT.b, 15) end,
        bgPress  = function() return Color(ACCENT.r, ACCENT.g, ACCENT.b, 30) end,
        text     = function() return ACCENT end,
        border   = true,
        borderColor = function() return ACCENT end,
    },
    ghost = {
        bg       = function() return Color(0, 0, 0, 0) end,
        bgHover  = function() return Color(255, 255, 255, 8) end,
        bgPress  = function() return Color(255, 255, 255, 15) end,
        text     = function() return TEXT_DIM end,
        border   = false,
    },
}

-- ── Panel ────────────────────────────────────────────────

local PANEL = {}

function PANEL:Init()
    self:SetText("")
    self:SetCursor("hand")
    self:SetTall(ssx(38))

    self._label      = "Button"
    self._icon        = nil
    self._iconSize    = ssx(18)
    self._iconGap     = ssx(8)
    self._style       = "primary"
    self._radius      = 6
    self._font        = getFont(7, true)
    self._fontSmall   = getFont(6, false)
    self._enabled     = true
    self._tooltip      = nil

    -- animation states (0‑1)
    self._hoverAnim   = 0
    self._pressAnim   = 0
    self._hovered     = false
    self._pressed     = false

    -- optional ripple
    self._ripples     = {}
end

-- ── API ──────────────────────────────────────────────────

function PANEL:SetLabel(t)       self._label = t or "" end
function PANEL:GetLabel()        return self._label end
function PANEL:SetButtonStyle(s) self._style = STYLES[s] and s or "primary" end
function PANEL:GetButtonStyle()  return self._style end
function PANEL:SetRadius(r)      self._radius = math.max(0, tonumber(r) or 6) end
function PANEL:SetFont(f)        self._font = f end
function PANEL:SetEnabled(b)     self._enabled = b end
function PANEL:IsEnabled()       return self._enabled end
function PANEL:SetTooltip(t)     self._tooltip = t end

function PANEL:SetIcon(matOrPath, size)
    if isstring(matOrPath) then
        self._icon = Material(matOrPath, "smooth mips")
    else
        self._icon = matOrPath
    end
    if size then self._iconSize = ssx(size) end
end

-- ── Events ───────────────────────────────────────────────

function PANEL:OnCursorEntered()
    self._hovered = true
    if self._tooltip then self:SetTooltip(self._tooltip) end
end

function PANEL:OnCursorExited()
    self._hovered = false
    self._pressed = false
end

function PANEL:OnMousePressed(mc)
    if mc ~= MOUSE_LEFT or not self._enabled then return end
    self._pressed = true

    -- spawn ripple
    local mx, my = self:CursorPos()
    table.insert(self._ripples, {
        x = mx, y = my,
        life = 0,
        maxR = math.max(self:GetWide(), self:GetTall()) * 1.4,
    })
end

function PANEL:OnMouseReleased(mc)
    if mc ~= MOUSE_LEFT then return end
    self._pressed = false
    if not self._enabled then return end

    local mx, my = self:CursorPos()
    if mx >= 0 and my >= 0 and mx <= self:GetWide() and my <= self:GetTall() then
        if self.DoClick then self:DoClick() end
    end
end

function PANEL:OnRightClick()
    if self.DoRightClick then self:DoRightClick() end
end

-- ── Think / Animate ──────────────────────────────────────

function PANEL:Think()
    local dt = FrameTime() * 10

    -- hover lerp
    local hTarget = (self._hovered and self._enabled) and 1 or 0
    self._hoverAnim = Lerp(dt, self._hoverAnim, hTarget)

    -- press lerp
    local pTarget = (self._pressed and self._enabled) and 1 or 0
    self._pressAnim = Lerp(dt * 1.5, self._pressAnim, pTarget)

    -- ripple aging
    for i = #self._ripples, 1, -1 do
        local r = self._ripples[i]
        r.life = r.life + FrameTime() * 2.8
        if r.life >= 1 then
            table.remove(self._ripples, i)
        end
    end
end

-- ── Paint ────────────────────────────────────────────────

function PANEL:Paint(w, h)
    local st = STYLES[self._style] or STYLES.primary
    local rad = self._radius

    -- pick background color
    local bgCol
    if not self._enabled then
        bgCol = DISABLED_BG
    else
        local base  = st.bg()
        local hover = st.bgHover()
        local press = st.bgPress()
        bgCol = lerpColor(self._hoverAnim, base, hover)
        bgCol = lerpColor(self._pressAnim, bgCol, press)
    end

    -- drop shadow (subtle)
    if self._style == "primary" and self._enabled then
        local sa = Lerp(self._hoverAnim, 40, 70)
        draw.RoundedBox(rad + 1, ssx(1), ssx(2), w - ssx(2), h, Color(0, 0, 0, sa))
    end

    -- main background + border
    if st.border and self._enabled then
        local bc = lerpColor(self._hoverAnim, st.borderColor(), Color(ACCENT.r + 30, ACCENT.g + 30, ACCENT.b + 30, ACCENT.a))
        local bw = 2
        draw.RoundedBox(rad, 0, 0, w, h, bc)
        draw.RoundedBox(math.max(0, rad - 1), bw, bw, w - bw * 2, h - bw * 2, bgCol)
    else
        draw.RoundedBox(rad, 0, 0, w, h, bgCol)
    end

    -- clip for ripple
    if #self._ripples > 0 and self._enabled then
        local sx, sy = self:LocalToScreen(0, 0)
        render.SetScissorRect(sx, sy, sx + w, sy + h, true)
        for _, rp in ipairs(self._ripples) do
            local radius = rp.maxR * rp.life
            local alpha  = 35 * (1 - rp.life)
            draw.RoundedBox(radius, rp.x - radius, rp.y - radius, radius * 2, radius * 2, Color(255, 255, 255, alpha))
        end
        render.SetScissorRect(0, 0, 0, 0, false)
    end

    -- text color
    local txtCol
    if not self._enabled then
        txtCol = DISABLED_TXT
    else
        txtCol = st.text()
        -- slight brightness bump on hover for secondary/ghost
        if self._style ~= "primary" then
            txtCol = lerpColor(self._hoverAnim, txtCol, color_white)
        end
    end

    -- icon + text layout
    local hasIcon = self._icon ~= nil
    local iconW   = hasIcon and (self._iconSize + self._iconGap) or 0
    local font    = self._font

    surface.SetFont(font)
    local tw, th = surface.GetTextSize(self._label)
    local totalW = iconW + tw
    local startX = math.floor((w - totalW) / 2)
    local cy     = math.floor(h / 2)

    -- press offset (subtle push)
    local pushY = math.floor(self._pressAnim * ssx(1))

    -- draw icon
    if hasIcon then
        local is = self._iconSize
        surface.SetDrawColor(txtCol.r, txtCol.g, txtCol.b, txtCol.a)
        surface.SetMaterial(self._icon)
        surface.DrawTexturedRect(startX, cy - is / 2 + pushY, is, is)
    end

    -- draw text
    draw.SimpleText(
        self._label, font,
        startX + iconW, cy + pushY,
        txtCol,
        TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER
    )
end

vgui.Register("LYG:Button", PANEL, "DButton")