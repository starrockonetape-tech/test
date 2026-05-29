--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_printer/lua/entities/ep_printer/cl_init.lua
	trace: [C]
]]

include("shared.lua")

local lastClickTime = 0
local clickCooldown = 1
local useKey = input.LookupBinding("+use") and input.GetKeyCode(input.LookupBinding("+use")) or nil

local colorBackground = Color(37, 37, 37)
local colorWhite = Color(255, 255, 255)
local colorButtonDefault = EPLIB.Colors.Get("orange")
local colorGraphLine = Color(16, 238, 90, 255)
local colorGraphBackground = Color(5, 5, 5)

local font7_5 = EPLIB.Fonts.Get(7.5)
local font5 = EPLIB.Fonts.Get(5)
local font6 = EPLIB.Fonts.Get(6)
local font7 = EPLIB.Fonts.Get(7)

local materialPeople = EPLIB.Materials.Get("people")
local materialMoney = EPLIB.Materials.Get("money")
local materialFuel = EPLIB.Materials.Get("fuel")

local function DrawButton(x, y, w, h, text, color, self, action, text2)
    local ply = LocalPlayer()
    local shootPos = ply:GetShootPos()
    local aimVector = ply:GetAimVector()

    local pos = self:GetPos() + self:GetForward() * 17 + self:GetUp() * 2 + self:GetRight() * 9.5
    local ang = self:GetAngles()
    ang:RotateAroundAxis(ang:Right(), -40) 
    ang:RotateAroundAxis(ang:Up(), 90) 

    local intersectPos = util.IntersectRayWithPlane(shootPos, aimVector, pos, ang:Up())
    local isCursorActive = false

    if intersectPos then
        local localHitPos = WorldToLocal(intersectPos, angle_zero, pos, ang)
        local cursorX, cursorY = localHitPos.x / 0.05, -localHitPos.y / 0.05
        isCursorActive = (cursorX >= x and cursorX <= (x + w) and cursorY >= y and cursorY <= (y + h))
    end

    draw.RoundedBox(4, x, y, w, h, isCursorActive and Color(color.r, color.g, color.b, 130) or color)

    if not text2 then 
        draw.SimpleText(text, font7_5, x + w / 2, y + h / 2, colorWhite, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    else
        draw.SimpleText(isCursorActive and text or text2, font7_5, x + w / 2, y + h / 2, colorWhite, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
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

function ENT:Draw()
    self:DrawModel()
    local distance = LocalPlayer():GetPos():DistToSqr(self:GetPos())
    if distance > 190000 then return end

    local pos = self:GetPos() + self:GetForward() * 17 + self:GetUp() * 2 + self:GetRight() * 9.5
    local ang = self:GetAngles()
    ang:RotateAroundAxis(ang:Right(), -40) 
    ang:RotateAroundAxis(ang:Up(), 90) 

    local currentMoney = self:GetEPLibNWVar("Money", 0)

    if CurTime() - lastGraphUpdate >= graphUpdateInterval then
        lastGraphUpdate = CurTime()
        table.insert(self.MoneyHistory, currentMoney)
        if #self.MoneyHistory > maxDataPoints then
            table.remove(self.MoneyHistory, 1)
        end
    end

    cam.Start3D2D(pos, ang, 0.05)
        draw.RoundedBox(5, -135, -210, 400, 160, colorBackground)
        draw.RoundedBox(5, -122, -205, 200, 90, colorGraphBackground)

        local graphXStart, graphYStart = -120, -200
        local graphWidth, graphHeight = 190, 80
        local prevX, prevY

        local minValue, maxValue = math.huge, -math.huge
        for i = 1, #self.MoneyHistory do
            minValue = math.min(minValue, self.MoneyHistory[i])
            maxValue = math.max(maxValue, self.MoneyHistory[i])
        end

        for i = 1, #self.MoneyHistory do
            local x = graphXStart + (i - 1) * (graphWidth / (maxDataPoints - 1))
            local normalizedValue = (self.MoneyHistory[i] - minValue) / (maxValue - minValue + 1)
            local y = graphYStart + graphHeight - (normalizedValue * graphHeight)
            
            if prevX and prevY then
                surface.SetDrawColor(colorGraphLine)
                surface.DrawLine(prevX, prevY, x, y)
            end
            prevX, prevY = x, y
        end
        
        local printertype = self:GetEPLibNWVar("PrinterType", 0) or 0
        local reloadprice = (EPPrinter.Config.printer[printertype] and EPPrinter.Config.printer[printertype].reloadPrice) or 0

        
        DrawButton(-120, -105, 130, 40, reloadprice.."€", colorButtonDefault, self, function()
            net.Start("EPPrinter.MainNet")
            net.WriteUInt(2, 6)
            net.SendToServer()
        end, "Recharger")

        DrawButton(120, -105, 130, 40, "Prendre", colorGraphLine, self, function()
            net.Start("EPPrinter.MainNet")
            net.WriteUInt(1, 6)
            net.SendToServer()
        end, math.Round(currentMoney, 0).."€")

        draw.RoundedBoxEx(4, -122, -205, 75, 20, colorButtonDefault, true, false, false, true)
        draw.SimpleText("Graphique", font5, -114, -196, colorWhite, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

        draw.RoundedBox(5, 82, -205, 172, 90, color_black)
        draw.RoundedBoxEx(4, 82, -205, 85, 20, colorButtonDefault, true, false, false, true)
        draw.SimpleText("Informations", font5, 89, -196, colorWhite, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

        local owner = self:CPPIGetOwner() and self:CPPIGetOwner():Nick() or "N/A"
        if #owner > 25 then
            owner = string.sub(owner, 1, 13) .. "..."
        end
        surface.SetMaterial(materialPeople)
        surface.SetDrawColor(colorWhite)
        surface.DrawTexturedRect(90, -182, 16, 16)
        draw.SimpleText(owner, font7, 110, -175, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

        surface.SetMaterial(materialMoney)
        surface.SetDrawColor(colorWhite)
        surface.DrawTexturedRect(90, -162, 16, 16)
        draw.SimpleText(math.Round((self:GetEPLibNWVar("MoneyPerMin", 0) * EPPrinter.Config.boost), 2).."€/Min", font6, 110, -154, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

        surface.SetMaterial(materialFuel)
        surface.SetDrawColor(colorWhite)
        surface.DrawTexturedRect(90, -142, 16, 16)
        local fuel = self:GetEPLibNWVar("Fuel", 0) or 0
        local fuelBarWidth = 135
        local fuelBarHeight = 15
        local fuelBarX = 110
        local fuelBarY = -141
        local fuelPercentage = math.Clamp(fuel / 100, 0, 1)

        draw.RoundedBox(4, fuelBarX, fuelBarY, fuelBarWidth, fuelBarHeight, colorBackground)
        draw.RoundedBox(4, fuelBarX, fuelBarY, fuelBarWidth * fuelPercentage, fuelBarHeight, colorGraphLine)
        draw.SimpleText(math.Round(fuelPercentage * 100).."%", font5, fuelBarX + fuelBarWidth / 2, fuelBarY + fuelBarHeight / 2, colorWhite, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    cam.End3D2D()
-- dev 
    local ply = LocalPlayer()
    local ent = ply:GetEyeTrace().Entity

    if IsValid(ent) and ent:GetClass() == "ep_printer" and IsValid(ply:GetActiveWeapon()) and ply:GetActiveWeapon():GetClass() == "keypadcrack" then
        if input.IsMouseDown(MOUSE_RIGHT) and (not ent.LastRightClick or CurTime() - ent.LastRightClick > 0.3) then
            ent.LastRightClick = CurTime()
            net.Start("EPPrinter.ToggleDestruction")
            net.WriteEntity(ent)
            net.SendToServer()
        end
    end
end
