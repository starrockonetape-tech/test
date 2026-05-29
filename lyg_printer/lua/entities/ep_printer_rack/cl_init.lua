--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_printer/lua/entities/ep_printer_rack/cl_init.lua
	trace: [C]
]]

include("shared.lua")

local lastClickTime = 0
local clickCooldown = 1
local useKey = input.LookupBinding("+use") and input.GetKeyCode(input.LookupBinding("+use")) or nil

local function DrawButton(x, y, w, h, text, color, self, action, text2, rounded)
    local ply = LocalPlayer()
    local shootPos = ply:GetShootPos()
    local aimVector = ply:GetAimVector()

    local pos = self:GetPos() + self:GetForward() * 23 + self:GetUp() * 50 + self:GetRight() * -13.5
    local ang = self:GetAngles()
    ang:RotateAroundAxis(ang:Right(), -74) 
    ang:RotateAroundAxis(ang:Up(), 90) 


    local intersectPos = util.IntersectRayWithPlane(shootPos, aimVector, pos, ang:Up())
    local isCursorActive = false

    if intersectPos then
        local localHitPos = WorldToLocal(intersectPos, angle_zero, pos, ang)
        local cursorX, cursorY = localHitPos.x / 0.03, -localHitPos.y / 0.03
        isCursorActive = (cursorX >= x and cursorX <= (x + w) and cursorY >= y and cursorY <= (y + h))
    end

    draw.RoundedBox(rounded, x, y, w, h, isCursorActive and Color(color.r, color.g, color.b, 130) or color)

    if not text2 then 
        draw.SimpleText(text, EPLIB.Fonts.Get(15), x + w / 2, y + h / 2, colorWhite, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    else
        draw.SimpleText(isCursorActive and text or text2, EPLIB.Fonts.Get(15), x + w / 2, y + h / 2, colorWhite, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end

    if useKey and isCursorActive and input.IsKeyDown(useKey) and (CurTime() - lastClickTime) > clickCooldown then
        lastClickTime = CurTime()
        action()
    end
end

ENT.MoneyHistory = ENT.MoneyHistory or {}
local maxDataPoints = 32
local graphUpdateInterval = 20 
local lastGraphUpdate = 0 

local function getPrinterConfig(printerVar)
    local config = EPPrinter.Config.printer[printerVar]
    if not config then
        config = { color = color_black }
    end
    return config
end

function ENT:Draw()
    self:DrawModel()
    local distance = LocalPlayer():GetPos():DistToSqr(self:GetPos())
    if distance > 190000 then return end

    local pos = self:GetPos() + self:GetForward() * 23 + self:GetUp() * 50 + self:GetRight() * -13.5
    local ang = self:GetAngles()
    ang:RotateAroundAxis(ang:Right(), -74) 
    ang:RotateAroundAxis(ang:Up(), 90) 

    local currentMoney = self:GetEPLibNWVar("Money", 0)

    if CurTime() - lastGraphUpdate >= graphUpdateInterval then
        lastGraphUpdate = CurTime()
        table.insert(self.MoneyHistory, currentMoney)
        if #self.MoneyHistory > maxDataPoints then
            table.remove(self.MoneyHistory, 1)
        end
    end


    cam.Start3D2D(pos, ang, 0.03)
        draw.RoundedBox(6, -150, -710, 600, 790, Color(5,5,5))

        draw.RoundedBox(5, -140, -680, 570, 90, Color(77,240,145,103))
        draw.SimpleText(math.Round(self:GetEPLibNWVar("Money", 0), 2).."€", EPLIB.Fonts.Get(20), 143, -642, colorWhite, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        draw.SimpleText(math.Round((self:GetEPLibNWVar("MoneyPerMin", 0) * EPPrinter.Config.boost), 2).."€/min", EPLIB.Fonts.Get(8), 143, -608, Color(255,255,255,168), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        local graphXStart, graphYStart = -131, -520
        local graphWidth, graphHeight = 550, 200
        local prevX, prevY

        local minValue, maxValue = math.huge, -math.huge
        for i = 1, #self.MoneyHistory do
            minValue = math.min(minValue, self.MoneyHistory[i])
            maxValue = math.max(maxValue, self.MoneyHistory[i])
        end


        draw.RoundedBox(6, -140, -580, 570, 280, Color(37,37,37))

        draw.RoundedBox(6, graphXStart, graphYStart, graphWidth, graphHeight, Color(49,49,49))
        draw.RoundedBoxEx(4, -140, -580, 175, 40, Color(255,145,0), true, false, false, true)
        draw.SimpleText("Graphique", EPLIB.Fonts.Get(13), -130, -562, colorWhite, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

        for i = 1, #self.MoneyHistory do
            local x = graphXStart + (i - 1) * (graphWidth / (maxDataPoints - 1))
            local normalizedValue = (self.MoneyHistory[i] - minValue) / (maxValue - minValue + 1)
            local y = graphYStart + graphHeight - (normalizedValue * graphHeight)
            
            if prevX and prevY then
                surface.SetDrawColor(Color(102,218,102))
                surface.DrawLine(prevX, prevY, x, y)
            end
            prevX, prevY = x, y
        end

        draw.RoundedBox(5, -150, -700, 600, 10, Color(255,145,0))
        draw.RoundedBox(5, -140, -290, 570, 235, Color(37,37,37))
        draw.RoundedBoxEx(4, -140, -290, 140, 40, Color(255,145,0), true, false, false, true)
        draw.SimpleText("Printers", EPLIB.Fonts.Get(13), -130, -272, colorWhite, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

        local printer1Var = self:GetEPLibNWVar("Printer1", 0)
        local printer1Config = getPrinterConfig(printer1Var)
        local printer1Text = self:GetEPLibNWVar("Printer1", "Chargement")
        if printer1Text == 0 then printer1Text = "Vide" end
        DrawButton(165, -150, 240, 70, "Enlever", printer1Config.color, self, function()
            net.Start("EPPrinter.MainNet")
            net.WriteUInt(5, 6)
            net.WriteUInt(1, 4)
            net.SendToServer()
        end, printer1Text, 6)

        local printer2Var = self:GetEPLibNWVar("Printer2", 0)
        local printer2Config = getPrinterConfig(printer2Var)
        local printer2Text = self:GetEPLibNWVar("Printer2", "Chargement")
        if printer2Text == 0 then printer2Text = "Vide" end
        DrawButton(165, -230, 240, 70, "Enlever", printer2Config.color, self, function()
            net.Start("EPPrinter.MainNet")
            net.WriteUInt(5, 6)
            net.WriteUInt(2, 4)
            net.SendToServer()
        end, printer2Text, 6)

        local printer3Var = self:GetEPLibNWVar("Printer3", 0)
        local printer3Config = getPrinterConfig(printer3Var)
        local printer3Text = self:GetEPLibNWVar("Printer3", "Chargement")
        if printer3Text == 0 then printer3Text = "Vide" end
        DrawButton(-110, -150, 240, 70, "Enlever", printer3Config.color, self, function()
            net.Start("EPPrinter.MainNet")
            net.WriteUInt(5, 6)
            net.WriteUInt(3, 4)
            net.SendToServer()
        end, printer3Text, 6)

        local printer4Var = self:GetEPLibNWVar("Printer4", 0)
        local printer4Config = getPrinterConfig(printer4Var)
        local printer4Text = self:GetEPLibNWVar("Printer4", "Chargement")
        if printer4Text == 0 then printer4Text = "Vide" end
        DrawButton(-110, -230, 240, 70, "Enlever", printer4Config.color, self, function()
            net.Start("EPPrinter.MainNet")
            net.WriteUInt(5, 6)
            net.WriteUInt(4, 4)
            net.SendToServer()
        end, printer4Text, 6)


        draw.RoundedBox(5, 150, -45, 280, 120, Color(37,37,37))
        draw.RoundedBoxEx(4, 150, -45, 140, 40, Color(255,145,0), true, false, false, true)
        draw.SimpleText("Argent", EPLIB.Fonts.Get(13), 165, -27, colorWhite, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

        draw.RoundedBox(5, -140, -45, 280, 120, Color(37,37,37))
        draw.RoundedBoxEx(4, -140, -45, 110, 40, Color(255,145,0), true, false, false, true)
        draw.SimpleText("Fuel", EPLIB.Fonts.Get(13), -120, -27, colorWhite, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

        draw.RoundedBox(5, -5, -40, 120, 30, Color(51,51,51))
        local fuelPercentage = self:GetEPLibNWVar("Fuel", 1)
        local fuelBarWidth = 120 * (fuelPercentage / 100)

        draw.RoundedBox(5, -5, -40, fuelBarWidth, 30, Color(0, 255, 149))
        draw.SimpleText(fuelPercentage .. "%", EPLIB.Fonts.Get(9), 55, -25, colorWhite, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        local function getReloadPrice(printerType)
            local printerConfig = EPPrinter.Config.printer[printerType]
            return printerConfig and printerConfig.reloadPrice or 0
        end

        local price = getReloadPrice(self:GetEPLibNWVar("Printer1", 0)) +
                      getReloadPrice(self:GetEPLibNWVar("Printer2", 0)) +
                      getReloadPrice(self:GetEPLibNWVar("Printer3", 0)) +
                      getReloadPrice(self:GetEPLibNWVar("Printer4", 0))

        DrawButton(-130, 5, 260, 60, price.."€", Color(110,102,102), self, function()

            net.Start("EPPrinter.MainNet")
            net.WriteUInt(2, 6)
            net.SendToServer()
        end, "Recharger", 6)

        DrawButton(160, 5, 260, 60, math.Round(self:GetEPLibNWVar("Money", 0), 1).."€", Color(77,240,145,103), self, function()
            net.Start("EPPrinter.MainNet")
            net.WriteUInt(1, 6)
            net.SendToServer()
        end, "Retirer", 6)

    cam.End3D2D()

    EPPrinter:DrawCPrinter(self)

end
