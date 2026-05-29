--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_staff/lua/epstaff/modules/menu_admin/main.lua
	trace: addons/lyg_staff/lua/autorun/load_ep_staff.lua:7: in function 'ClientFile'
	addons/lyg_staff/lua/autorun/load_ep_staff.lua:35: in main chunk
]]

local COLORS = {
    bg_dark       = Color(13, 13, 13, 157),
    bg_dark_solid = Color(30, 30, 30, 200),
    bg_sidebar    = Color(20, 20, 20, 220),
    bg_content    = Color(20, 20, 20, 120),
    bg_row_odd    = Color(50, 50, 50, 100),
    bg_row_hover  = Color(60, 60, 60, 180),
    orange        = Color(255, 153, 0),
    white         = Color(255, 255, 255),
    text_hint     = Color(214, 214, 214, 159),
    text_gray     = Color(150, 150, 150),
    divider       = Color(50, 50, 50, 150),
}

EPStaff.COLORS = COLORS

local function getFont(sz)
    if  EPLIB.Fonts and EPLIB.Fonts.Get then
        return EPLIB.Fonts.Get(sz or 7, "Gotham Bold", true)
    end
    return "DermaDefault"
end

hook.Add("OnPlayerChat", "EPStaff_OpenMenu", function(ply, text)
    if text:lower() ~= "!menu" or ply ~= LocalPlayer() then return end

    if team.GetName(ply:Team()) == "Staff" or ply:GetNWInt("StaffRank", 0) >= 9 then
        EPStaff.openAdminMenu()
        return true
    end
end)

function EPStaff.openAdminMenu()
    if IsValid(EPStaff._menuFrame) then EPStaff._menuFrame:Remove() end

    local frame = vgui.Create("LYG:Panel")
    frame:SetHeader("LYG Staff")
    frame:SetFrameSize(1200, 700)
    EPStaff._menuFrame = frame

    local frameW, frameH = ss(1200), ss(700)
    local sideW = ss(200)

    frame.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, COLORS.bg_dark)
        
        surface.SetDrawColor(color_white)
        LYGLIB.DrawMaterial("skull_800.png", ss(15), ss(15), ss(40), ss(40))
        draw.SimpleText("LYG Staff", getFont(9.5), ss(65), ss(24), COLORS.orange, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText("Panel d'administration", getFont(6.5), ss(65), ss(47), COLORS.white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        
        surface.SetDrawColor(COLORS.divider)
        surface.DrawLine(ss(10), ss(70), w - ss(10), ss(70))
    end



    
    local sidebar = vgui.Create("DPanel", frame)
    sidebar:SetPos(ss(10), ss(80))
    sidebar:SetSize(sideW, frameH - ss(90))
    sidebar.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, COLORS.bg_dark_solid)
    end

    
    local content = vgui.Create("DPanel", frame)
    content:SetPos(sideW + ss(20), ss(80))
    content:SetSize(frameW - sideW - ss(30), frameH - ss(90))
    content.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, COLORS.bg_dark_solid)
    end

    local activeFrame = nil
    local activeBtn = nil

    local buttonConfig = {
        { icon = "people",   name = "Joueurs",          desc = "Liste des joueurs en ligne",         func = function(p) EPStaff.MenuPlayer(p) end },
        { icon = "walk",    name = "Hors-ligne",        desc = "Actions par SteamID64",               func = function(p) EPStaff.MenuPInfo(p) end },
        { icon = "bag",     name = "Armes",             desc = "Equipement AdminG",                   func = function(p) EPStaff.MenuAdming(p) end },
        { icon = "key",     name = "Commandes",         desc = "Actions rapides staff",               func = function(p) EPStaff.MenuCmd(p) end },
        { icon = "settings", name = "Personnalisation", desc = "Preferences staff",  func = function(p) EPStaff.MenuCustomization(p) end },
    }

    local buttons = {}

    for i, config in ipairs(buttonConfig) do
        local btn = vgui.Create("DButton", sidebar)
        btn:Dock(TOP)
        btn:DockMargin(ss(5), i == 1 and ss(5) or 0, ss(5), ss(2))
        btn:SetTall(ss(50))
        btn:SetText("")
        btn:SetCursor("hand")

        btn._hover = 0
        btn._active = false

        btn.Think = function(self)
            local target = (self:IsHovered() or self._active) and 1 or 0
            self._hover = Lerp(FrameTime() * 12, self._hover, target)
        end

        btn.Paint = function(self, w, h)
            if self._active then
                draw.RoundedBox(6, 0, 0, w, h, Color(COLORS.orange.r, COLORS.orange.g, COLORS.orange.b, 30))
            elseif self._hover > 0.01 then
                draw.RoundedBox(6, 0, 0, w, h, Color(255, 255, 255, math.floor(self._hover * 20)))
            end

            local iconCol = self._active and COLORS.orange or Color(255, 255, 255, math.floor(Lerp(self._hover, 159, 255)))
            if config.icon and LYGLIB.GetMaterial(config.icon .. ".png") then
                surface.SetDrawColor(iconCol)
                LYGLIB.DrawMaterial(config.icon .. ".png", ss(12), h / 2 - ss(10), ss(20), ss(20))
            end

            local txtCol = self._active and COLORS.white or Color(255, 255, 255, math.floor(Lerp(self._hover, 159, 255)))
            draw.SimpleText(config.name, getFont(6.5), ss(42), h / 2 - ss(5), txtCol, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            draw.SimpleText(config.desc, getFont(4.5), ss(42), h / 2 + ss(8), COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        end

        btn.DoClick = function()
            if activeBtn then activeBtn._active = false end
            btn._active = true
            activeBtn = btn

            if IsValid(activeFrame) then activeFrame:Remove() end

            activeFrame = vgui.Create("DPanel", content)
            activeFrame:Dock(FILL)
            activeFrame:DockMargin(ss(10), ss(10), ss(10), ss(10))
            activeFrame.Paint = function() end

            timer.Simple(0, function()
                if IsValid(activeFrame) then
                    config.func(activeFrame)
                end
            end)
        end

        buttons[i] = btn
    end

    
    local infoPanel = vgui.Create("DPanel", sidebar)
    infoPanel:Dock(BOTTOM)
    infoPanel:SetTall(ss(50))
    infoPanel:DockMargin(ss(5), 0, ss(5), ss(5))
    infoPanel.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, COLORS.bg_row_odd)
        local ply = LocalPlayer()
        if not IsValid(ply) then return end
        draw.SimpleText(ply:Nick(), getFont(6), ss(10), h / 2 - ss(5), COLORS.white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        local rankText = ply:GetNWInt("StaffRank", 0) >= 9 and "Admin" or "Staff"
        draw.SimpleText(rankText, getFont(5), ss(10), h / 2 + ss(8), COLORS.orange, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end

    
    if buttons[1] then
        buttons[1]:DoClick()
    end

    timer.Simple(800, function()
        if IsValid(frame) then frame:Remove() end
    end)
end



