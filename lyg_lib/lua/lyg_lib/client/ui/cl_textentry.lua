--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_lib/lua/lyg_lib/client/ui/cl_textentry.lua
	trace: addons/lyg_lib/lua/autorun/___loader_lyg_lib.lua:9: in function 'ClientFile'
	addons/lyg_lib/lua/autorun/___loader_lyg_lib.lua:40: in main chunk
]]

local ACCENT       = EPLIB.Colors.Get("orange") or Color(235, 145, 50)
local BG_COLOR     = Color(61, 61, 61, 96)
local BG_FOCUS     = Color(70, 70, 75, 130)
local BORDER_IDLE  = Color(70, 70, 75, 180)
local BORDER_FOCUS = ACCENT
local BORDER_ERR   = Color(220, 60, 60)
local TEXT_COLOR   = Color(235, 240, 245)
local PLACEHOLDER  = Color(150, 155, 165, 160)
local LABEL_COLOR  = Color(180, 185, 195, 220)
local DISABLED_BG  = Color(45, 45, 48, 120)
local DISABLED_TXT = Color(120, 120, 125, 150)
local CLEAR_COL    = Color(180, 185, 195, 120)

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
        Lerp(t, a.a, b.a)
    )
end

-- ── Panel ────────────────────────────────────────────────

local PANEL = {}

function PANEL:Init()
    self:SetTall(ssx(50))
    self:SetCursor("beam")

    -- config
    self._label       = nil        -- optional floating label
    self._placeholder = "Type..."
    self._radius      = 6
    self._maxLen      = 0          -- 0 = unlimited
    self._numeric     = false
    self._password    = false
    self._multiline   = false
    self._enabled     = true
    self._error       = nil        -- string or nil
    self._showClear   = false      -- clear button
    self._icon        = nil        -- left icon (Material)
    self._iconSize    = ssx(16)

    -- fonts
    self._font      = getFont(6, true)
    self._fontLabel  = getFont(5, true)
    self._fontErr    = getFont(5, false)

    -- layout
    self._padX  = ssx(6)
    self._padY  = ssx(2)

    -- animation
    self._focusAnim  = 0
    self._hoverAnim  = 0
    self._errorAnim  = 0
    self._focused    = false
    self._hovered    = false

    -- inner DTextEntry
    self:_CreateEntry()
end

-- ── Internal entry ───────────────────────────────────────

function PANEL:_CreateEntry()
    if IsValid(self._entry) then self._entry:Remove() end

    local me = self
    self._entry = vgui.Create("DTextEntry", self)
    self._entry:SetFont(self._font)
    self._entry:SetTextColor(TEXT_COLOR)
    self._entry:SetCursorColor(TEXT_COLOR)
    self._entry:SetHighlightColor(Color(ACCENT.r, ACCENT.g, ACCENT.b, 80))
    self._entry:SetDrawBackground(false)
    self._entry:SetAllowNonAsciiCharacters(true)

    self._entry.OnGetFocus = function()
        me._focused = true
        if me.OnGetFocus then me:OnGetFocus() end
    end

    self._entry.OnLoseFocus = function(s)
        me._focused = false
        if me.OnLoseFocus then me:OnLoseFocus(s:GetValue()) end
    end

    self._entry.OnChange = function(s)
        -- max length
        if me._maxLen > 0 and #s:GetValue() > me._maxLen then
            s:SetText(string.sub(s:GetValue(), 1, me._maxLen))
            s:SetCaretPos(me._maxLen)
        end
        if me.OnChange then me:OnChange(s:GetValue()) end
    end

    self._entry.OnEnter = function(s)
        if me.OnEnter then me:OnEnter(s:GetValue()) end
    end

    self._entry.OnKeyCode = function(s, key)
        if me.OnKeyCode then me:OnKeyCode(key) end
    end

    -- clear button
    self._clearBtn = vgui.Create("DButton", self)
    self._clearBtn:SetText("")
    self._clearBtn:SetCursor("hand")
    self._clearBtn:SetSize(ssx(20), ssx(20))
    self._clearBtn:SetVisible(false)
    self._clearBtn.Paint = function(btn, w, h)
        local hov = btn:IsHovered()
        local col = hov and TEXT_COLOR or CLEAR_COL
        local cx, cy = w / 2, h / 2
        local s = ssx(4)
        surface.SetDrawColor(col)
        -- X shape: two thick lines
        for i = -1, 1 do
            surface.DrawLine(cx - s + i, cy - s, cx + s + i, cy + s)
            surface.DrawLine(cx + s + i, cy - s, cx - s + i, cy + s)
        end
    end
    self._clearBtn.DoClick = function()
        me._entry:SetText("")
        me._entry:RequestFocus()
        if me.OnChange then me:OnChange("") end
        if me.OnClear then me:OnClear() end
    end
end

-- ── Public API ───────────────────────────────────────────

function PANEL:SetLabel(t)         self._label = t end
function PANEL:GetLabel()          return self._label end
function PANEL:SetPlaceholder(t)   self._placeholder = t or "" end
function PANEL:SetFont(f)          self._font = f; if IsValid(self._entry) then self._entry:SetFont(f) end end
function PANEL:SetLabelFont(f)     self._fontLabel = f end
function PANEL:SetMaxLength(n)     self._maxLen = math.max(0, tonumber(n) or 0) end
function PANEL:SetRadius(r)        self._radius = math.max(0, tonumber(r) or 6) end
function PANEL:SetShowClear(b)     self._showClear = b end

function PANEL:SetNumeric(b)
    self._numeric = b
    if IsValid(self._entry) then self._entry:SetNumeric(b) end
end

function PANEL:SetPassword(b)
    self._password = b
    if IsValid(self._entry) then
        self._entry:SetUpdateOnType(true)
    end
end

function PANEL:SetMultiline(b)
    self._multiline = b
    if IsValid(self._entry) then self._entry:SetMultiline(b) end
end

function PANEL:SetEnabled(b)
    self._enabled = b
    if IsValid(self._entry) then self._entry:SetEnabled(b) end
end

function PANEL:IsEnabled()
    return self._enabled
end

function PANEL:SetError(msg)
    self._error = msg  -- nil to clear
end

function PANEL:GetError()
    return self._error
end

function PANEL:SetIcon(matOrPath, size)
    if isstring(matOrPath) then
        self._icon = Material(matOrPath, "smooth mips")
    else
        self._icon = matOrPath
    end
    if size then self._iconSize = ssx(size) end
end

function PANEL:SetValue(t)
    if IsValid(self._entry) then self._entry:SetText(tostring(t or "")) end
end

function PANEL:GetValue()
    if IsValid(self._entry) then return self._entry:GetValue() end
    return ""
end

function PANEL:RequestFocus()
    if IsValid(self._entry) then self._entry:RequestFocus() end
end

function PANEL:HasFocus()
    return IsValid(self._entry) and self._entry:HasFocus()
end

-- ── Layout ───────────────────────────────────────────────

function PANEL:PerformLayout(w, h)
    local px = self._padX
    local hasLabel = self._label and self._label ~= ""
    local labelH   = hasLabel and ssx(14) or 0

    local iconOff = self._icon and (self._iconSize + ssx(6)) or 0
    local clearOff = self._showClear and ssx(24) or 0

    local ex = px + iconOff
    local ey = labelH + self._padY
    local ew = w - ex - px - clearOff
    local eh = h - ey - self._padY

    if IsValid(self._entry) then
        self._entry:SetPos(ex, ey)
        self._entry:SetSize(ew, eh)
    end

    if IsValid(self._clearBtn) then
        self._clearBtn:SetPos(w - px - ssx(20), h / 2 - ssx(10))
    end
end

-- ── Events ───────────────────────────────────────────────

function PANEL:OnCursorEntered() self._hovered = true end
function PANEL:OnCursorExited()  self._hovered = false end

function PANEL:OnMousePressed(mc)
    if mc == MOUSE_LEFT and self._enabled then
        self:RequestFocus()
    end
end

-- ── Think / Animate ──────────────────────────────────────

function PANEL:Think()
    local dt = FrameTime() * 12

    local fTarget = self._focused and 1 or 0
    self._focusAnim = Lerp(dt, self._focusAnim, fTarget)

    local hTarget = (self._hovered and self._enabled) and 1 or 0
    self._hoverAnim = Lerp(dt, self._hoverAnim, hTarget)

    local eTarget = self._error and 1 or 0
    self._errorAnim = Lerp(dt, self._errorAnim, eTarget)

    -- show/hide clear button
    if IsValid(self._clearBtn) then
        local show = self._showClear and self._enabled and self:GetValue() ~= ""
        self._clearBtn:SetVisible(show)
    end

    -- password masking
    if self._password and IsValid(self._entry) then
        local real = self._entry:GetValue()
        -- store real text in hidden field
        if not self._realText or self._realText ~= real then
            self._realText = real
        end
    end
end

-- ── Paint ────────────────────────────────────────────────

function PANEL:Paint(w, h)
    local rad = self._radius
    local hasLabel = self._label and self._label ~= ""

    -- background + border colors
    local bg = self._enabled and lerpColor(self._focusAnim, BG_COLOR, BG_FOCUS) or DISABLED_BG

    local borderCol
    if not self._enabled then
        borderCol = BORDER_IDLE
    else
        borderCol = lerpColor(self._focusAnim, BORDER_IDLE, BORDER_FOCUS)
        if self._error then
            borderCol = lerpColor(self._errorAnim, borderCol, BORDER_ERR)
        end
    end

    -- clean rounded border: outer = border color, inner = background
    local bw = (self._focusAnim > 0.5 or self._error) and 2 or 1
    draw.RoundedBox(rad, 0, 0, w, h, borderCol)
    draw.RoundedBox(math.max(0, rad - 1), bw, bw, w - bw * 2, h - bw * 2, bg)

    -- focus underline accent (bottom edge)
    if self._focusAnim > 0.01 and self._enabled then
        local accentCol = self._error and BORDER_ERR or ACCENT
        local lineW = (w - rad * 2) * self._focusAnim
        local lineX = rad + (w - rad * 2 - lineW) / 2
        surface.SetDrawColor(accentCol.r, accentCol.g, accentCol.b, 255 * self._focusAnim)
        surface.DrawRect(lineX, h - 2, lineW, 2)
    end

    -- icon
    if self._icon then
        local is = self._iconSize
        local ix = self._padX
        local iy = h / 2 - is / 2
        if hasLabel then iy = iy + ssx(4) end
        local iconAlpha = self._enabled and 200 or 100
        surface.SetDrawColor(TEXT_COLOR.r, TEXT_COLOR.g, TEXT_COLOR.b, iconAlpha)
        surface.SetMaterial(self._icon)
        surface.DrawTexturedRect(ix, iy, is, is)
    end

    -- label (top-left, small)
    if hasLabel then
        local lx = self._padX + (self._icon and (self._iconSize + ssx(6)) or 0)
        local labelCol = self._enabled and LABEL_COLOR or DISABLED_TXT
        if self._focusAnim > 0.01 then
            labelCol = lerpColor(self._focusAnim, labelCol, ACCENT)
        end
        draw.SimpleText(self._label, self._fontLabel, lx, ssx(4), labelCol, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
    end

    -- placeholder
    if self:GetValue() == "" and not self._focused then
        local px = self._padX + (self._icon and (self._iconSize + ssx(6)) or 0)
        local py = h / 2
        if hasLabel then py = py + ssx(4) end
        draw.SimpleText(self._placeholder, self._font, px, py, PLACEHOLDER, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end

    -- error message (below)
    if self._error and self._errorAnim > 0.05 then
        local eAlpha = 255 * self._errorAnim
        draw.SimpleText(self._error, self._fontErr, self._padX, h + ssx(2), Color(BORDER_ERR.r, BORDER_ERR.g, BORDER_ERR.b, eAlpha), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
    end

    -- character counter (bottom right)
    if self._maxLen > 0 and self._enabled then
        local cur = #self:GetValue()
        local col = cur >= self._maxLen and BORDER_ERR or LABEL_COLOR
        draw.SimpleText(cur .. "/" .. self._maxLen, self._fontErr, w - self._padX, h + ssx(2), col, TEXT_ALIGN_RIGHT, TEXT_ALIGN_TOP)
    end
end

vgui.Register("LYG:TextEntry", PANEL, "DPanel")