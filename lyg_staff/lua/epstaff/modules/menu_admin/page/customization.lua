--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_staff/lua/epstaff/modules/menu_admin/page/customization.lua
	trace: addons/lyg_staff/lua/autorun/load_ep_staff.lua:7: in function 'ClientFile'
	addons/lyg_staff/lua/autorun/load_ep_staff.lua:40: in main chunk
]]

local COLORS = EPStaff.COLORS or {
    bg_dark_solid = Color(30, 30, 30, 222),
    bg_row_odd    = Color(50, 50, 50, 100),
    bg_row_hover  = Color(60, 60, 60, 180),
    orange        = Color(255, 153, 0),
    white         = Color(255, 255, 255),
    text_hint     = Color(214, 214, 214, 159),
    text_gray     = Color(150, 150, 150),
    divider       = Color(50, 50, 50, 150),
}

local function getFont(sz)
    if EPLIB and EPLIB.Fonts and EPLIB.Fonts.Get then
        return EPLIB.Fonts.Get(sz or 7, "Gotham Bold", true)
    end
    return "DermaDefault"
end

local PREF_FILE = "epstaff_prefs.json"

local DEFAULTS = {
    seat_auto_tp    = true,
    seat_auto_cam   = false,
    seat_auto_close = true,
    cam_auto_close  = true,
    ticket_sound    = true,
}

local function loadPrefs()
    EPStaff.Prefs = table.Copy(DEFAULTS)
    if file.Exists(PREF_FILE, "DATA") then
        local raw = file.Read(PREF_FILE, "DATA")
        if raw then
            local t = util.JSONToTable(raw)
            if t then
                for k, v in pairs(t) do
                    if DEFAULTS[k] ~= nil then
                        EPStaff.Prefs[k] = v
                    end
                end
            end
        end
    end
end

local function savePrefs()
    file.Write(PREF_FILE, util.TableToJSON(EPStaff.Prefs, false))
    net.Start("EPStaff:PrefSync")
    net.WriteString(util.TableToJSON(EPStaff.Prefs, false))
    net.SendToServer()
end

loadPrefs()

hook.Add("InitPostEntity", "EPStaff:PrefSync:Init", function()
    timer.Simple(3, function()
        if not IsValid(LocalPlayer()) then return end
        net.Start("EPStaff:PrefSync")
        net.WriteString(util.TableToJSON(EPStaff.Prefs, false))
        net.SendToServer()
    end)
end)

local CATEGORIES = {
    {
        name  = "Seat",
        color = Color(255, 153, 0),
        items = {
            {
                key   = "seat_auto_tp",
                label = "Teleporter le joueur dans le seat",
                desc  = "Teleporte le joueur (ticket) dans le seat lors d'un claim. Le staff est toujours TP.",
            },
        },
    },
    {
        name  = "Camera",
        color = Color(52, 152, 219),
        items = {
            {
                key   = "cam_auto_close",
                label = "Fermeture auto apres 10 min",
                desc  = "Ferme automatiquement la camera apres 10 minutes d'ouverture",
            },
        },
    },
    {
        name  = "Ticket",
        color = Color(46, 204, 113),
        items = {
            {
                key   = "ticket_sound",
                label = "Son sur nouveau ticket",
                desc  = "Joue un son lors de la reception d'un nouveau ticket",
            },
        },
    },
}

function EPStaff.MenuCustomization(frame)
    local header = vgui.Create("DPanel", frame)
    header:Dock(TOP)
    header:SetTall(ss(40))
    header:DockMargin(0, 0, 0, ss(8))
    header.Paint = function(_, w, h)
        draw.SimpleText("Personnalisation", getFont(9), 0, 0, COLORS.white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        draw.SimpleText("Comportements et preferences staff", getFont(5.5), 0, ss(26), COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
    end

    local scroll = vgui.Create("DScrollPanel", frame)
    scroll:Dock(FILL)
    local sbar = scroll:GetVBar()
    sbar:SetWide(ss(4))
    sbar.Paint      = function(_, w, h) draw.RoundedBox(2, 0, 0, w, h, Color(25, 25, 25)) end
    sbar.btnUp.Paint   = function() end
    sbar.btnDown.Paint = function() end
    sbar.btnGrip.Paint = function(_, w, h) draw.RoundedBox(2, 0, 0, w, h, COLORS.orange) end

    for ci, cat in ipairs(CATEGORIES) do
        local catHdr = vgui.Create("DPanel", scroll)
        catHdr:Dock(TOP)
        catHdr:SetTall(ss(34))
        catHdr:DockMargin(0, ci > 1 and ss(10) or 0, 0, ss(3))
        catHdr.Paint = function(_, w, h)
            draw.RoundedBoxEx(6, 0, 0, w, h, Color(cat.color.r, cat.color.g, cat.color.b, 22), true, true, false, false)
            surface.SetDrawColor(cat.color)
            surface.DrawRect(0, h - ss(2), w, ss(2))
            draw.SimpleText(cat.name, getFont(7), ss(12), h / 2, cat.color, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        end

        for _, item in ipairs(cat.items) do
            local capturedKey = item.key
            local row = vgui.Create("DPanel", scroll)
            row:Dock(TOP)
            row:SetTall(ss(52))
            row:DockMargin(0, 0, 0, ss(2))
            row._hover = 0
            row.Think  = function(self)
                self._hover = Lerp(FrameTime() * 10, self._hover, self:IsHovered() and 1 or 0)
            end
            row.Paint  = function(self, w, h)
                draw.RoundedBox(4, 0, 0, w, h, Color(45, 45, 50, math.floor(80 + self._hover * 50)))
                draw.SimpleText(item.label, getFont(6.5), ss(14), ss(13), COLORS.white,     TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
                draw.SimpleText(item.desc,  getFont(4.5), ss(14), ss(31), COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
            end

            local toggle = vgui.Create("DButton", row)
            toggle:Dock(RIGHT)
            toggle:DockMargin(ss(12), ss(13), ss(14), ss(13))
            toggle:SetWide(ss(56))
            toggle:SetText("")
            toggle:SetCursor("hand")
            toggle._lerp = (EPStaff.Prefs and EPStaff.Prefs[capturedKey]) and 1 or 0
            toggle.Think = function(self)
                local target = (EPStaff.Prefs and EPStaff.Prefs[capturedKey]) and 1 or 0
                self._lerp   = Lerp(FrameTime() * 10, self._lerp, target)
            end
            toggle.Paint = function(self, w, h)
                local r  = math.floor(Lerp(self._lerp, 55, 46))
                local g  = math.floor(Lerp(self._lerp, 55, 204))
                local b  = math.floor(Lerp(self._lerp, 55, 113))
                draw.RoundedBox(h / 2, 0, 0, w, h, Color(r, g, b, 220))
                local kd = h - ss(4)
                local kx = math.floor(Lerp(self._lerp, ss(2), w - kd - ss(2)))
                draw.RoundedBox(kd / 2, kx, ss(2), kd, kd, color_white)
            end
            toggle.DoClick = function()
                if not EPStaff.Prefs then return end
                EPStaff.Prefs[capturedKey] = not EPStaff.Prefs[capturedKey]
                savePrefs()
            end
        end
    end
end
