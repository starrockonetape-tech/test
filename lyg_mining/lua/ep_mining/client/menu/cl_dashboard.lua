--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_mining/lua/ep_mining/client/menu/cl_dashboard.lua
	trace: addons/lyg_mining/lua/autorun/loader_ep_lyg_mining.lua:8: in function 'ClientFile'
	addons/lyg_mining/lua/autorun/loader_ep_lyg_mining.lua:42: in main chunk
]]

local colorWhite      = Color(255, 255, 255)
local colorGreen      = EPLIB.Colors.Get("green")
local colorGrayDark   = Color(43, 43, 43)
local colorGrayLight  = Color(66, 66, 66)
local colorGrayMedium = Color(58, 58, 58)
local colorOrange     = Color(233, 142, 23)
local depositBaseColor = Color(150, 150, 150, 4)
local depositHoverColor = Color(150, 150, 150, 21)
local buttonActiveColor   = Color(150, 150, 150, 150)
local buttonInactiveColor = Color(116, 116, 116, 40)

-- Matériaux
EPLIB.Materials.Set("power", "materials/ep_mining/icons/power.png")
EPLIB.Materials.Set("process", "materials/ep_mining/icons/process.png")


local blinkInterval   = 1
local alphaValue      = 255
local rotationSpeed   = 30
local position        = Vector(26, 18, 35.7)
local size            = Vector(440, 430, 0)
local rotation        = Angle(0, 180, 85)
local scale           = 0.040

local powerMat    = EPLIB.Materials.Get("power")
local fuelMat     = EPLIB.Materials.Get("fuel")
local backpackMat = EPLIB.Materials.Get("backpack")
local processMat  = EPLIB.Materials.Get("process")

local zeroAngle = Angle(0, 0, 0)

local lastClickTime = 0
local clickCooldown = 1
local lerp = Lerp
local mathsin = math.sin

function EPMining.DrawCrusherDashboard(entity)
    local currentTime = CurTime()
    local ply = LocalPlayer()

    local worldPos = entity:LocalToWorld(position)
    local worldAng = entity:LocalToWorldAngles(rotation)
    
    local status       = entity:GetEPLibNWVar("Status") or 0
    local fuelPercentage = entity:GetEPLibNWVar("Fuel") or 0 
    local processOre   = entity:GetEPLibNWVar("ProcessedOreCount") or 0
    local oreCount     = entity:GetEPLibNWVar("OreCount") or 0
    local oreTypeID    = entity:GetEPLibNWVar("OreTypeID") or 0

    local blinkFactor  = currentTime * math.pi / blinkInterval
    local blinkProgress = mathsin(blinkFactor) * 0.5 + 0.5
    local colorValue   = lerp(blinkProgress, 0, 255)
    local colorAlpha   = alphaValue * colorValue / 255
    local rotatedAngle = lerp(mathsin(blinkFactor) * 0.5 + 0.9, 0, 600)
    
    local shootPos  = ply:GetShootPos()
    local aimVector = ply:GetAimVector()
    local planeNormal = worldAng:Up()
    local intersectPos = util.IntersectRayWithPlane(shootPos, aimVector, worldPos, planeNormal)
    
    local isCursorActive  = false
    local isDepositHovered = false

    if intersectPos then
        local localHitPos = WorldToLocal(intersectPos, zeroAngle, worldPos, worldAng)
        local cursorX = localHitPos.x / scale
        local cursorY = -localHitPos.y / scale
        if cursorX >= 13 and cursorX <= 48 and cursorY >= 10 and cursorY <= 45 then
            isCursorActive = true
        end
        if cursorX >= 145 and cursorX <= 295 and cursorY >= 150 and cursorY <= 300 then
            isDepositHovered = true
        end
    end

    cam.Start3D2D(worldPos, worldAng, scale)
        if status ~= 0 then
            draw.RoundedBox(0, 0, 0, size.x, size.y, colorGrayDark)

            surface.SetMaterial(fuelMat)
            surface.SetDrawColor(colorWhite)
            surface.DrawTexturedRect(280, 15, 23, 23)
            
            draw.RoundedBox(4, 305, 15, 106, 21, colorGrayLight)
            local fuelStatus = (fuelPercentage / 100) * 100
            draw.RoundedBox(4, 308, 18, fuelStatus, 15, colorGreen)
            
            local infoText = EPLIB.Lang.Get("EPmining.Dashboard.MineralsProcessing")
            if oreCount > 0 and oreCount == processOre then
                infoText = EPLIB.Lang.Get("EPmining.Dashboard.TakeYourMinerals")
            end

            if oreTypeID == 0 and oreCount == 0 and processOre == 0 then
                surface.SetMaterial(backpackMat)
                surface.SetDrawColor(colorWhite.r, colorWhite.g, colorWhite.b, colorValue)
                surface.DrawTexturedRect(145, 150, 150, 150)
                draw.RoundedBox(4, 132, 140, 175, 175, depositBaseColor)
                infoText = EPLIB.Lang.Get("EPmining.Dashboard.DepositMinerals")
                if isDepositHovered then
                    draw.RoundedBox(4, 132, 140, 175, 175, depositHoverColor)
                end
            else
                local angle = currentTime * rotationSpeed
                local rotated = Angle(0, angle, 0)
                
                surface.SetMaterial(processMat)
                surface.SetDrawColor(colorWhite)
                surface.DrawTexturedRectRotated(220, 200, 150, 150, rotatedAngle)
                
                local processStatus = (oreCount > 0) and ((processOre / oreCount) * 206) or 0
                draw.RoundedBox(4, 110, 300, 212, 41, colorGrayLight)
                draw.RoundedBox(4, 113, 303, processStatus, 35, Color(50, 190, 104, colorAlpha))
                
                draw.RoundedBox(2, 128, 350, 182, 30, colorGrayLight)
                draw.RoundedBox(2, 128, 378, 182, 3, EPMining.Config.Mining.Ore[oreTypeID].color)
                draw.SimpleText(EPMining.Config.Mining.Ore[oreTypeID].name, EPLIB.Fonts.Get(10), 220, 350, colorWhite, TEXT_ALIGN_CENTER)
            end

            draw.RoundedBox(0, 0, 395, 440, 35, colorGrayMedium)
            draw.RoundedBox(0, 0, 395, 440, 5, colorOrange)
            draw.SimpleText(infoText, EPLIB.Fonts.Get(9), 210, 402, colorWhite, TEXT_ALIGN_CENTER)
        end

        local buttonColor = isCursorActive and buttonActiveColor or buttonInactiveColor
        draw.RoundedBox(4, 13, 10, 35, 35, buttonColor)
        surface.SetMaterial(powerMat)
        surface.SetDrawColor(colorWhite)
        surface.DrawTexturedRect(19, 15, 23, 23)
    cam.End3D2D()

    local useKey = input.LookupBinding("+use")
    if useKey and input.IsKeyDown(input.GetKeyCode(useKey)) and (currentTime - lastClickTime) > clickCooldown then
        lastClickTime = currentTime
        if isCursorActive then
            net.Start("EPMining.Crusher")
            net.WriteUInt(1, 6)
            net.WriteEntity(entity)
            net.WriteUInt(1, 1)
            net.SendToServer()
        elseif isDepositHovered then
            net.Start("EPMining.Crusher")
            net.WriteUInt(2, 6)
            net.WriteEntity(entity)
            net.SendToServer()
        end
    end
end
