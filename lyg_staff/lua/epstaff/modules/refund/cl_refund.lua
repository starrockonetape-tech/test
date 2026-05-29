--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_staff/lua/epstaff/modules/refund/cl_refund.lua
	trace: addons/lyg_staff/lua/autorun/load_ep_staff.lua:7: in function 'ClientFile'
	addons/lyg_staff/lua/autorun/load_ep_staff.lua:67: in main chunk
]]

-- ═══════════════════════════════════════════════════════════
-- Remboursement: Client-side Timeline UI
-- Shows player event timeline + death snapshots for restore
-- ═══════════════════════════════════════════════════════════

local COLORS = EPStaff.COLORS or {
    bg_dark       = Color(13, 13, 13, 157),
    bg_dark_solid = Color(30, 30, 30, 200),
    bg_row_odd    = Color(50, 50, 50, 100),
    bg_row_hover  = Color(60, 60, 60, 180),
    orange        = Color(255, 153, 0),
    white         = Color(255, 255, 255),
    text_hint     = Color(214, 214, 214, 159),
    text_gray     = Color(150, 150, 150),
}

local COL_GREEN    = Color(46, 204, 113)
local COL_RED      = Color(231, 76, 60)
local COL_BLUE     = Color(52, 152, 219)
local COL_YELLOW   = Color(241, 196, 15)
local COL_PURPLE   = Color(155, 89, 182)
local COL_LINE     = Color(60, 60, 65)
local COL_DOT_BG   = Color(30, 30, 30)
local COL_SBAR_BG  = Color(20, 20, 20)
local COL_GREEN_A  = Color(46, 204, 113, 160)
local COL_GREEN_A2 = Color(46, 204, 113, 180)
local COL_WHITE5   = Color(255, 255, 255, 5)

local EVENT_CONFIG = {
    spawn        = { label = "Spawn",              icon = "arrow-forward", color = COL_GREEN },
    death        = { label = "Mort",               icon = "close-circle",  color = COL_RED },
    kill         = { label = "Kill",               icon = "skull",         color = COL_YELLOW },
    printer_lost = { label = "Printer détruit",    icon = "flash",         color = COL_PURPLE },
}

local function getFont(sz)
    if EPLIB.Fonts and EPLIB.Fonts.Get then
        return EPLIB.Fonts.Get(sz or 7, "Gotham Bold", true)
    end
    return "DermaDefault"
end

local function timeAgo(ts)
    local diff = os.time() - ts
    if diff < 0 then diff = 0 end
    if diff < 60 then return diff .. "s" end
    if diff < 3600 then return math.floor(diff / 60) .. "min" end
    return math.floor(diff / 3600) .. "h" .. string.format("%02d", math.floor((diff % 3600) / 60))
end

local function formatTime(ts)
    return os.date("%H:%M:%S", ts)
end

-- Cached data
local cachedTimeline  = {}
local cachedSnapshots = {}
local waitingForData  = false

net.Receive("EPStaff:RefundData", function()
    local targetSid = net.ReadString()

    -- Read timeline
    local evCount = net.ReadUInt(8)
    cachedTimeline[targetSid] = {}
    for i = 1, evCount do
        cachedTimeline[targetSid][i] = {
            type         = net.ReadString(),
            time         = net.ReadFloat(),
            job          = net.ReadString(),
            killedBy     = net.ReadString(),
            killedBySid  = net.ReadString(),
            victim       = net.ReadString(),
            victimSid    = net.ReadString(),
            victimJob    = net.ReadString(),
            printerType  = net.ReadString(),
            printerPrice = net.ReadFloat(),
            armor        = net.ReadInt(16),
            weaponCount  = net.ReadUInt(8),
        }
    end

    -- Read snapshots
    local snapCount = net.ReadUInt(4)
    cachedSnapshots[targetSid] = {}
    for i = 1, snapCount do
        local snap = {}
        snap.time     = net.ReadFloat()
        snap.name     = net.ReadString()
        snap.job      = net.ReadString()
        snap.killedBy = net.ReadString()
        snap.health   = net.ReadInt(16)
        snap.armor    = net.ReadInt(16)
        snap.money    = net.ReadFloat()

        snap.weapons = {}
        local wepCount = net.ReadUInt(8)
        for j = 1, wepCount do
            snap.weapons[j] = {
                class = net.ReadString(),
                clip1 = net.ReadInt(16),
                clip2 = net.ReadInt(16),
            }
        end

        snap.printers = {}
        local printerCount = net.ReadUInt(8)
        for j = 1, printerCount do
            snap.printers[j] = {
                type  = net.ReadString(),
                price = net.ReadFloat(),
            }
        end

        snap.destroyedPrinters = {}
        local destroyedCount = net.ReadUInt(8)
        for j = 1, destroyedCount do
            snap.destroyedPrinters[j] = {
                type  = net.ReadString(),
                price = net.ReadFloat(),
            }
        end

        cachedSnapshots[targetSid][i] = snap
    end

    waitingForData = false
    hook.Run("EPStaff:RefundDataReceived", targetSid)
end)

-- Build event description text
local function EventDesc(ev)
    local t = ev.type
    if t == "spawn" then
        return "A spawn en tant que " .. (ev.job ~= "" and ev.job or "?")
    elseif t == "death" then
        local by = ev.killedBy ~= "" and ev.killedBy or "Environnement"
        local extra = ""
        if ev.armor > 0 then extra = extra .. " | Armure: " .. ev.armor end
        if ev.weaponCount > 0 then extra = extra .. " | " .. ev.weaponCount .. " armes" end
        return "Tué par " .. by .. extra
    elseif t == "kill" then
        local vName = ev.victim ~= "" and ev.victim or "?"
        local vJob  = ev.victimJob ~= "" and (" (" .. ev.victimJob .. ")") or ""
        return "A tué " .. vName .. vJob
    elseif t == "printer_lost" then
        local pType = ev.printerType ~= "" and ev.printerType or "?"
        return "Printer " .. pType .. " détruit (" .. DarkRP.formatMoney(ev.printerPrice) .. ")"
    end
    return t
end

-- Find the snapshot that matches a death event time
local function FindSnapshotForTime(sid, deathTime)
    local snaps = cachedSnapshots[sid]
    if not snaps then return nil, nil end
    for idx, snap in ipairs(snaps) do
        if math.abs(snap.time - deathTime) < 2 then
            return snap, idx
        end
    end
    return nil, nil
end

-- ═══════════════════════════════════════════════════════════
-- Main Panel
-- ═══════════════════════════════════════════════════════════

function EPStaff.OpenRefundPanel(ply)
    if not IsValid(ply) then return end

    local sid = ply:SteamID64()

    local frame = vgui.Create("LYG:Panel")
    frame:SetHeader("Remboursement - " .. ply:Nick())
    frame:SetFrameSize(600, 620)

    waitingForData = true
    net.Start("EPStaff:RefundRequest")
    net.WriteString(sid)
    net.SendToServer()

    local mainPanel = vgui.Create("DPanel", frame)
    mainPanel:SetPos(ss(15), ss(55))
    mainPanel:SetSize(frame:GetWide() - ss(30), frame:GetTall() - ss(70))
    mainPanel.Paint = function() end

    -- Loading
    local loadingLabel = vgui.Create("DLabel", mainPanel)
    loadingLabel:Dock(FILL)
    loadingLabel:SetText("")
    loadingLabel.Paint = function(_, w, h)
        if waitingForData then
            draw.SimpleText("Chargement...", getFont(6), w / 2, h / 2, COLORS.text_gray, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
    end

    local function BuildUI()
        mainPanel:Clear()

        local events = cachedTimeline[sid] or {}

        if #events == 0 then
            local noData = vgui.Create("DPanel", mainPanel)
            noData:Dock(FILL)
            noData.Paint = function(_, w, h)
                draw.SimpleText("Aucune donnée pour ce joueur.", getFont(6), w / 2, h / 2, COL_RED, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            end
            return
        end

        -- === Timeline (full width) ===
        local leftHeader = vgui.Create("DPanel", mainPanel)
        leftHeader:Dock(TOP)
        leftHeader:SetTall(ss(28))
        leftHeader.Paint = function(_, w, h)
            draw.SimpleText("Timeline", getFont(7), 0, h / 2, COLORS.orange, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            draw.SimpleText(#events .. " événements", getFont(4.5), w, h / 2, COLORS.text_gray, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
        end

        local scroll = vgui.Create("DScrollPanel", mainPanel)
        scroll:Dock(FILL)
        scroll:DockMargin(0, ss(4), 0, 0)

        local sbar = scroll:GetVBar()
        sbar:SetHideButtons(true)
        sbar:SetWide(ss(6))
        sbar.Paint = function(_, w, h) draw.RoundedBox(4, 0, 0, w, h, COL_SBAR_BG) end
        sbar.btnGrip.Paint = function(_, w, h) draw.RoundedBox(4, 0, 0, w, h, COLORS.orange) end

        local DOT_R     = ss(5)
        local LINE_X    = ss(16)
        local TEXT_X    = ss(36)
        local ROW_H     = ss(48)
        local BTN_W     = ss(70)
        local BTN_H     = ss(22)

        -- Events newest first
        for i = #events, 1, -1 do
            local ev = events[i]
            local cfg = EVENT_CONFIG[ev.type] or { label = ev.type, color = COLORS.text_gray }
            local isLast = (i == 1)

            local row = vgui.Create("DPanel", scroll)
            row:Dock(TOP)
            row:SetTall(ROW_H)

            -- Find associated snapshot for death events
            local deathSnap, deathSnapIdx
            if ev.type == "death" then
                deathSnap, deathSnapIdx = FindSnapshotForTime(sid, ev.time)
            end

            local agoText = timeAgo(ev.time)

            row.Paint = function(_, w, h)
                -- Vertical line
                if not isLast then
                    surface.SetDrawColor(COL_LINE)
                    surface.DrawRect(LINE_X - 1, DOT_R * 2, 2, h)
                end

                -- Dot
                draw.RoundedBox(DOT_R, LINE_X - DOT_R, h / 2 - DOT_R, DOT_R * 2, DOT_R * 2, COL_DOT_BG)
                draw.RoundedBox(DOT_R - 1, LINE_X - DOT_R + 1, h / 2 - DOT_R + 1, DOT_R * 2 - 2, DOT_R * 2 - 2, cfg.color)

                -- Time
                draw.SimpleText(formatTime(ev.time), getFont(4.5), TEXT_X, h / 2 - ss(8), COLORS.text_gray, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

                -- Description
                draw.SimpleText(EventDesc(ev), getFont(5), TEXT_X, h / 2 + ss(2), COLORS.white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

                -- Time ago
                local agoX = w - ss(10)

                draw.SimpleText(agoText, getFont(4), agoX, ss(16), COLORS.text_hint, TEXT_ALIGN_RIGHT, TEXT_ALIGN_TOP)
            end

            -- If death event has a snapshot, add restore button at right
            if deathSnap and deathSnapIdx then
                local restoreBtn = vgui.Create("DButton", row)
                restoreBtn:SetSize(BTN_W, BTN_H)
                restoreBtn:SetText("")
                restoreBtn:SetCursor("hand")

                row.PerformLayout = function(_, w, h)
                    restoreBtn:SetPos(w - BTN_W - ss(50), (h - BTN_H) / 2)
                end

                local btnHover = false
                restoreBtn.Paint = function(_, w, h)
                    draw.RoundedBox(4, 0, 0, w, h, btnHover and COL_GREEN or COL_GREEN_A)
                    draw.SimpleText("Restaurer", getFont(4.5), w / 2, h / 2, COLORS.white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
                end
                restoreBtn.OnCursorEntered = function() btnHover = true end
                restoreBtn.OnCursorExited  = function() btnHover = false end
                restoreBtn.DoClick = function()
                    OpenSnapshotDetail(sid, deathSnap, deathSnapIdx, frame)
                end
            end
        end
    end

    hook.Add("EPStaff:RefundDataReceived", "EPStaff:RefundUI_" .. sid, function(receivedSid)
        if receivedSid ~= sid then return end
        hook.Remove("EPStaff:RefundDataReceived", "EPStaff:RefundUI_" .. sid)
        if IsValid(mainPanel) then BuildUI() end
    end)
end

-- ═══════════════════════════════════════════════════════════
-- Snapshot detail popup (weapons list + apply)
-- ═══════════════════════════════════════════════════════════

function OpenSnapshotDetail(sid, snap, snapIdx, parentFrame)
    local dlg = vgui.Create("LYG:Panel")
    dlg:SetHeader("Détail snapshot - " .. formatTime(snap.time))
    dlg:SetFrameSize(500, 480)

    local panel = vgui.Create("DPanel", dlg)
    panel:SetPos(ss(15), ss(55))
    panel:SetSize(dlg:GetWide() - ss(30), dlg:GetTall() - ss(70))
    panel.Paint = function() end

    -- Info header
    local info = vgui.Create("DPanel", panel)
    info:Dock(TOP)
    info:SetTall(ss(50))
    info.Paint = function(_, w, h)
        draw.SimpleText(("Job: %s  |  Armure: %d  |  Tué par: %s"):format(snap.job, snap.armor, snap.killedBy ~= "" and snap.killedBy or "?"), getFont(5), 0, ss(2), COLORS.white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        draw.SimpleText(("Argent: %s"):format(DarkRP.formatMoney(snap.money)), getFont(5), 0, ss(18), COLORS.orange, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

        surface.SetDrawColor(COLORS.text_gray)
        surface.DrawRect(0, h - 1, w, 1)
    end

    -- Weapons list header
    local wepHeader = vgui.Create("DPanel", panel)
    wepHeader:Dock(TOP)
    wepHeader:DockMargin(0, ss(4), 0, ss(2))
    wepHeader:SetTall(ss(20))
    wepHeader.Paint = function(_, w, h)
        draw.SimpleText("Armes (" .. #snap.weapons .. ")", getFont(5.5), 0, h / 2, COLORS.orange, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end

    -- Weapons scroll
    local wepScroll = vgui.Create("DScrollPanel", panel)
    wepScroll:Dock(TOP)
    wepScroll:SetTall(ss(180))

    local wsbar = wepScroll:GetVBar()
    wsbar:SetHideButtons(true)
    wsbar:SetWide(ss(6))
    wsbar.Paint = function(_, w, h) draw.RoundedBox(4, 0, 0, w, h, COL_SBAR_BG) end
    wsbar.btnGrip.Paint = function(_, w, h) draw.RoundedBox(4, 0, 0, w, h, COLORS.orange) end

    for i, wep in ipairs(snap.weapons) do
        local row = vgui.Create("DPanel", wepScroll)
        row:Dock(TOP)
        row:SetTall(ss(20))
        local isOdd = (i % 2 == 1)
        row.Paint = function(_, w, h)
            if isOdd then
                draw.RoundedBox(0, 0, 0, w, h, COL_WHITE5)
            end
            draw.SimpleText(wep.class, getFont(4.5), ss(4), h / 2, COLORS.white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            draw.SimpleText(("Clip: %d/%d"):format(wep.clip1, wep.clip2), getFont(4), w - ss(4), h / 2, COLORS.text_gray, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
        end
    end

    -- Printer checkbox
    local hasDestroyed = snap.destroyedPrinters and #snap.destroyedPrinters > 0
    local refundPrintersCheckbox

    if hasDestroyed then
        local total = 0
        for _, p in ipairs(snap.destroyedPrinters) do total = total + p.price end

        local cbRow = vgui.Create("DPanel", panel)
        cbRow:Dock(TOP)
        cbRow:DockMargin(0, ss(8), 0, 0)
        cbRow:SetTall(ss(24))
        cbRow.Paint = function() end

        refundPrintersCheckbox = vgui.Create("DCheckBoxLabel", cbRow)
        refundPrintersCheckbox:SetPos(0, ss(3))
        refundPrintersCheckbox:SetText("")
        refundPrintersCheckbox:SetValue(0)
        refundPrintersCheckbox:SizeToContents()

        local cbLabel = vgui.Create("DPanel", cbRow)
        cbLabel:SetPos(ss(20), 0)
        cbLabel:SetSize(ss(350), ss(24))
        cbLabel.Paint = function(_, w, h)
            draw.SimpleText(("Rembourser printers détruits (%s)"):format(DarkRP.formatMoney(total)), getFont(5), 0, h / 2, COL_RED, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        end
    end

    -- Apply button
    local applyBtn = vgui.Create("DButton", panel)
    applyBtn:Dock(BOTTOM)
    applyBtn:SetTall(ss(36))
    applyBtn:DockMargin(0, ss(8), 0, 0)
    applyBtn:SetText("")
    applyBtn:SetCursor("hand")

    local applyHover = false
    applyBtn.Paint = function(_, w, h)
        draw.RoundedBox(6, 0, 0, w, h, applyHover and COL_GREEN or COL_GREEN_A2)
        draw.SimpleText("Appliquer le remboursement", getFont(6), w / 2, h / 2, COLORS.white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    applyBtn.OnCursorEntered = function() applyHover = true end
    applyBtn.OnCursorExited  = function() applyHover = false end

    applyBtn.DoClick = function()
        local doRefundPrinters = refundPrintersCheckbox and refundPrintersCheckbox:GetChecked() or false

        net.Start("EPStaff:RefundApply")
        net.WriteString(sid)
        net.WriteUInt(snapIdx, 4)
        net.WriteBool(doRefundPrinters)
        net.SendToServer()

        if IsValid(dlg) then dlg:Close() end
        if IsValid(parentFrame) then parentFrame:Close() end
    end
end
