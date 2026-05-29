--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_staff/lua/epstaff/modules/ticket/cl_core.lua
	trace: addons/lyg_staff/lua/autorun/load_ep_staff.lua:7: in function 'ClientFile'
	addons/lyg_staff/lua/autorun/load_ep_staff.lua:45: in main chunk
]]

EPStaff.Ticket = EPStaff.Ticket or {}

local ACCENT = EPLIB.Colors.Get("orange") or Color(235, 145, 50)
local BG_PANEL = Color(64, 64, 64, 159)
local BG_HEADER = Color(38, 38, 42, 255)
local BG_CARD = Color(50, 50, 55, 240)
local BG_CARD_CLAIMED = Color(55, 40, 40, 240)
local TEXT_PRIMARY = Color(235, 240, 245)
local TEXT_DIM = Color(160, 165, 175)
local STATUS_CLAIMED = Color(231, 76, 60)
local STATUS_OPEN = Color(46, 204, 113)

local function ssx(n) return (ss and ss(n)) or n end
local function getFont(sz, bold)
    if  EPLIB.Fonts and EPLIB.Fonts.Get then
        return EPLIB.Fonts.Get(sz or 6, "Gotham Bold", true)
    end
    return "DermaDefault"
end

local frames = {}
local tickets = {}
local scrollPanel
local expanded = true

if IsValid(EPStaff.Ticket.mainFrame) then
    EPStaff.Ticket.mainFrame:Remove()
    EPStaff.Ticket.mainFrame = nil
end

local function CreateTicketInterface()
    if IsValid(EPStaff.Ticket.mainFrame) then
        EPStaff.Ticket.mainFrame:Remove()
    end
	if LocalPlayer():GetNWInt("StaffRank", 0) == 0 then return end

    local panelW = ssx(300)
    local mainFrame = vgui.Create("DFrame")
    EPStaff.Ticket.mainFrame = mainFrame
    mainFrame:SetSize(panelW, ScrH() - ssx(300))
    mainFrame:SetPos(ssx(5), ssx(75))
    mainFrame:SetTitle("")
    mainFrame:ShowCloseButton(false)
    mainFrame:SetDraggable(false)
    mainFrame.deactivatable = true

    if EPHUD then
        if EPHUD.Components["Tickets"] and IsValid(EPHUD.Components["Tickets"]) then
            EPHUD.Components["Tickets"]:Remove()
        end
        EPHUD:ApplyModifications("Tickets", mainFrame)
        EPHUD.Components["Tickets"] = mainFrame
    end

    mainFrame.Paint = function(self, w, h)
        draw.RoundedBoxEx(6, 0, 0, w, ssx(44), BG_HEADER, true, true, false, false)


        draw.SimpleText("Tickets -", getFont(7, true), ssx(12), ssx(12), TEXT_PRIMARY, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        draw.SimpleText(tostring(#tickets), getFont(6, true), ssx(85), ssx(14), ACCENT, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        draw.SimpleText("en attente", getFont(4, false), ssx(98), ssx(16), TEXT_DIM, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

        if expanded then
            draw.RoundedBoxEx(8, 0, ssx(44), w, h - ssx(44), BG_PANEL, false, false, true, true)
        end
    end

    
    local toggle = vgui.Create("DButton", mainFrame)
    toggle:SetSize(ssx(36), ssx(36))
    toggle:SetPos(panelW - ssx(42), ssx(4))
    toggle:SetText("")
    toggle:SetCursor("hand")
    toggle.Paint = function(self, w, h)

        
        if LYGLIB and LYGLIB.GetMaterial and LYGLIB.DrawMaterial then
            local iconName = expanded and "caret-up-circle" or "caret-down-circle"
            if LYGLIB.GetMaterial(iconName .. ".png") then
                surface.SetDrawColor(TEXT_PRIMARY)
                LYGLIB.DrawMaterial(iconName .. ".png", ssx(9.5), h / 2 - ssx(8), ssx(20), ssx(20))
            end
        else
            draw.SimpleText(expanded and "^" or "v", getFont(7, true), w / 2, h / 2, TEXT_PRIMARY, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
    end
    toggle.DoClick = function()
        expanded = not expanded
        if IsValid(scrollPanel) then scrollPanel:SetVisible(expanded) end
    end

    
    scrollPanel = vgui.Create("DScrollPanel", mainFrame)
    scrollPanel:SetPos(ssx(5), ssx(52))
    scrollPanel:SetSize(panelW - ssx(10), ScrH() - ssx(360))
    scrollPanel:SetVisible(expanded)

    local sbar = scrollPanel:GetVBar()
    sbar:SetWide(ssx(4))
    sbar.Paint = function(_, w, h) draw.RoundedBox(2, 0, 0, w, h, Color(0, 0, 0, 40)) end
    sbar.btnUp.Paint = function() end
    sbar.btnDown.Paint = function() end
    sbar.btnGrip.Paint = function(_, w, h) draw.RoundedBox(2, 0, 0, w, h, ACCENT) end
end

hook.Add("LYGLoad:EndLoad", "EPStaff:TicketInit", function()
    CreateTicketInterface()
end)

function UpdateTicketFrames()
    if not IsValid(scrollPanel) then return end
    scrollPanel:Clear()
    frames = {}

    for _, ticket in ipairs(tickets) do
        local panel = scrollPanel:Add("DPanel")
        panel:SetSize(scrollPanel:GetWide() - ssx(6), ssx(140))
        panel:DockMargin(ssx(3), ssx(4), ssx(3), ssx(4))
        panel:Dock(TOP)

        local isClaimed = ticket.claimed
        local isMyTicket = ticket.admin == LocalPlayer()

        panel.Paint = function(self, w, h)
            local bg = isClaimed and BG_CARD_CLAIMED or BG_CARD
            draw.RoundedBox(8, 0, 0, w, h, bg)

            
            local statusCol = isClaimed and STATUS_CLAIMED or STATUS_OPEN

            local playerNick = IsValid(ticket.player) and ticket.player:Nick() or "Deconnecte"
            draw.SimpleText(playerNick, getFont(6, true), ssx(13), ssx(8), TEXT_PRIMARY, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

            
            local elapsed = CurTime() - (ticket.creationTime or CurTime())
            local timeStr = string.format("%dm%ds", math.floor(elapsed / 60), math.floor(elapsed % 60))

            
            local statusLabel = isClaimed and "En cours" or "Ouvert"
            local badgeText = statusLabel .. " - " .. timeStr
            surface.SetFont(getFont(4, true))
            local badgeW = surface.GetTextSize(badgeText) + ssx(12)
            draw.RoundedBox(4, w - badgeW - ssx(6), ssx(6), badgeW, ssx(16), Color(statusCol.r, statusCol.g, statusCol.b, 40))
            draw.SimpleText(badgeText, getFont(4, true), w - badgeW / 2 - ssx(6), ssx(14), statusCol, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

            
            if isClaimed then
                local adminNick = IsValid(ticket.admin) and ticket.admin:Nick() or "Inconnu"
                draw.SimpleText("Pris par : " .. adminNick, getFont(4, false), ssx(14), ssx(22), TEXT_DIM, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
            end

            
            local reasonY = isClaimed and ssx(38) or ssx(30)
            draw.RoundedBox(6, ssx(10), reasonY, w - ssx(20), h - reasonY - ssx(36), Color(22, 22, 26, 220))
        end

        
        local nickBtn = panel:Add("DButton")
        nickBtn:SetPos(ssx(10), ssx(1))
        nickBtn:SetSize(panel:GetWide() - ssx(80), ssx(24))
        nickBtn:SetText("")
        nickBtn:SetDrawBackground(false)
        nickBtn:SetCursor("hand")
        nickBtn.DoClick = function()
            if IsValid(ticket.player) then
                SetClipboardText(ticket.player:SteamID64())
            end
        end

        
        local reasonY = isClaimed and ssx(42) or ssx(34)
        local reasonEntry = panel:Add("DTextEntry")
        reasonEntry:SetPos(ssx(16), reasonY)
        reasonEntry:SetSize(panel:GetWide() - ssx(32), ssx(70))
        reasonEntry:SetMultiline(true)
        reasonEntry:SetEditable(false)
        reasonEntry:SetKeyboardInputEnabled(false)
        reasonEntry:SetMouseInputEnabled(false)
        reasonEntry:SetText(ticket.reason or "Aucune raison fournie")
        reasonEntry:SetFont(getFont(5, false))
        reasonEntry:SetTextColor(Color(255, 255, 255, 230))
        reasonEntry:SetCursorColor(Color(0, 0, 0, 0))
        reasonEntry:SetHighlightColor(Color(0, 0, 0, 0))
        reasonEntry.Paint = function(self, w, h)
            self:DrawTextEntryText(Color(255, 255, 255, 230), Color(0,0,0,0), Color(0,0,0,0))
        end

        
        local btnY = ssx(110)
        local btnH = ssx(24)
        local btnX = ssx(10)
        local btnSpacing = ssx(6)

        if not isClaimed then
            local claimBtn = vgui.Create("LYG:Button", panel)
            claimBtn:SetPos(btnX, btnY)
            claimBtn:SetSize(ssx(70), btnH)
            claimBtn:SetLabel("Prendre")
            claimBtn:SetButtonStyle("primary")
            claimBtn:SetFont(getFont(4, true))
            claimBtn.DoClick = function()
                net.Start("EPStaff:ClaimTicket")
                net.WriteInt(ticket.id, 32)
                net.SendToServer()
            end
        elseif isMyTicket then
            local finishBtn = vgui.Create("LYG:Button", panel)
            finishBtn:SetPos(btnX, btnY)
            finishBtn:SetSize(ssx(55), btnH)
            finishBtn:SetLabel("Finir")
            finishBtn:SetButtonStyle("primary")
            finishBtn:SetFont(getFont(4, true))
            finishBtn.DoClick = function()
                net.Start("EPStaff:ResolveTicket")
                net.WriteInt(ticket.id, 32)
                net.SendToServer()
            end

            if IsValid(ticket.player) then
                local nextX = btnX + ssx(55) + btnSpacing
                local quickActions = {
                    { label = "Spec",   action = function() RunConsoleCommand("say", "/spectate " .. ticket.player:UserID()) end },
                    { label = "Return", action = function() net.Start("EPStaff:Staff") net.WriteUInt(2, 6) net.WriteEntity(ticket.player) net.SendToServer() end },
                    { label = "Goto",   action = function() net.Start("EPStaff:Staff") net.WriteUInt(10, 6) net.WriteEntity(ticket.player) net.SendToServer() end },
                    { label = "TP",     action = function() net.Start("EPStaff:Staff") net.WriteUInt(1, 6) net.WriteEntity(ticket.player) net.SendToServer() end },
                }

                for _, qa in ipairs(quickActions) do
                    local qaBtn = vgui.Create("LYG:Button", panel)
                    qaBtn:SetPos(nextX, btnY)
                    qaBtn:SetSize(ssx(40), btnH)
                    qaBtn:SetLabel(qa.label)
                    qaBtn:SetButtonStyle("ghost")
                    qaBtn:SetFont(getFont(3.5, true))
                    qaBtn.DoClick = qa.action
                    nextX = nextX + ssx(48) + btnSpacing
                end
            end
        end

        table.insert(frames, panel)
    end
end

local function ReceiveTickets()
    local newTickets = {}
    local ticketCount = net.ReadInt(32)

    for i = 1, ticketCount do
        local ticket = {
            id = net.ReadInt(32),
            reason = net.ReadString(),
            player = net.ReadEntity(),
            claimed = net.ReadBool(),
            admin = net.ReadEntity(),
            creationTime = net.ReadInt(32)
        }
        table.insert(newTickets, ticket)
    end

    tickets = newTickets

    
    print("[EPStaff] Received " .. #tickets .. " ticket(s):")
    for i, t in ipairs(tickets) do
        local nick = IsValid(t.player) and t.player:Nick() or "Disconnected"
        local adminNick = IsValid(t.admin) and t.admin:Nick() or "None"
        print(string.format("  #%d | %s | Reason: %s | Claimed: %s | Admin: %s", t.id, nick, tostring(t.reason), tostring(t.claimed), adminNick))
    end

    if not IsValid(EPStaff.Ticket.mainFrame) then
        CreateTicketInterface()
    end

    UpdateTicketFrames()
end

net.Receive("EPStaff:AdminTicket", ReceiveTickets)
net.Receive("EPStaff:ResolveTicket", ReceiveTickets)