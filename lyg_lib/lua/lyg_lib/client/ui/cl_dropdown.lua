--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_lib/lua/lyg_lib/client/ui/cl_dropdown.lua
	trace: addons/lyg_lib/lua/autorun/___loader_lyg_lib.lua:9: in function 'ClientFile'
	addons/lyg_lib/lua/autorun/___loader_lyg_lib.lua:42: in main chunk
]]

local BG_COLOR     = Color(61, 61, 61, 96)
local LINE_COLOR   = Color(60, 60, 65, 255)
local HOVER_COLOR  = Color(EPLIB.Colors.Get("orange").r, EPLIB.Colors.Get("orange").g, EPLIB.Colors.Get("orange").b, 5)
local TEXT_COLOR   = color_white
local PLACEHOLDER  = Color(180, 185, 195)
local BORDER_COLOR = Color(30, 30, 30, 255)
local LYGC = Color(235, 240, 245, 135)

local function ssx(n) return ss and ss(n) or n end
local function getFont(sz)
    if EPLIB and EPLIB.Fonts and EPLIB.Fonts.Get then return EPLIB.Fonts.Get(sz or 8) end
    return (sz and sz >= 10) and "DermaLarge" or "DermaDefault"
end

local PANEL = {}

function PANEL:Init()
    self:SetTall(ssx(34))
    self.Padding    = ssx(10)
    self.ItemH      = ssx(30)
    self.Radius     = 6
    self.Font       = getFont(6)
    self.PlaceTxt   = "Select..."
    self.Value      = nil
    self.Text       = nil
    self.Opened     = false
    self.Items      = {}
    self.MaxVisible = 6

    self.Btn = vgui.Create("DButton", self)
    self.Btn:SetText("")
    self.Btn:SetCursor("hand")
    self.Btn:Dock(FILL)
    self.Btn.Paint = function(btn, w, h)
        draw.RoundedBox(self.Radius, 1, 1, w-2, h-2, BG_COLOR)

        local txt = self.Text or self.PlaceTxt
        local col = self.Text and TEXT_COLOR or PLACEHOLDER
        draw.SimpleText(txt, self.Font, self.Padding, h/2, col, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

        local cx = w - ssx(22)
        local cy = h/2 + ssx(1)
        surface.SetDrawColor(LYGC)

        local function ThickLine(x1, y1, x2, y2, thickness)
            for i = -thickness/2, thickness/2 do
                surface.DrawLine(x1 + i, y1, x2 + i, y2)
                surface.DrawLine(x1, y1 + i, x2, y2 + i)
            end
        end

        ThickLine(cx-6, cy-3, cx, cy+3, 2)
        ThickLine(cx, cy+3, cx+6, cy-3, 2)

    end
    self.Btn.DoClick = function() self:Toggle() end
end

-- API
function PANEL:SetPlaceholder(t) self.PlaceTxt = t or "Select..." end
function PANEL:SetFont(f) self.Font = f or self.Font end
function PANEL:Clear()
    self.Items, self.Value, self.Text = {}, nil, nil
    if IsValid(self.Menu) then self.Menu:Remove() end
    if IsValid(self.screen_canvas) then self.screen_canvas:Remove() end
    self.Opened = false
end
function PANEL:AddOption(text, value)
    table.insert(self.Items, { text = tostring(text or ""), value = value })
end
function PANEL:SetOptions(tab)
    self:Clear()
    for _, o in ipairs(tab or {}) do
        if istable(o) then self:AddOption(o.text, o.value) else self:AddOption(tostring(o), o) end
    end
end
function PANEL:GetSelected() return self.Value, self.Text end
function PANEL:SetSelectedByValue(val)
    for _, it in ipairs(self.Items) do
        if it.value == val then
            self.Value, self.Text = it.value, it.text
            if self.OnSelect then self:OnSelect(self.Value, self.Text) end
            self:InvalidateLayout(true)
            return true
        end
    end
    return false
end

-- Open / Close
function PANEL:Open()
    if self.Opened then return end
    self.Opened = true

    -- canvas plein écran
    self.screen_canvas = vgui.Create("Panel")
    self.screen_canvas:SetSize(ScrW(), ScrH())
    self.screen_canvas:MakePopup()
    self.screen_canvas:SetMouseInputEnabled(true)
    self.screen_canvas:SetKeyboardInputEnabled(false)
    self.screen_canvas.Paint = nil
    self.screen_canvas.OnMousePressed = function()
        self:Close()
    end

    -- menu attaché
    self.Menu = self.screen_canvas:Add("DPanel")
    self.Menu:SetDrawOnTop(true)
    self.Menu.Paint = function(pnl, w, h)
        surface.SetDrawColor(BORDER_COLOR) surface.DrawOutlinedRect(0,0,w,h,1)
        draw.RoundedBox(4, 1, 1, w-2, h-2, BG_COLOR)
    end

    -- scroll
    local scroll = self.Menu:Add("DScrollPanel")
    scroll:Dock(FILL)

    local function paintItem(btn, ww, hh, text, hovered)
        draw.RoundedBox(0, 0, 0, ww, hh, hovered and HOVER_COLOR or BG_COLOR)
        draw.SimpleText(text, self.Font, self.Padding, hh/2, TEXT_COLOR, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end

    for _, it in ipairs(self.Items) do
        local b = scroll:Add("DButton")
        b:SetText("")
        b:SetTall(self.ItemH)
        b:Dock(TOP)
        b._hover = false
        b.Paint = function(btn, w, h) paintItem(btn, w, h, it.text, btn._hover) end
        b.OnCursorEntered = function(btn) btn._hover = true end
        b.OnCursorExited  = function(btn) btn._hover = false end
        b.DoClick = function()
            self.Value, self.Text = it.value, it.text
            if self.OnSelect then self:OnSelect(self.Value, self.Text) end
            self:InvalidateLayout(true)
            self:Close()
        end
    end

    -- calc taille / pos
    local x, y = self:LocalToScreen(0, self:GetTall())
    local w = self:GetWide()
    local h = math.min(#self.Items * self.ItemH, ScrH() * 0.3)
    self.Menu:SetSize(w, h)
    self.Menu:SetPos(x, y)
end

function PANEL:Close()
    if not self.Opened then return end
    self.Opened = false
    if IsValid(self.screen_canvas) then self.screen_canvas:Remove() end
end

function PANEL:Toggle()
    if self.Opened then self:Close() else self:Open() end
end

function PANEL:Paint(w, h) end

vgui.Register("LYG:Dropdown", PANEL, "DPanel")
