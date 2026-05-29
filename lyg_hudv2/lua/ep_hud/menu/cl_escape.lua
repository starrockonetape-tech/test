--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_hudv2/lua/ep_hud/menu/cl_escape.lua
	trace: addons/lyg_hudv2/lua/autorun/loader_ep_hud.lua:8: in function 'ClientFile'
	addons/lyg_hudv2/lua/autorun/loader_ep_hud.lua:28: in main chunk
]]

EP = EP or {}
EP.HudMenu = EP.HudMenu or {}
EP.Config = EP.Config or {}

EP.Config.UI = {
    sizeWindow = 0.23,
    marginX = ss(30.5),
    logoSize = ss(200),
    logoPosYScale = 0.022,
    optionsPosYScale = 0.032,
    serversPosYScale = 0.042,
    leftAccentColor = Color(0, 183, 255),
    barBg = Color(40, 40, 40, 200),
    barFill = Color(0, 200, 100),
    frameBg = Color(13, 13, 13, 157),
    panelBg = Color(30, 30, 30, 200),
    panelTint = Color(50, 50, 50, 100),
    btnBg = Color(50, 50, 50, 200),
    btnBgHover = Color(70, 70, 70, 200),
    orange = Color(255, 153, 0),
    green = Color(0, 200, 100),
    red = Color(200, 50, 50),
    redHover = Color(230, 40, 40),
    soon = Color(255, 180, 0),
    closed = Color(200, 50, 50),
    text_hint = Color(214, 214, 214, 159),
    text_gray = Color(150, 150, 150),
    overlay_white = Color(255, 255, 255, 4),
}

EP.Config.Servers = {
    {
        id = "lyg_darkrp_1",
        title = "LePtitDarkRP",
        modeLabel = "DarkRP",
        maxPlayers = 180,
        accent = Color(0, 183, 255),
        api = "https://glist.fr/api/apiLYG.php?id=1",
        status = "open",
    },
    {
        id = "lyg_grust1",
        title = "LePtitGrust #1",
        modeLabel = "GRust",
        maxPlayers = 128,
        accent = Color(255, 123, 0),
        api = "https://glist.fr/api/apiLYG.php?id=1029",
        status = "open",
    },
    {
        id = "lyg_apoc",
        title = "ApocalypseRP",
        modeLabel = "Apocalypse",
        maxPlayers = 75,
        accent = Color(19, 197, 87),
        api = nil,
        status = "soon",
    },
}

EP.Config.Links = {
    addonsURL = "https://lyg.fr/addons1",
    shopOpen = function() OpenF4Menu("shop") end,
    afkCmd = function() RunConsoleCommand("say", "/afk") end,
}

local isMenuOpen = false
local frame = nil
local lastToggleTime = 0
local toggleCooldown = 0.20
local playersCache = {}
local updateInterval = 60
local updateTimerName = "EPHud:UpdatePlayers"
local lastEscDown = false

local MAT_LOGO = Material("icons/lygico.png", "smooth")

local FONT_TITLE = EPLIB.Fonts.Get(10, "Gotham Bold", true)
local FONT_SUBTITLE = EPLIB.Fonts.Get(6.5, "Gotham Bold", true)
local FONT_DESC = EPLIB.Fonts.Get(6.5, "Gotham Bold", true)
local FONT_BTN = EPLIB.Fonts.Get(6, "Gotham Bold", true)
local FONT_MODE = EPLIB.Fonts.Get(5.5, "Gotham Bold", true)
local FONT_SERVTITLE = EPLIB.Fonts.Get(7, "Gotham Bold", true)

local function SimpleButton(parent, text, accentColor, onClick)
    local ui = EP.Config.UI
    local btn = vgui.Create("DButton", parent)
    btn:Dock(TOP)
    btn:DockMargin(ui.marginX, ss(5), ui.marginX, ss(5))
    btn:SetTall(ss(40))
    btn:SetText("")
    btn:SetCursor("hand")
    btn.DoClick = function() if onClick then onClick() end end
    btn.Paint = function(self, w, h)
        local bg = self:IsHovered() and ui.btnBgHover or ui.btnBg
        draw.RoundedBox(6, 0, 0, w, h, bg)
        draw.RoundedBox(6, 0, h - ss(3), w, ss(3), accentColor or ui.orange)
        draw.SimpleText(text, FONT_BTN, w / 2, h / 2 - 1, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    return btn
end

local function DoubleButtonRow(parent, leftLabel, leftAccent, leftClick, rightLabel, rightAccent, rightClick)
    local ui = EP.Config.UI
    local row = vgui.Create("DPanel", parent)
    row:Dock(TOP)
    row:SetTall(ss(40))
    row:DockMargin(0, ss(5), 0, ss(5))
    row.Paint = function() end

    local left = vgui.Create("DButton", row)
    left:Dock(LEFT)
    left:DockMargin(ui.marginX, 0, ss(5), 0)
    left:SetText("")
    left:SetCursor("hand")
    left.DoClick = function() if leftClick then leftClick() end end
    left.Paint = function(self, w, h)
        local bg = self:IsHovered() and ui.btnBgHover or ui.btnBg
        draw.RoundedBox(6, 0, 0, w, h, bg)
        draw.RoundedBox(6, 0, h - ss(3), w, ss(3), leftAccent or ui.orange)
        draw.SimpleText(leftLabel, FONT_BTN, w / 2, h / 2 - 1, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end

    local right = vgui.Create("DButton", row)
    right:Dock(LEFT)
    right:DockMargin(0, 0, ui.marginX, 0)
    right:SetText("")
    right:SetCursor("hand")
    right.DoClick = function() if rightClick then rightClick() end end
    right.Paint = function(self, w, h)
        local bg = self:IsHovered() and ui.btnBgHover or ui.btnBg
        draw.RoundedBox(6, 0, 0, w, h, bg)
        draw.RoundedBox(6, 0, h - ss(3), w, ss(3), rightAccent or ui.orange)
        draw.SimpleText(rightLabel, FONT_BTN, w / 2, h / 2 - 1, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end

    function row:PerformLayout(w, h)
        local gap = ss(5)
        local avail = w - (ui.marginX * 2) - gap
        local each = math.max(0, avail / 2)
        left:SetWide(each)
        right:SetWide(each)
    end

    return row
end

local function StatusColorLabel(status)
    local ui = EP.Config.UI
    if status == "open" then return ui.green, "Ouvert"
    elseif status == "closed" then return ui.closed, "Fermé"
    else return ui.soon, "Bientôt"
    end
end

local function ServerCard(parent, srv)
    local ui = EP.Config.UI
    local pnl = vgui.Create("DPanel", parent)
    pnl:Dock(TOP)
    pnl:DockMargin(ui.marginX, ss(5), ui.marginX, ss(5))
    pnl:SetTall(ss(67))
    pnl.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, ui.panelBg)
        draw.RoundedBoxEx(6, 0, 0, ss(4), h, srv.accent or ui.leftAccentColor, true, false, true, false)

        draw.SimpleText(srv.title, FONT_SERVTITLE, ss(15), ss(5), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

        local text = srv.modeLabel or "Mode"
        draw.SimpleText(text, FONT_MODE, ss(15), ss(28), ui.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

        local current = tonumber(playersCache[srv.id] or 0) or 0
        local maxp = srv.maxPlayers or 0
        draw.SimpleText(("%d/%d"):format(current, maxp), EPLIB.Fonts.Get(6.5, "Gotham Bold", true), w - ss(40), ss(5), color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)

        local prop = maxp > 0 and math.Clamp(current / maxp, 0, 1) or 0
        local barW = prop * ss(65)
        draw.RoundedBox(4, w - ss(75), ss(25), ss(70), ss(10), ui.barBg)
        draw.RoundedBox(4, w - ss(73), ss(27), barW, ss(6), ui.barFill)

        local sCol, sTxt = StatusColorLabel(srv.status)
        local bw, bh = ss(70), ss(20)
        local by = h - bh - ss(5)
        local bx = w - bw - ss(5)
        draw.RoundedBox(4, bx, by, bw, bh, sCol)
        draw.SimpleText(sTxt, FONT_MODE, bx + bw / 2, by + bh / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    return pnl
end

local function RefreshPlayers()
    for _, srv in ipairs(EP.Config.Servers) do
        if srv.api and srv.api ~= "" then
            EPLIB.Api.Get(srv.api,
                function(body)
                    local data = util.JSONToTable(body)
                    local n = 0
                    if istable(data) then
                        if data[1] and data[1].players then
                            n = tonumber(data[1].players) or 0
                        elseif data.players then
                            n = tonumber(data.players) or 0
                        end
                    end
                    playersCache[srv.id] = n
                end,
                function(err)
                    print("[EPHud] Fail API for " .. srv.id .. ": " .. tostring(err))
                    playersCache[srv.id] = playersCache[srv.id] or 0
                end
            )
        else
            playersCache[srv.id] = playersCache[srv.id] or 0
        end
    end
end

local function StartPlayersTimer()
    if timer.Exists(updateTimerName) then return end
    RefreshPlayers()
    timer.Create(updateTimerName, updateInterval, 0, RefreshPlayers)
end

local function StopPlayersTimer()
    if timer.Exists(updateTimerName) then
        timer.Remove(updateTimerName)
    end
end

function EP.HudMenu.OpenHudMenu()
    if (CurTime() - lastToggleTime) < toggleCooldown then return end
    lastToggleTime = CurTime()
    if isMenuOpen then
        if IsValid(frame) then frame:Close() end
        isMenuOpen = false
        StopPlayersTimer()
        return
    end

    local ui = EP.Config.UI
    frame = vgui.Create("DFrame")
    frame:SetSize(ScrW() * ui.sizeWindow, ScrH())
    frame:SetPos(-ScrW() * ui.sizeWindow, 0)
    frame:MoveTo(0, 0, 0.5, 0, 1)
    frame:MakePopup()
    frame:ShowCloseButton(false)
    frame:SetTitle("")
    frame:SetDraggable(false)
    frame.m_fCreateTime = SysTime()
    frame.Paint = function(self, w, h)
        Derma_DrawBackgroundBlur(self, self.m_fCreateTime)
        draw.RoundedBox(0, 0, 0, w, h, ui.frameBg)
    end
    frame.OnRemove = function()
        isMenuOpen = false
        StopPlayersTimer()
    end

    local mainPanel = vgui.Create("DPanel", frame)
    mainPanel:Dock(FILL)
    mainPanel.Paint = function() end

    local logoPanel = vgui.Create("DPanel", mainPanel)
    logoPanel:Dock(TOP)
    logoPanel:SetTall(ss(140))
    logoPanel:DockMargin(0, ScrH() * ui.logoPosYScale, 0, 0)
    logoPanel.Paint = function(self, w, h)
        surface.SetDrawColor(255, 255, 255)
        surface.SetMaterial(MAT_LOGO)
        surface.DrawTexturedRect((w - ui.logoSize) / 2, (h - ui.logoSize / 1.6) / 2, ui.logoSize, ui.logoSize / 1.6)
    end

    local titlePanel = vgui.Create("DPanel", mainPanel)
    titlePanel:Dock(TOP)
    titlePanel:SetTall(ss(20))
    titlePanel:DockMargin(ui.marginX, ScrH() * ui.optionsPosYScale, 0, 0)
    titlePanel.Paint = function(self, w, h)
        draw.SimpleText("Options", FONT_TITLE, 0, h / 2, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end

    local descriptionPanel = vgui.Create("DPanel", mainPanel)
    descriptionPanel:Dock(TOP)
    descriptionPanel:SetTall(ss(20))
    descriptionPanel:DockMargin(ui.marginX, 0, 0, 0)
    descriptionPanel.Paint = function(self, w, h)
        draw.SimpleText("Choix de vos options de jeu", FONT_DESC, 0, h / 2, ui.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end

    SimpleButton(mainPanel, "Retour au Jeu", ui.orange, function()
        if IsValid(frame) then frame:Remove() end
        isMenuOpen = false
        StopPlayersTimer()
    end)

    DoubleButtonRow(
        mainPanel,
        "Options", Color(211,211,211),
        function()
            gui.ActivateGameUI()
            timer.Simple(0.1, function()
                RunConsoleCommand("gamemenucommand", "openoptionsdialog")
            end)
        end,
        "Customisation", Color(10, 244, 88),
        function()
            if EP.HudMenu.OpenCustomMenu then
                EP.HudMenu.OpenCustomMenu()
            end
        end
    )

    SimpleButton(mainPanel, "Boutique", ui.orange, function()
        if EP.Config.Links.shopOpen then 
            RunConsoleCommand("say", "!lygshop")
        end
    end)

    DoubleButtonRow(
        mainPanel,
        "Addons", ui.orange,
        function()
            gui.OpenURL(EP.Config.Links.addonsURL)
        end,
        "AFK Farm", ui.orange,
        function()
            if EP.Config.Links.afkCmd then EP.Config.Links.afkCmd() end
        end
    )

    local disconnectBtn = SimpleButton(mainPanel, "Déconnexion", ui.red, function()
        RunConsoleCommand("disconnect")
    end)
    disconnectBtn.Paint = function(self, w, h)
        local bg = self:IsHovered() and ui.btnBgHover or ui.btnBg
        local red = self:IsHovered() and ui.redHover or ui.red
        draw.RoundedBox(6, 0, 0, w, h, bg)
        draw.RoundedBox(6, 0, h - ss(3), w, ss(3), red)
        draw.SimpleText("Déconnexion", FONT_BTN, w / 2, h / 2 - 1, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end

    local lowerTitlePanel = vgui.Create("DPanel", mainPanel)
    lowerTitlePanel:Dock(TOP)
    lowerTitlePanel:SetTall(ss(20))
    lowerTitlePanel:DockMargin(ui.marginX, ScrH() * ui.serversPosYScale, 0, 0)
    lowerTitlePanel.Paint = function(self, w, h)
        draw.SimpleText("Nos Serveurs", FONT_TITLE, 0, h / 2, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end

    local lowerDescPanel = vgui.Create("DPanel", mainPanel)
    lowerDescPanel:Dock(TOP)
    lowerDescPanel:SetTall(ss(20))
    lowerDescPanel:DockMargin(ui.marginX, 0, 0, 0)
    lowerDescPanel.Paint = function(self, w, h)
        draw.SimpleText("Liste de nos serveurs", FONT_DESC, 0, h / 2, Color(200, 200, 200), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end

    for _, srv in ipairs(EP.Config.Servers) do
        playersCache[srv.id] = playersCache[srv.id] or 0
        ServerCard(mainPanel, srv)
    end

    isMenuOpen = true
    StartPlayersTimer()
end

hook.Add("Think", "EPHud:EscToggle", function()
    local down = input.IsKeyDown(KEY_ESCAPE)
    if down and not lastEscDown then
        if (CurTime() - lastToggleTime) >= toggleCooldown then
            EP.HudMenu.OpenHudMenu()
        end
    end
    lastEscDown = down
end)

hook.Add("OnPauseMenuShow", "EPHud:BlockPause", function()
    return false
end)
