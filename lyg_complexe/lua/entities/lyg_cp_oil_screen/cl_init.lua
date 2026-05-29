--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/entities/lyg_cp_oil_screen/cl_init.lua
	trace: [C]
]]

include("shared.lua")

-- ═══════════════════════════════════════════════════════════
-- PETROLEUM MARKET SCREEN
-- ═══════════════════════════════════════════════════════════

local COLOR_BG          = Color(12, 12, 14)
local COLOR_OVERLAY     = Color(0, 0, 0, 100)
local COLOR_SCANLINE    = Color(0, 0, 0, 20)
local COLOR_ORANGE      = Color(226, 161, 75)
local COLOR_ORANGE_DIM  = Color(226, 161, 75, 80)
local COLOR_GREEN       = Color(72, 223, 147)
local COLOR_RED         = Color(220, 60, 60)
local COLOR_CYAN        = Color(0, 180, 220)
local COLOR_WHITE       = Color(255, 255, 255)
local COLOR_WHITE_DIM   = Color(255, 255, 255, 140)
local COLOR_HEADER_BG   = Color(0, 0, 0, 200)
local COLOR_DARK_PANEL  = Color(20, 20, 28, 200)
local COLOR_BTN_BG      = Color(226, 161, 75, 200)
local COLOR_BTN_HOVER   = Color(255, 191, 105, 230)
local COLOR_BTN_SELL    = Color(72, 223, 147, 200)
local COLOR_BTN_BUY_EXT = Color(0, 180, 220, 200)
local COLOR_ZONE_BG     = Color(30, 30, 40, 180)
local COLOR_MAP_BG      = Color(18, 22, 28)

local lastClickTime = 0

function ENT:Initialize()
    self.ScreenWidth  = 598
    self.ScreenHeight = 325
    self.ScreenOffset = Vector(1, -0.2, 33)
    self.ScreenAngle  = Angle(270, 0, 90)
    self.ScreenScale  = 0.02

    self.cursorX = nil
    self.cursorY = nil
    self.activeButton = nil
    self.btnAlphas = {}

    self.tab = "map"
    self.tabButtons = {}
end

function ENT:Draw()
    self:DrawModel()

    local lp = LocalPlayer()
    if not IsValid(lp) then return end

    local distSqr = lp:GetPos():DistToSqr(self:GetPos())
    if distSqr > 1500 * 1500 then return end

    local pos = self:GetPos()
        + self:GetForward() * self.ScreenOffset.x
        + self:GetRight()   * self.ScreenOffset.y
        + self:GetUp()      * self.ScreenOffset.z

    local ang = self:GetAngles()
    ang:RotateAroundAxis(self:GetUp(),      self.ScreenAngle.y)
    ang:RotateAroundAxis(self:GetRight(),    self.ScreenAngle.p)
    ang:RotateAroundAxis(self:GetForward(),  self.ScreenAngle.r)

    self.cursorX, self.cursorY = nil, nil
    self.activeButton = nil

    local shootPos = lp:GetShootPos()
    local aimVector = lp:GetAimVector()
    local planeNormal = ang:Up()
    local intersectPos = util.IntersectRayWithPlane(shootPos, aimVector, pos, planeNormal)

    if intersectPos and distSqr < 300 * 300 then
        local localHitPos = WorldToLocal(intersectPos, Angle(0, 0, 0), pos, ang)
        self.cursorX = localHitPos.x / self.ScreenScale
        self.cursorY = -localHitPos.y / self.ScreenScale
    end

    cam.Start3D2D(pos, ang, self.ScreenScale)
        if not LYGComplexe:HasUpgradeCl(512) then
            self:DrawLockedScreen()
        else
            self:DrawScreen()
        end
    cam.End3D2D()

    if not LYGComplexe:HasUpgradeCl(512) then return end
    if self.activeButton and lp:KeyDown(IN_USE) and (CurTime() - lastClickTime) > 0.5 then
        lastClickTime = CurTime()
        self:OnButtonClick(self.activeButton)
    end
end

function ENT:IsHovering(btnX, btnY, btnW, btnH)
    if not self.cursorX or not self.cursorY then return false end
    return self.cursorX >= btnX and self.cursorX <= btnX + btnW
       and self.cursorY >= btnY and self.cursorY <= btnY + btnH
end

function ENT:DrawButton(id, x, y, w, h, text, color, hoverColor)
    local isHover = self:IsHovering(x, y, w, h)
    if isHover then self.activeButton = id end

    self.btnAlphas[id] = Lerp(FrameTime() * 10, self.btnAlphas[id] or 0, isHover and 1 or 0)
    local hoverBoost = self.btnAlphas[id] * 50

    local finalColor = Color(
        math.min(255, color.r + hoverBoost),
        math.min(255, color.g + hoverBoost),
        math.min(255, color.b + hoverBoost),
        math.min(255, (color.a or 255) + hoverBoost)
    )

    draw.RoundedBox(24, x, y, w, h, finalColor)
    draw.SimpleText(text, EPLIB.Fonts.Get(60, "Gotham Bold", true), x + w / 2, y + h / 2, COLOR_WHITE, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

    if isHover then
        draw.SimpleText("[E]", EPLIB.Fonts.Get(36, "Gotham Bold", true), x + w / 2, y - 30, COLOR_WHITE_DIM, TEXT_ALIGN_CENTER, TEXT_ALIGN_BOTTOM)
    end
end

function ENT:DrawTabButton(id, x, y, w, h, text, isActive)
    local isHover = self:IsHovering(x, y, w, h)
    if isHover then self.activeButton = id end

    local bgColor = isActive and COLOR_ORANGE or (isHover and Color(50, 50, 60) or Color(35, 35, 45))
    local textColor = isActive and COLOR_WHITE or COLOR_WHITE_DIM

    draw.RoundedBox(16, x, y, w, h, bgColor)
    draw.SimpleText(text, EPLIB.Fonts.Get(48, "Gotham Bold", true), x + w / 2, y + h / 2, textColor, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
end

function ENT:OnButtonClick(btnId)
    if btnId == "tab_map" then
        self.tab = "map"
    elseif btnId == "tab_market" then
        self.tab = "market"
    elseif btnId == "tab_shop" then
        self.tab = "shop"
    elseif btnId == "sell_1" then
        net.Start("LYGComplexe:PetroleumAction")
        net.WriteUInt(1, 4) 
        net.WriteUInt(1, 8)
        net.SendToServer()
    elseif btnId == "sell_5" then
        net.Start("LYGComplexe:PetroleumAction")
        net.WriteUInt(1, 4)
        net.WriteUInt(5, 8)
        net.SendToServer()
    elseif btnId == "sell_all" then
        net.Start("LYGComplexe:PetroleumAction")
        net.WriteUInt(1, 4)
        net.WriteUInt(255, 8) 
        net.SendToServer()
    elseif btnId == "buy_extractor" then
        net.Start("LYGComplexe:PetroleumAction")
        net.WriteUInt(2, 4) 
        net.WriteUInt(0, 8)
        net.SendToServer()
    elseif btnId == "sell_extractor" then
        net.Start("LYGComplexe:PetroleumAction")
        net.WriteUInt(3, 4)
        net.WriteUInt(0, 8)
        net.SendToServer()
    end
end

function ENT:DrawScreen()
    local scale = 10
    local w = self.ScreenWidth  * scale
    local h = self.ScreenHeight * scale
    local now = CurTime()
    local x0, y0 = -w / 2, -h / 2

    draw.RoundedBox(0, x0, y0, w, h, COLOR_BG)

    for ly = 0, h, 6 do
        surface.SetDrawColor(COLOR_SCANLINE)
        surface.DrawRect(x0, y0 + ly, w, 2)
    end

    local headerH = 240
    draw.RoundedBox(0, x0, y0, w, headerH, COLOR_HEADER_BG)
    draw.RoundedBox(0, x0, y0 + headerH - 8, w, 8, COLOR_ORANGE)

    draw.SimpleText("PÉTROLE", EPLIB.Fonts.Get(44, "Gotham Bold", true), x0 + 120, y0 + 70, COLOR_ORANGE, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

    local stock = LYGComplexe.PetroleumStock or 0
    draw.SimpleText("Stock : " .. stock .. " barils", EPLIB.Fonts.Get(32, "Gotham Bold", true), x0 + w - 120, y0 + 50, COLOR_WHITE, TEXT_ALIGN_RIGHT, TEXT_ALIGN_TOP)

    local price = LYGComplexe.PetroleumPrice or 0
    local priceColor = COLOR_GREEN
    if LYGComplexe.PetroleumPriceTrend and LYGComplexe.PetroleumPriceTrend < 0 then
        priceColor = COLOR_RED
    end
    draw.SimpleText(DarkRP.formatMoney(price) .. " / baril", EPLIB.Fonts.Get(28, "Gotham Bold", true), x0 + w - 120, y0 + 136, priceColor, TEXT_ALIGN_RIGHT, TEXT_ALIGN_TOP)

    local tabY = y0 + headerH + 30
    local tabW = (w - 240 - 60) / 3
    local tabH = 140

    self:DrawTabButton("tab_map", x0 + 80, tabY, tabW, tabH, "CARTE", self.tab == "map")
    self:DrawTabButton("tab_market", x0 + 110 + tabW, tabY, tabW, tabH, "MARCHÉ", self.tab == "market")
    self:DrawTabButton("tab_shop", x0 + 140 + tabW * 2, tabY, tabW, tabH, "BOUTIQUE", self.tab == "shop")

    local contentY = tabY + tabH + 30
    local contentH = h - (contentY - y0) - 40
    local contentX = x0 + 80
    local contentW = w - 160

    if self.tab == "map" then
        self:DrawMapTab(contentX, contentY, contentW, contentH)
    elseif self.tab == "market" then
        self:DrawMarketTab(contentX, contentY, contentW, contentH)
    elseif self.tab == "shop" then
        self:DrawShopTab(contentX, contentY, contentW, contentH)
    end
end

-- ═══════════════════════════════════════════════════════════
-- TAB: CARTE
-- ═══════════════════════════════════════════════════════════
function ENT:DrawMapTab(x, y, w, h)
    draw.RoundedBox(24, x, y, w, h, COLOR_MAP_BG)

    local cfg = LYGComplexe.Config.Petroleum
    local mapMin = cfg.MapMin
    local mapMax = cfg.MapMax
    local mapSizeX = mapMax.x - mapMin.x
    local mapSizeY = mapMax.y - mapMin.y

    local mapMat = Material("lyg_complexe/rp_rockford_v2b.png")
    if mapMat and not mapMat:IsError() then
        surface.SetMaterial(mapMat)
        surface.SetDrawColor(255, 255, 255, 60)
        surface.DrawTexturedRect(x + 20, y + 20, w - 40, h - 40)
    end

    local function WorldToMap(worldPos)
        local nx = (worldPos.x - mapMin.x) / mapSizeX
        local ny = (worldPos.y - mapMin.y) / mapSizeY
        return x + 20 + nx * (w - 40), y + 20 + (1 - ny) * (h - 40)
    end

    local zones = LYGComplexe.PetroleumZonesData or {}
    for i, zone in ipairs(cfg.Zones) do
        local zoneData = zones[i] or {}
        local mx, my = WorldToMap(zone.pos)
        local zoneRadius = (zone.radius / mapSizeX) * (w - 20)
        zoneRadius = math.Clamp(zoneRadius, 40, 160)

        local oil = zoneData.currentOil or zone.maxOil
        local maxOil = zone.maxOil
        local fillRatio = oil / math.max(1, maxOil)

        local alpha = math.floor(fillRatio * 150) + 50
        local zoneColor = Color(zone.color.r, zone.color.g, zone.color.b, alpha)
        draw.RoundedBox(math.floor(zoneRadius), mx - zoneRadius, my - zoneRadius, zoneRadius * 2, zoneRadius * 2, zoneColor)

        draw.SimpleText(math.floor(oil), EPLIB.Fonts.Get(32, "Gotham Bold", true), mx, my - 16, COLOR_WHITE, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        draw.SimpleText(zone.name, EPLIB.Fonts.Get(20, "Gotham Bold", true), mx, my + zoneRadius + 16, COLOR_WHITE_DIM, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
    end

    draw.SimpleText("Quantité de pétrole par zone", EPLIB.Fonts.Get(20, "Gotham Bold", true), x + w / 2, y + h - 30, COLOR_WHITE_DIM, TEXT_ALIGN_CENTER, TEXT_ALIGN_BOTTOM)
end

-- ═══════════════════════════════════════════════════════════
-- TAB: MARCHÉ (vendre du pétrole)
-- ═══════════════════════════════════════════════════════════
function ENT:DrawMarketTab(x, y, w, h)
    draw.RoundedBox(24, x, y, w, h, COLOR_DARK_PANEL)

    local price = LYGComplexe.PetroleumPrice or 0
    local stock = LYGComplexe.PetroleumStock or 0
    local trend = LYGComplexe.PetroleumPriceTrend or 0

    local priceColor = trend >= 0 and COLOR_GREEN or COLOR_RED
    local trendArrow = trend > 0 and "▲" or (trend < 0 and "▼" or "─")
    draw.SimpleText("PRIX ACTUEL", EPLIB.Fonts.Get(28, "Gotham Bold", true), x + w / 2, y + 60, COLOR_WHITE_DIM, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
    draw.SimpleText(DarkRP.formatMoney(price), EPLIB.Fonts.Get(72, "Gotham Bold", true), x + w / 2, y + 140, priceColor, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
    draw.SimpleText(trendArrow .. " " .. math.abs(math.Round(trend * 100)) .. "%", EPLIB.Fonts.Get(28, "Gotham Bold", true), x + w / 2, y + 280, priceColor, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)

    local history = LYGComplexe.PetroleumPriceHistory or {}
    if #history > 1 then
        local graphX = x + 80
        local graphY = y + 380
        local graphW = w - 160
        local graphH = 400

        draw.RoundedBox(16, graphX - 20, graphY - 20, graphW + 40, graphH + 40, Color(15, 15, 20))

        local minP, maxP = math.huge, -math.huge
        for _, p in ipairs(history) do
            minP = math.min(minP, p)
            maxP = math.max(maxP, p)
        end
        if minP == maxP then maxP = minP + 1 end

        for i = 2, #history do
            local x1 = graphX + ((i - 2) / (#history - 1)) * graphW
            local y1 = graphY + graphH - ((history[i - 1] - minP) / (maxP - minP)) * graphH
            local x2 = graphX + ((i - 1) / (#history - 1)) * graphW
            local y2 = graphY + graphH - ((history[i] - minP) / (maxP - minP)) * graphH

            surface.SetDrawColor(COLOR_ORANGE)
            surface.DrawLine(x1, y1, x2, y2)
        end
    end

    draw.SimpleText("Votre stock : " .. stock .. " barils", EPLIB.Fonts.Get(28, "Gotham Bold", true), x + w / 2, y + h - 500, COLOR_WHITE, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
    draw.SimpleText("Valeur totale : " .. DarkRP.formatMoney(stock * price), EPLIB.Fonts.Get(24, "Gotham Bold", true), x + w / 2, y + h - 430, COLOR_ORANGE, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)

    local btnW = (w - 240) / 3
    local btnH = 160
    local btnY = y + h - btnH - 60

    self:DrawButton("sell_1", x + 60, btnY, btnW, btnH, "Vendre x1", COLOR_BTN_SELL, COLOR_GREEN)
    self:DrawButton("sell_5", x + 90 + btnW, btnY, btnW, btnH, "Vendre x5", COLOR_BTN_SELL, COLOR_GREEN)
    self:DrawButton("sell_all", x + 120 + btnW * 2, btnY, btnW, btnH, "Vendre TOUT", Color(220, 60, 60, 200), COLOR_RED)
end

-- ═══════════════════════════════════════════════════════════
-- TAB: BOUTIQUE (acheter/vendre extracteurs)
-- ═══════════════════════════════════════════════════════════
function ENT:DrawShopTab(x, y, w, h)
    draw.RoundedBox(24, x, y, w, h, COLOR_DARK_PANEL)

    local cfg = LYGComplexe.Config.Petroleum.Extractor
    local owned = LYGComplexe.PetroleumExtractorCount or 0

    draw.SimpleText("EXTRACTEURS", EPLIB.Fonts.Get(36, "Gotham Bold", true), x + w / 2, y + 60, COLOR_WHITE, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)

    draw.RoundedBox(24, x + 60, y + 160, w - 120, 600, Color(25, 25, 35))

    draw.RoundedBox(16, x + 100, y + 200, 300, 300, Color(40, 40, 50))

    local infoX = x + 460
    draw.SimpleText("Extracteur de Pétrole", EPLIB.Fonts.Get(36, "Gotham Bold", true), infoX, y + 210, COLOR_WHITE, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
    draw.SimpleText("Prix : " .. DarkRP.formatMoney(cfg.Price), EPLIB.Fonts.Get(28, "Gotham Bold", true), infoX, y + 290, COLOR_ORANGE, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
    draw.SimpleText("Capacité : " .. cfg.Capacity .. " barils", EPLIB.Fonts.Get(28, "Gotham Bold", true), infoX, y + 360, COLOR_GRAY, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
    draw.SimpleText("Production : 1 baril / " .. cfg.ProductionTime .. "s", EPLIB.Fonts.Get(28, "Gotham Bold", true), infoX, y + 430, COLOR_GRAY, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
    draw.SimpleText("Possédés : " .. owned .. " / " .. cfg.MaxOwned, EPLIB.Fonts.Get(28, "Gotham Bold", true), infoX, y + 500, COLOR_CYAN, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

    local btnW = (w - 200) / 2
    local btnH = 160
    local btnY = y + 840

    self:DrawButton("buy_extractor", x + 60, btnY, btnW, btnH, "Acheter", COLOR_BTN_BUY_EXT, COLOR_CYAN)
    self:DrawButton("sell_extractor", x + 100 + btnW, btnY, btnW, btnH, "Revendre (50%)", Color(220, 60, 60, 200), COLOR_RED)

    draw.SimpleText("Appuyez sur [G] avec un extracteur pour le placer", EPLIB.Fonts.Get(20, "Gotham Bold", true), x + w / 2, y + h - 60, COLOR_WHITE_DIM, TEXT_ALIGN_CENTER, TEXT_ALIGN_BOTTOM)
end

local COLOR_GRAY = Color(180, 180, 180)

function ENT:DrawLockedScreen()
    local scale = 10
    local w = self.ScreenWidth  * scale
    local h = self.ScreenHeight * scale
    local x0, y0 = -w / 2, -h / 2

    draw.RoundedBox(0, x0, y0, w, h, Color(12, 12, 14))

    for ly = 0, h, 6 do
        surface.SetDrawColor(COLOR_SCANLINE)
        surface.DrawRect(x0, y0 + ly, w, 2)
    end

    local lockSize = 200
    local cx, cy = 0, y0 + h / 2 - 80

    draw.RoundedBox(24, cx - lockSize / 2, cy, lockSize, lockSize * 0.8, Color(80, 80, 90))
    draw.RoundedBox(20, cx - lockSize / 2 + 10, cy + 10, lockSize - 20, lockSize * 0.8 - 20, Color(60, 60, 70))

    local shW = lockSize * 0.5
    local shH = lockSize * 0.4
    local shThick = 20
    draw.RoundedBox(shThick, cx - shW / 2, cy - shH, shW, shH + 10, Color(100, 100, 110))
    draw.RoundedBox(shThick - 4, cx - shW / 2 + shThick, cy - shH + shThick, shW - shThick * 2, shH - shThick + 10, Color(12, 12, 14))

    draw.RoundedBox(20, cx - 15, cy + lockSize * 0.25, 30, 30, Color(40, 40, 45))
    draw.RoundedBox(4, cx - 6, cy + lockSize * 0.25 + 28, 12, 30, Color(40, 40, 45))

    draw.SimpleText("MODULE VERROUILLÉ", EPLIB.Fonts.Get(28, "Gotham Bold", true), 0, cy + lockSize * 0.8 + 60, Color(220, 60, 60), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)

    local pulse = math.abs(math.sin(CurTime() * 2)) * 60 + 140
    draw.SimpleText("Vous devez avoir le module", EPLIB.Fonts.Get(18, "Gotham Bold", true), 0, cy + lockSize * 0.8 + 130, Color(180, 180, 180, pulse), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
    draw.SimpleText("d'extraction pétrolière", EPLIB.Fonts.Get(18, "Gotham Bold", true), 0, cy + lockSize * 0.8 + 185, Color(226, 161, 75, pulse), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
end
