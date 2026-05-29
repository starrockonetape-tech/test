--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_staff/lua/epstaff/modules/inventory/cl_inventory.lua
	trace: addons/lyg_staff/lua/autorun/load_ep_staff.lua:7: in function 'ClientFile'
	addons/lyg_staff/lua/autorun/load_ep_staff.lua:70: in main chunk
]]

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

local COL_RED      = Color(231, 76, 60)
local COL_RED_A    = Color(231, 76, 60, 160)
local COL_GREEN    = Color(46, 204, 113)
local COL_SBAR_BG  = Color(20, 20, 20)
local COL_NODROP   = Color(255, 153, 0, 80)
local COL_WHITE5   = Color(255, 255, 255, 5)

local function getFont(sz)
    if EPLIB.Fonts and EPLIB.Fonts.Get then
        return EPLIB.Fonts.Get(sz or 7, "Gotham Bold", true)
    end
    return "DermaDefault"
end

local waitingForInv = false
local cachedInv = {}

net.Receive("EPStaff:InvData", function()
    local target = net.ReadEntity()
    local hp     = net.ReadInt(16)
    local armor  = net.ReadInt(16)
    local wepCount = net.ReadUInt(8)

    local weapons = {}
    for i = 1, wepCount do
        weapons[i] = {
            class  = net.ReadString(),
            clip1  = net.ReadInt(16),
            clip2  = net.ReadInt(16),
            noDrop = net.ReadBool(),
        }
    end

    local sid = IsValid(target) and target:SteamID64() or ""
    cachedInv[sid] = {
        health  = hp,
        armor   = armor,
        weapons = weapons,
    }

    waitingForInv = false
    hook.Run("EPStaff:InvDataReceived", sid)
end)

function EPStaff.OpenInventoryPanel(ply)
    if not IsValid(ply) then return end

    local sid = ply:SteamID64()

    local frame = vgui.Create("LYG:Panel")
    frame:SetHeader("Inventaire - " .. ply:Nick())
    frame:SetFrameSize(550, 560)

    waitingForInv = true
    net.Start("EPStaff:InvRequest")
    net.WriteEntity(ply)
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
        if waitingForInv then
            draw.SimpleText("Chargement...", getFont(6), w / 2, h / 2, COLORS.text_gray, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
    end

    local function BuildUI()
        mainPanel:Clear()

        local inv = cachedInv[sid]
        if not inv then return end

        -- === Health slider ===
        local hpSlider = vgui.Create("LYG:Slider", mainPanel)
        hpSlider:Dock(TOP)
        hpSlider:DockMargin(0, 0, 0, ss(4))
        hpSlider:SetLabel("Vie")
        hpSlider:SetMinMax(0, 200)
        hpSlider:SetValue(inv.health)
        hpSlider:SetDecimals(0)
        hpSlider:SetSuffix(" HP")

        local hpApply = vgui.Create("LYG:Button", mainPanel)
        hpApply:Dock(TOP)
        hpApply:DockMargin(0, 0, 0, ss(8))
        hpApply:SetTall(ss(30))
        hpApply:SetLabel("Appliquer Vie")
        hpApply:SetButtonStyle("primary")
        hpApply.DoClick = function()
            net.Start("EPStaff:InvAction")
            net.WriteUInt(2, 4)
            net.WriteEntity(ply)
            net.WriteInt(math.floor(hpSlider:GetValue()), 16)
            net.SendToServer()
        end

        -- === Armor slider ===
        local armorSlider = vgui.Create("LYG:Slider", mainPanel)
        armorSlider:Dock(TOP)
        armorSlider:DockMargin(0, 0, 0, ss(4))
        armorSlider:SetLabel("Armure")
        armorSlider:SetMinMax(0, 175)
        armorSlider:SetValue(inv.armor)
        armorSlider:SetDecimals(0)
        armorSlider:SetSuffix(" AR")

        local armorApply = vgui.Create("LYG:Button", mainPanel)
        armorApply:Dock(TOP)
        armorApply:DockMargin(0, 0, 0, ss(8))
        armorApply:SetTall(ss(30))
        armorApply:SetLabel("Appliquer Armure")
        armorApply:SetButtonStyle("primary")
        armorApply.DoClick = function()
            net.Start("EPStaff:InvAction")
            net.WriteUInt(3, 4)
            net.WriteEntity(ply)
            net.WriteInt(math.floor(armorSlider:GetValue()), 16)
            net.SendToServer()
        end

        -- === Weapons header ===
        local wepHeader = vgui.Create("DPanel", mainPanel)
        wepHeader:Dock(TOP)
        wepHeader:SetTall(ss(24))
        wepHeader:DockMargin(0, 0, 0, ss(4))
        wepHeader.Paint = function(_, w, h)
            draw.SimpleText("Armes (" .. #inv.weapons .. ")", getFont(6), 0, h / 2, COLORS.orange, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        end

        -- === Weapons scroll ===
        local wepScroll = vgui.Create("DScrollPanel", mainPanel)
        wepScroll:Dock(FILL)

        local wsbar = wepScroll:GetVBar()
        wsbar:SetHideButtons(true)
        wsbar:SetWide(ss(6))
        wsbar.Paint = function(_, w, h) draw.RoundedBox(4, 0, 0, w, h, COL_SBAR_BG) end
        wsbar.btnGrip.Paint = function(_, w, h) draw.RoundedBox(4, 0, 0, w, h, COLORS.orange) end

        for i, wep in ipairs(inv.weapons) do
            local row = vgui.Create("DPanel", wepScroll)
            row:Dock(TOP)
            row:SetTall(ss(32))
            row:DockMargin(0, 0, 0, ss(2))

            local isOdd = (i % 2 == 1)
            local rowHover = false

            row.Paint = function(_, w, h)
                local bg = rowHover and COLORS.bg_row_hover or (isOdd and COL_WHITE5 or COLORS.bg_row_odd)
                draw.RoundedBox(4, 0, 0, w, h, bg)

                -- noDrop indicator
                if wep.noDrop then
                    draw.RoundedBox(4, 0, 0, ss(3), h, COLORS.orange)
                end

                local tx = wep.noDrop and ss(10) or ss(6)
                draw.SimpleText(wep.class, getFont(5), tx, h / 2, COLORS.white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
                draw.SimpleText(("Clip: %d/%d"):format(wep.clip1, wep.clip2), getFont(4), w - ss(80), h / 2, COLORS.text_gray, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

                if wep.noDrop then
                    draw.SimpleText("noDrop", getFont(3.5), tx, ss(2), COLORS.orange, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
                end
            end
            row.OnCursorEntered = function() rowHover = true end
            row.OnCursorExited = function() rowHover = false end

            -- Strip button
            local stripBtn = vgui.Create("DButton", row)
            stripBtn:SetSize(ss(22), ss(22))
            stripBtn:SetText("")
            stripBtn:SetCursor("hand")

            row.PerformLayout = function(_, w, h)
                stripBtn:SetPos(w - ss(28), (h - ss(22)) / 2)
            end

            local stripHover = false
            stripBtn.Paint = function(_, w, h)
                draw.RoundedBox(4, 0, 0, w, h, stripHover and COL_RED or COL_RED_A)
                draw.SimpleText("X", getFont(5), w / 2, h / 2, COLORS.white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            end
            stripBtn.OnCursorEntered = function() stripHover = true end
            stripBtn.OnCursorExited = function() stripHover = false end
            stripBtn.DoClick = function()
                net.Start("EPStaff:InvAction")
                net.WriteUInt(1, 4)
                net.WriteEntity(ply)
                net.WriteString(wep.class)
                net.SendToServer()

                -- Remove from local list and rebuild
                table.remove(inv.weapons, i)
                BuildUI()
            end
        end

        -- === Refresh button ===
        local refreshBtn = vgui.Create("DButton", mainPanel)
        refreshBtn:Dock(BOTTOM)
        refreshBtn:SetTall(ss(30))
        refreshBtn:DockMargin(0, ss(6), 0, 0)
        refreshBtn:SetText("")
        refreshBtn:SetCursor("hand")
        local refreshHover = false
        refreshBtn.Paint = function(_, w, h)
            draw.RoundedBox(4, 0, 0, w, h, refreshHover and COLORS.bg_row_hover or COLORS.bg_row_odd)
            draw.SimpleText("Rafraîchir", getFont(5), w / 2, h / 2, COLORS.text_gray, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
        refreshBtn.OnCursorEntered = function() refreshHover = true end
        refreshBtn.OnCursorExited = function() refreshHover = false end
        refreshBtn.DoClick = function()
            waitingForInv = true
            net.Start("EPStaff:InvRequest")
            net.WriteEntity(ply)
            net.SendToServer()
        end
    end

    hook.Add("EPStaff:InvDataReceived", "EPStaff:InvUI_" .. sid, function(receivedSid)
        if receivedSid ~= sid then return end
        hook.Remove("EPStaff:InvDataReceived", "EPStaff:InvUI_" .. sid)
        if IsValid(mainPanel) then BuildUI() end
    end)

    frame.OnClose = function()
        hook.Remove("EPStaff:InvDataReceived", "EPStaff:InvUI_" .. sid)
    end
end
