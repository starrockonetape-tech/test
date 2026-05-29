--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_staff/lua/epstaff/modules/menu_admin/page/playerinfo.lua
	trace: addons/lyg_staff/lua/autorun/load_ep_staff.lua:7: in function 'ClientFile'
	addons/lyg_staff/lua/autorun/load_ep_staff.lua:38: in main chunk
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

function EPStaff.MenuPInfo(frame)
    
    local header = vgui.Create("DPanel", frame)
    header:Dock(TOP)
    header:SetTall(ss(40))
    header:DockMargin(0, 0, 0, ss(5))
    header.Paint = function(_, w, h)
        draw.SimpleText("Joueur Hors-Ligne", getFont(9), 0, 0, COLORS.white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        draw.SimpleText("Actions sur un joueur par SteamID64", getFont(5.5), 0, ss(26), COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
    end

    
    local card = vgui.Create("DPanel", frame)
    card:Dock(TOP)
    card:SetTall(ss(300))
    card:DockMargin(0, ss(5), 0, 0)
    card.Paint = function(_, w, h)
        draw.RoundedBox(6, 0, 0, w, h, COLORS.bg_dark)
    end

    
    local sidLabel = vgui.Create("DPanel", card)
    sidLabel:SetPos(ss(15), ss(10))
    sidLabel:SetSize(ss(300), ss(22))
    sidLabel.Paint = function(_, w, h)
        draw.SimpleText("STEAMID64", getFont(5), 0, h / 2, COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end

    
    local sidEntry = vgui.Create("DTextEntry", card)
    sidEntry:SetPos(ss(15), ss(35))
    sidEntry:SetSize(ss(350), ss(35))
    sidEntry:SetPlaceholderText("Entrez un SteamID64...")
    sidEntry:SetFont(getFont(5.5))
    sidEntry:SetTextColor(COLORS.white)
    sidEntry.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, COLORS.bg_dark_solid)
        self:DrawTextEntryText(COLORS.white, COLORS.orange, COLORS.white)
        if self:GetText() == "" then
            draw.SimpleText(self:GetPlaceholderText(), getFont(5.5), ss(10), h / 2, COLORS.text_gray, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        end
    end

    
    local target = LocalPlayer():GetEyeTrace().Entity
    if IsValid(target) and target:IsPlayer() then
        sidEntry:SetText(target:SteamID64())
    end

    
    local actionsLabel = vgui.Create("DPanel", card)
    actionsLabel:SetPos(ss(15), ss(80))
    actionsLabel:SetSize(ss(200), ss(22))
    actionsLabel.Paint = function(_, w, h)
        draw.SimpleText("ACTIONS", getFont(5), 0, h / 2, COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end

    local actions = {
        { name = "Bannir", icon = "ban.png", color = Color(231, 76, 60), func = function()
            local sid = sidEntry:GetText()
            if sid == "" then return end
            EPStaff.OpenBanDialog("Ban : " .. sid, function(text, duration)
                net.Start("InfraBan")
                net.WriteString(sid)
                net.WriteString(text)
                net.WriteUInt(duration, 20)
                net.SendToServer()

                net.Start("EPStaff:Staff")
                net.WriteUInt(9, 6)
                net.WriteString(sid)
                net.WriteString(text)
                net.SendToServer()
            end)
        end },
        { name = "Voir Warns", icon = "folder.png", color = Color(52, 152, 219), func = function()
            local sid = sidEntry:GetText()
            if sid == "" then return end
            RunConsoleCommand("say", "!warn " .. sid)
        end },
        { name = "Ajouter Warn", icon = "warning.png", color = COLORS.orange, func = function()
            local sid = sidEntry:GetText()
            if sid == "" then return end
            EPStaff.OpenInputDialog("Warn : " .. sid, "Raison du warn...", function(text)
                net.Start("EPStaff:Staff")
                net.WriteUInt(7, 6)
                net.WriteString(sid)
                net.WriteString(text)
                net.SendToServer()
            end)
        end },
    }

    local btnY = ss(105)
    for i, act in ipairs(actions) do
        local btn = vgui.Create("DButton", card)
        btn:SetPos(ss(15), btnY)
        btn:SetSize(ss(350), ss(38))
        btn:SetText("")
        btn:SetCursor("hand")

        local hovered = false
        btn.Paint = function(self, w, h)
            local bgColor = hovered and COLORS.bg_row_hover or ((i % 2 == 0) and COLORS.bg_header_even or COLORS.bg_row_odd)
            draw.RoundedBox(6, 0, 0, w, h, bgColor)

            
            surface.SetDrawColor(act.color)
            surface.DrawRect(0, 0, ss(3), h)

            local iconSz = ss(16)
            local textX = ss(12)
            if act.icon and LYGLIB.GetMaterial(act.icon) then
                surface.SetDrawColor(color_white)
                LYGLIB.DrawMaterial(act.icon, ss(12), h / 2 - iconSz / 2, iconSz, iconSz)
                textX = ss(35)
            end
            draw.SimpleText(act.name, getFont(6), textX, h / 2, COLORS.white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        end
        btn.OnCursorEntered = function() hovered = true end
        btn.OnCursorExited = function() hovered = false end
        btn.DoClick = act.func

        btnY = btnY + ss(42)
    end
end