--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_staff/lua/epstaff/modules/menu_admin/page/cmd.lua
	trace: addons/lyg_staff/lua/autorun/load_ep_staff.lua:7: in function 'ClientFile'
	addons/lyg_staff/lua/autorun/load_ep_staff.lua:37: in main chunk
]]

local COLORS = EPStaff.COLORS or {
    bg_dark       = Color(13, 13, 13, 157),
    bg_dark_solid = Color(30, 30, 30, 200),
    bg_row_odd    = Color(50, 50, 50, 100),
    bg_header_even = Color(70, 70, 70, 80),
    bg_row_hover  = Color(60, 60, 60, 180),
    orange        = Color(255, 153, 0),
    white         = Color(255, 255, 255),
    text_hint     = Color(214, 214, 214, 159),
    text_gray     = Color(150, 150, 150),
}

local function getFont(sz)
    if  EPLIB.Fonts and EPLIB.Fonts.Get then
        return EPLIB.Fonts.Get(sz or 7, "Gotham Bold", true)
    end
    return "DermaDefault"
end

function EPStaff.MenuCmd(frame)
    local config = {
        {
            name = "Utiles",
            icon = "wrench.png",
            color = Color(52, 152, 219),
            buttons = {
                { name = "100% Vie", icon = "heart.png", desc = "Soigne la cible regardee", func = function()
                    local trace = LocalPlayer():GetEyeTrace()
                    local target = trace.Entity and trace.Entity:IsPlayer() and trace.Entity or LocalPlayer()
                    net.Start("EPStaff:Staff") net.WriteUInt(4, 6) net.WriteEntity(target) net.SendToServer()
                end },
                { name = "150 Kevlar", icon = "shield.png", desc = "Armure a la cible regardee", func = function()
                    local trace = LocalPlayer():GetEyeTrace()
                    local target = trace.Entity and trace.Entity:IsPlayer() and trace.Entity or LocalPlayer()
                    net.Start("EPStaff:Staff") net.WriteUInt(5, 6) net.WriteEntity(target) net.SendToServer()
                end },
                { name = "Supp. voiture", icon = "car.png", desc = "Supprime le vehicule du joueur", func = function()
                    local trace = LocalPlayer():GetEyeTrace()
                    local target = trace.Entity and trace.Entity:IsPlayer() and trace.Entity or LocalPlayer()
                    net.Start("EPStaff:Staff") net.WriteUInt(13, 6) net.WriteEntity(target) net.SendToServer()
                end },
                { name = "Vendre portes", icon = "key.png", desc = "Vend les portes du joueur", func = function()
                    local trace = LocalPlayer():GetEyeTrace()
                    local target = trace.Entity and trace.Entity:IsPlayer() and trace.Entity or LocalPlayer()
                    net.Start("EPStaff:Staff") net.WriteUInt(17, 6) net.WriteEntity(target) net.SendToServer()
                end },
            }
        },
        {
            name = "Staff",
            icon = "shield.png",
            color = Color(231, 76, 60),
            buttons = {
                { name = "Cloak", icon = "eye.png", desc = "Active/desactive l'invisibilite", func = function() RunConsoleCommand("LYG_Staff_Cloak") end },
                { name = "God Mode", icon = "star.png", desc = "Active/desactive le god mode", func = function() RunConsoleCommand("LYG_Staff_God") end },
                { name = "HUD Staff", icon = "monitor.png", desc = "Affiche le HUD staff", func = function() RunConsoleCommand("staffhud") end },
            }
        },
        {
            name = "Autre",
            icon = "settings.png",
            color = Color(46, 204, 113),
            buttons = {
                { name = "Clear Decals", icon = "brush.png", desc = "Nettoie les decals du monde", func = function() RunConsoleCommand("LYG_Staff_Cleardc") end },
                { name = "Stop Sounds", icon = "mute.png", desc = "Arrete tous les sons", func = function() RunConsoleCommand("LYG_Staff_StopSounds") end },
            }
        },
    }

    
    local header = vgui.Create("DPanel", frame)
    header:Dock(TOP)
    header:SetTall(ss(40))
    header:DockMargin(0, 0, 0, ss(5))
    header.Paint = function(_, w, h)
        draw.SimpleText("Commandes", getFont(9), 0, 0, COLORS.white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        draw.SimpleText("Actions rapides staff", getFont(5.5), 0, ss(26), COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
    end

    
    local scroll = vgui.Create("DScrollPanel", frame)
    scroll:Dock(FILL)

    local sbar = scroll:GetVBar()
    sbar:SetHideButtons(true)
    sbar:SetWide(ss(8))
    sbar.Paint = function(_, w, h) draw.RoundedBox(6, 0, 0, w, h, COLORS.bg_dark) end
    sbar.btnGrip.Paint = function(_, w, h) draw.RoundedBox(6, 0, 0, w, h, COLORS.orange) end

    scroll.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, COLORS.bg_dark)
    end

    local rowIdx = 0

    for _, cat in ipairs(config) do
        
        local catHeader = vgui.Create("DPanel", scroll)
        catHeader:Dock(TOP)
        catHeader:SetTall(ss(35))
        catHeader:DockMargin(ss(5), ss(8), ss(12), ss(2))
        catHeader.Paint = function(_, w, h)
            surface.SetDrawColor(cat.color)
            surface.DrawRect(0, h - 1, ss(40), 2)

            local textX = ss(5)
            if cat.icon and LYGLIB.GetMaterial(cat.icon) then
                surface.SetDrawColor(cat.color)
                LYGLIB.DrawMaterial(cat.icon, ss(5), h / 2 - ss(8), ss(16), ss(16))
                textX = ss(28)
            end
            draw.SimpleText(cat.name, getFont(7), textX, h / 2 - ss(3), cat.color, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        end

        
        for _, btnData in ipairs(cat.buttons) do
            rowIdx = rowIdx + 1
            local idx = rowIdx

            local btn = vgui.Create("DButton", scroll)
            btn:Dock(TOP)
            btn:SetTall(ss(45))
            btn:DockMargin(ss(5), ss(2), ss(12), ss(0))
            btn:SetText("")
            btn:SetCursor("hand")

            local hovered = false
            btn.Paint = function(self, w, h)
                local bgColor = hovered and COLORS.bg_row_hover or ((idx % 2 == 0) and COLORS.bg_header_even or COLORS.bg_row_odd)
                draw.RoundedBox(6, 0, 0, w, h, bgColor)

                local iconSz = ss(18)
                local textX = ss(12)
                if btnData.icon and LYGLIB.GetMaterial(btnData.icon) then
                    surface.SetDrawColor(color_white)
                    LYGLIB.DrawMaterial(btnData.icon, ss(12), h / 2 - iconSz / 2, iconSz, iconSz)
                    textX = ss(38)
                end
                draw.SimpleText(btnData.name, getFont(6), textX, ss(12), COLORS.white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
                if btnData.desc then
                    draw.SimpleText(btnData.desc, getFont(4.5), textX, ss(28), COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
                end
            end
            btn.OnCursorEntered = function() hovered = true end
            btn.OnCursorExited = function() hovered = false end
            btn.DoClick = function()
                if btnData.func then btnData.func() end
            end
        end
    end
end