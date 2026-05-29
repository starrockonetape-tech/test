--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_staff/lua/epstaff/modules/menu_admin/page/player.lua
	trace: addons/lyg_staff/lua/autorun/load_ep_staff.lua:7: in function 'ClientFile'
	addons/lyg_staff/lua/autorun/load_ep_staff.lua:39: in main chunk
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

local highlightedPlayers = {}

hook.Add("PreDrawHalos", "EPStaff:HighlightPlayersHalo", function()
    for playerID, _ in pairs(highlightedPlayers) do
        local playerEntity = player.GetBySteamID64(playerID)
        if IsValid(playerEntity) then
            halo.Add({playerEntity}, Color(255, 0, 0), 1, 1, 1, true, true)
        end
    end
end)


local function OpenPlayerActions(ply)
    if not IsValid(ply) then return end

    local frame = vgui.Create("LYG:Panel")
    frame:SetHeader("Actions - " .. ply:Nick())
    frame:SetFrameSize(600, 560)

    local scroll = vgui.Create("DScrollPanel", frame)
    scroll:SetPos(ss(15), ss(55))
    scroll:SetSize(frame:GetWide() - ss(30), frame:GetTall() - ss(70))

    local sbar = scroll:GetVBar()
    sbar:SetHideButtons(true)
    sbar:SetWide(ss(8))
    sbar.Paint = function(_, w, h) draw.RoundedBox(6, 0, 0, w, h, COLORS.bg_dark) end
    sbar.btnGrip.Paint = function(_, w, h) draw.RoundedBox(6, 0, 0, w, h, COLORS.orange) end

    
    local search = vgui.Create("LYG:TextEntry", scroll)
    search:Dock(TOP)
    search:DockMargin(0, 0, 0, ss(10))
    search:SetTall(ss(40))
    search:SetPlaceholder("Rechercher une action...")
    search:SetShowClear(true)

    local categories = {
        {
            name = "Navigation",
            color = Color(52, 152, 219),
            actions = {
                { name = "Teleporter",    icon = "arrow-forward", func = function() net.Start("EPStaff:Staff") net.WriteUInt(1, 6) net.WriteEntity(ply) net.SendToServer() end },
                { name = "Return",        icon = "arrow-back",  func = function() net.Start("EPStaff:Staff") net.WriteUInt(2, 6) net.WriteEntity(ply) net.SendToServer() end },
                { name = "Goto",          icon = "arrow-forward",    func = function() net.Start("EPStaff:Staff") net.WriteUInt(10, 6) net.WriteEntity(ply) net.SendToServer() end },
                { name = "Spectate",      icon = "eye",         func = function() RunConsoleCommand("say", "/spectate " .. ply:UserID()) end },
                { name = "Camera",        icon = "eye",         func = function() EPStaff.OpenCamView(ply) end },
            }
        },
        {
            name = "Infos",
            color = Color(155, 89, 182),
            actions = {
                { name = "Copier SteamID64", icon = "copy", func = function() SetClipboardText(ply:SteamID64()) end },
                { name = "Copier SteamID32", icon = "copy", func = function() SetClipboardText(ply:SteamID()) end },
                { name = "Copier UserID",    icon = "copy", func = function() SetClipboardText(tostring(ply:UserID())) end },
                { name = "Detourage",        icon = "eye",  func = function()
                    local pid = ply:SteamID64()
                    highlightedPlayers[pid] = not highlightedPlayers[pid] or nil
                end },
            }
        },
        {
            name = "Moderation",
            color = Color(231, 76, 60),
            actions = {
                { name = "Jail", icon = "lock-open", func = function()
                    EPStaff.OpenInputDialog("Jail : " .. ply:Nick(), "Raison du jail...", function(text)
                        net.Start("EPStaff:Staff") net.WriteUInt(3, 6) net.WriteEntity(ply) net.WriteString(text) net.SendToServer()
                    end)
                end },
                { name = "Warn", icon = "warning", func = function()
                    EPStaff.OpenInputDialog("Warn : " .. ply:Nick(), "Raison du warn...", function(text)
                        net.Start("EPStaff:Staff") net.WriteUInt(7, 6) net.WriteString(ply:SteamID64()) net.WriteString(text) net.SendToServer()
                    end)
                end },
                { name = "Voir les Warns", icon = "folder", func = function() RunConsoleCommand("say", "!warn " .. ply:SteamID64()) end },
                { name = "Ban", icon = "close-circle", func = function()
                    EPStaff.OpenBanDialog("Ban : " .. ply:Nick(), function(text, duration)
                        net.Start("InfraBan") net.WriteString(ply:SteamID64()) net.WriteString(text) net.WriteUInt(duration, 20) net.SendToServer()
                        net.Start("EPStaff:Staff") net.WriteUInt(9, 6) net.WriteString(ply:SteamID64()) net.WriteString(text) net.SendToServer()
                    end)
                end },
                { name = "Freeze",  icon = "pause", func = function() net.Start("EPStaff:Staff") net.WriteUInt(12, 6) net.WriteEntity(ply) net.SendToServer() end },
                { name = "Kick",    icon = "exit",     func = function() net.Start("EPStaff:Staff") net.WriteUInt(14, 6) net.WriteEntity(ply) net.SendToServer() end },
            }
        },
        {
            name = "Autre",
            color = Color(46, 204, 113),
            actions = {
                { name = "Heal",           icon = "heart",    func = function() net.Start("EPStaff:Staff") net.WriteUInt(4, 6) net.WriteEntity(ply) net.SendToServer() end },
                { name = "Armure",         icon = "shield",   func = function() net.Start("EPStaff:Staff") net.WriteUInt(5, 6) net.WriteEntity(ply) net.SendToServer() end },
                { name = "Kill",           icon = "close",    func = function() net.Start("EPStaff:Staff") net.WriteUInt(15, 6) net.WriteEntity(ply) net.SendToServer() end },
                { name = "Respawn",        icon = "refresh", func = function() net.Start("EPStaff:Staff") net.WriteUInt(16, 6) net.WriteEntity(ply) net.SendToServer() end },
                { name = "Supp. voiture",  icon = "car",    func = function() net.Start("EPStaff:Staff") net.WriteUInt(13, 6) net.WriteEntity(ply) net.SendToServer() end },
                { name = "Printer Logs",   icon = "folder",        func = function() RunConsoleCommand("ep_printer_logs", ply:SteamID64()) end },
                { name = "Remboursement", icon = "folder-open",       func = function() EPStaff.OpenRefundPanel(ply) end },
                { name = "Inventaire", icon = "briefcase",       func = function() EPStaff.OpenInventoryPanel(ply) end },
                { name = "SetTeam", icon = "people", func = function()
                    EPStaff.OpenSetTeamDialog(ply)
                end },
            }
        },
    }

    local function BuildActions(filter)
        scroll:Clear()
        filter = string.lower(filter or "")

        
        search = vgui.Create("LYG:TextEntry", scroll)
        search:Dock(TOP)
        search:DockMargin(0, 0, 0, ss(10))
        search:SetTall(ss(40))
        search:SetPlaceholder("Rechercher une action...")
        search:SetShowClear(true)

        for catIdx, cat in ipairs(categories) do
            local filteredActions = {}
            for _, act in ipairs(cat.actions) do
                if filter == "" or string.find(string.lower(act.name), filter, 1, true) then
                    table.insert(filteredActions, act)
                end
            end

            if #filteredActions == 0 then continue end

            
            local catLabel = vgui.Create("DPanel", scroll)
            catLabel:Dock(TOP)
            catLabel:DockMargin(0, catIdx == 1 and 0 or ss(10), 0, ss(8))
            catLabel:SetTall(ss(28))
            catLabel.Paint = function(_, w, h)
                surface.SetDrawColor(cat.color)
                surface.DrawRect(0, h - 1, ss(40), 2)
                draw.SimpleText(cat.name, getFont(6), ss(2), h / 2, cat.color, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            end

            
            local btnPanel = vgui.Create("DPanel", scroll)
            btnPanel:Dock(TOP)
            btnPanel:DockMargin(0, 0, 0, 0)
            btnPanel.Paint = function() end

            local btnW = ss(150)
            local btnH = ss(36)
            local spacing = ss(8)
            local panelW = scroll:GetWide()
            local colsPerRow = math.floor((panelW - ss(10)) / (btnW + spacing))
            
            if colsPerRow < 1 then colsPerRow = 1 end

            btnPanel:SetTall(ss(40) * math.ceil(#filteredActions / colsPerRow))

            for idx, act in ipairs(filteredActions) do
                local btn = vgui.Create("DButton", btnPanel)
                btn:SetText("")
                btn:SetCursor("hand")
                btn:SetSize(btnW, btnH)
                local hovered = false

                local col = (idx - 1) % colsPerRow
                local row = math.floor((idx - 1) / colsPerRow)
                btn:SetPos(col * (btnW + spacing) + ss(5), row * (btnH + spacing) + ss(2))

                btn.Paint = function(self, w, h)
                    local bgColor = hovered and COLORS.bg_row_hover or COLORS.bg_row_odd
                    draw.RoundedBox(4, 0, 0, w, h, bgColor)

                    local iconSz = ss(16)
                    local textX = ss(10)

                    if act.icon and LYGLIB.GetMaterial(act.icon..".png") then
                        surface.SetDrawColor(color_white)
                        LYGLIB.DrawMaterial(act.icon..".png", ss(10), h / 2 - iconSz / 2, iconSz, iconSz)
                        textX = ss(32)
                    end

                    draw.SimpleText(act.name, getFont(5), textX, h / 2, COLORS.white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
                end
                btn.OnCursorEntered = function() hovered = true end
                btn.OnCursorExited = function() hovered = false end
                btn.DoClick = function()
                    act.func()
                    if IsValid(frame) then frame:Close() end
                end
            end
        end
    end

    BuildActions("")

    search.OnChange = function(_, val)
        BuildActions(val)
    end
end



function EPStaff.OpenSetTeamDialog(ply)
    if not IsValid(ply) then return end

    local dlg = vgui.Create("LYG:Panel")
    dlg:SetHeader("SetTeam - " .. ply:Nick())
    dlg:SetFrameSize(380, 200)

    local dd = vgui.Create("LYG:Dropdown", dlg)
    dd:SetPos(ss(20), ss(60))
    dd:SetSize(dlg:GetWide() - ss(40), ss(40))
    dd:SetPlaceholder("Selectionner un metier...")

    local options = {}
    if RPExtraTeams then
        for k, jobData in ipairs(RPExtraTeams) do
            table.insert(options, { text = jobData.name, value = k })
        end
    else
        for teamID, tData in pairs(team.GetAllTeams()) do
            table.insert(options, { text = tData.Name, value = teamID })
        end
    end
    dd:SetOptions(options)

    local confirmBtn = vgui.Create("LYG:Button", dlg)
    confirmBtn:SetPos(ss(20), ss(120))
    confirmBtn:SetSize(dlg:GetWide() - ss(40), ss(40))
    confirmBtn:SetLabel("Valider")
    confirmBtn:SetButtonStyle("primary")
    confirmBtn.DoClick = function()
        local val = dd:GetSelected()
        if not val then return end
        net.Start("EPStaff:Staff")
        net.WriteUInt(11, 6)
        net.WriteEntity(ply)
        net.WriteUInt(val, 16)
        net.SendToServer()
        dlg:Close()
    end
end



function EPStaff.OpenInputDialog(title, placeholder, callback)
    local dlg = vgui.Create("LYG:Panel")
    dlg:SetHeader(title)
    dlg:SetFrameSize(420, 190)

    local te = vgui.Create("LYG:TextEntry", dlg)
    te:SetPos(ss(20), ss(60))
    te:SetSize(dlg:GetWide() - ss(40), ss(45))
    te:SetLabel("Raison")
    te:SetPlaceholder(placeholder or "Entrez une raison...")
    te:SetMaxLength(200)

    local confirmBtn = vgui.Create("LYG:Button", dlg)
    confirmBtn:SetPos(ss(20), ss(125))
    confirmBtn:SetSize(dlg:GetWide() - ss(40), ss(40))
    confirmBtn:SetLabel("Valider")
    confirmBtn:SetButtonStyle("primary")
    confirmBtn.DoClick = function()
        local val = te:GetValue()
        if val == "" then return end
        if callback then callback(val) end
        dlg:Close()
    end
end



function EPStaff.OpenBanDialog(title, callback)
    local dlg = vgui.Create("LYG:Panel")
    dlg:SetHeader(title)
    dlg:SetFrameSize(420, 280)

    local te = vgui.Create("LYG:TextEntry", dlg)
    te:SetPos(ss(20), ss(60))
    te:SetSize(dlg:GetWide() - ss(40), ss(45))
    te:SetLabel("Raison")
    te:SetPlaceholder("Raison du ban...")
    te:SetMaxLength(200)

    local durationEntry = vgui.Create("LYG:TextEntry", dlg)
    durationEntry:SetPos(ss(20), ss(120))
    durationEntry:SetSize(ss(160), ss(45))
    durationEntry:SetLabel("Duree")
    durationEntry:SetPlaceholder("1")
    durationEntry:SetNumeric(true)

    local unitDD = vgui.Create("LYG:Dropdown", dlg)
    unitDD:SetPos(ss(200), ss(125))
    unitDD:SetSize(dlg:GetWide() - ss(220), ss(40))
    unitDD:SetPlaceholder("Unite...")
    unitDD:SetOptions({
        { text = "Minutes",  value = 1 },
        { text = "Heures",   value = 60 },
        { text = "Jours",    value = 1440 },
        { text = "Ans",      value = 525600 },
    })
    unitDD:SetSelectedByValue(1440)

    local confirmBtn = vgui.Create("LYG:Button", dlg)
    confirmBtn:SetPos(ss(20), ss(190))
    confirmBtn:SetSize(dlg:GetWide() - ss(40), ss(40))
    confirmBtn:SetLabel("Bannir")
    confirmBtn:SetButtonStyle("primary")
    confirmBtn.DoClick = function()
        local reason = te:GetValue()
        if reason == "" then return end
        local durationNum = tonumber(durationEntry:GetValue()) or 1
        local unitVal = unitDD:GetSelected() or 1440
        local totalMinutes = durationNum * unitVal
        if callback then callback(reason, totalMinutes) end
        dlg:Close()
    end
end



local function pingstatuscolor(ping)
    if ping < 100 then return Color(0, 255, 0)
    elseif ping < 150 then return Color(255, 255, 0)
    elseif ping < 200 then return Color(255, 165, 0)
    else return Color(255, 0, 0) end
end

function EPStaff.MenuPlayer(frame)
    local players = player.GetAll()

    
    local header = vgui.Create("DPanel", frame)
    header:Dock(TOP)
    header:SetTall(ss(40))
    header:DockMargin(0, 0, 0, ss(5))
    header.Paint = function(_, w, h)
        draw.SimpleText("Liste des joueurs", getFont(9), 0, 0, COLORS.white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        draw.SimpleText(#player.GetAll() .. "/" .. game.MaxPlayers() .. " connecte(s)", getFont(5), 0, ss(26), COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
    end

    
    local toolbar = vgui.Create("DPanel", frame)
    toolbar:Dock(TOP)
    toolbar:SetTall(ss(35))
    toolbar:DockMargin(0, 0, 0, ss(5))
    toolbar.Paint = function() end

    local searchBar = vgui.Create("DTextEntry", toolbar)
    searchBar:SetPos(0, 0)
    searchBar:SetSize(ss(250), ss(30))
    searchBar:SetPlaceholderText("Rechercher un joueur...")
    searchBar:SetFont(getFont(5.5))
    searchBar:SetTextColor(COLORS.white)
    searchBar.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, COLORS.bg_dark)
        self:DrawTextEntryText(COLORS.white, COLORS.orange, COLORS.white)
        if self:GetText() == "" then
            draw.SimpleText(self:GetPlaceholderText(), getFont(5.5), ss(10), h / 2, COLORS.text_gray, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        end
    end

    local sortBtn = vgui.Create("LYG:Button", toolbar)
    sortBtn:SetPos(ss(260), 0)
    sortBtn:SetSize(ss(100), ss(30))
    sortBtn:SetLabel("Trier")
    sortBtn:SetButtonStyle("secondary")

    
    local colHeader = vgui.Create("DPanel", frame)
    colHeader:Dock(TOP)
    colHeader:SetTall(ss(25))
    colHeader:DockMargin(ss(5), 0, ss(12), 0)
    colHeader.Paint = function(_, w, h)
        draw.SimpleText("JOUEUR", getFont(5), ss(60), h / 2, COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText("METIER", getFont(5), ss(280), h / 2, COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText("STEAMID", getFont(5), ss(460), h / 2, COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText("HP / AR", getFont(5), ss(660), h / 2, COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText("PING", getFont(5), ss(760), h / 2, COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end

    
    local scrollPanel = vgui.Create("DScrollPanel", frame)
    scrollPanel:Dock(FILL)

    local sbar = scrollPanel:GetVBar()
    sbar:SetHideButtons(true)
    sbar:SetWide(ss(8))
    sbar.Paint = function(_, w, h) draw.RoundedBox(6, 0, 0, w, h, COLORS.bg_dark) end
    sbar.btnGrip.Paint = function(_, w, h) draw.RoundedBox(6, 0, 0, w, h, COLORS.orange) end

    scrollPanel.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, COLORS.bg_dark)
    end

    local function UpdatePlayerList(filter)
        scrollPanel:Clear()
        filter = string.lower(filter or "")

        local rowIndex = 0
        for _, ply in ipairs(players) do
            if not IsValid(ply) then continue end
            local nick = ply:Nick():lower()
            local steamid = ply:SteamID64()

            if filter ~= "" and not nick:find(filter, 1, true) and not tostring(steamid):find(filter, 1, true) then
                continue
            end

            rowIndex = rowIndex + 1
            local i = rowIndex

            local playerRow = vgui.Create("DButton", scrollPanel)
            playerRow:SetSize(ss(10), ss(55))
            playerRow:Dock(TOP)
            playerRow:DockMargin(ss(5), ss(3), ss(12), ss(0))
            playerRow:SetText("")
            playerRow:SetCursor("hand")

            local rowHovered = false
            playerRow.Paint = function(self, w, h)
                if not IsValid(ply) then return end
                local bgColor = rowHovered and COLORS.bg_row_hover or ((i % 2 == 0) and COLORS.bg_header_even or COLORS.bg_row_odd)
                draw.RoundedBox(6, 0, 0, w, h, bgColor)

                
                draw.SimpleText(ply:Nick(), getFont(6), ss(60), ss(12), COLORS.white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
                draw.SimpleText(ply:SteamID(), getFont(4.5), ss(60), ss(30), COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

                
                local teamCol = team.GetColor(ply:Team())
                local jobName = team.GetName(ply:Team())
                draw.SimpleText(jobName, getFont(5.5), ss(280), h / 2, teamCol, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

                
                draw.SimpleText(steamid, getFont(5), ss(460), h / 2, COLORS.text_gray, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

                
                draw.SimpleText(ply:Health() .. " HP", getFont(5.5), ss(660), ss(15), Color(231, 76, 60), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
                draw.SimpleText(ply:Armor() .. " AR", getFont(5), ss(660), ss(35), Color(52, 152, 219), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

                
                local pingCol = pingstatuscolor(ply:Ping())
                draw.SimpleText(tostring(ply:Ping()) .. " ms", getFont(5.5), ss(760), h / 2, pingCol, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            end

            playerRow.OnCursorEntered = function() rowHovered = true end
            playerRow.OnCursorExited = function() rowHovered = false end

            
            local avatar = vgui.Create("AvatarImage", playerRow)
            avatar:SetSize(ss(40), ss(40))
            avatar:SetPos(ss(8), ss(7))
            avatar:SetPlayer(ply, 64)
            avatar:SetMouseInputEnabled(false)

            
            playerRow.DoClick = function()
                if IsValid(ply) then
                    OpenPlayerActions(ply)
                end
            end
        end

        if rowIndex == 0 then
            local noResults = vgui.Create("DPanel", scrollPanel)
            noResults:SetSize(ss(400), ss(60))
            noResults:Dock(TOP)
            noResults:DockMargin(ss(5), ss(20), ss(12), ss(0))
            noResults.Paint = function(self, w, h)
                draw.SimpleText("Aucun joueur trouve", getFont(7), w / 2, h / 2, COLORS.text_gray, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            end
        end
    end

    sortBtn.DoClick = function()
        local sortMenu = DermaMenu()
        sortMenu:AddOption("Nom (A-Z)", function()
            table.sort(players, function(a, b) return string.lower(a:Nick()) < string.lower(b:Nick()) end)
            UpdatePlayerList(searchBar:GetText())
        end)
        sortMenu:AddOption("Nom (Z-A)", function()
            table.sort(players, function(a, b) return string.lower(a:Nick()) > string.lower(b:Nick()) end)
            UpdatePlayerList(searchBar:GetText())
        end)
        sortMenu:AddOption("Kills", function()
            table.sort(players, function(a, b) return a:Frags() > b:Frags() end)
            UpdatePlayerList(searchBar:GetText())
        end)
        sortMenu:AddOption("Metier", function()
            table.sort(players, function(a, b) return team.GetName(a:Team()) < team.GetName(b:Team()) end)
            UpdatePlayerList(searchBar:GetText())
        end)
        sortMenu:AddOption("Ping", function()
            table.sort(players, function(a, b) return a:Ping() < b:Ping() end)
            UpdatePlayerList(searchBar:GetText())
        end)
        sortMenu:Open()
    end

    searchBar.OnChange = function(self)
        UpdatePlayerList(self:GetText())
    end

    UpdatePlayerList("")
end