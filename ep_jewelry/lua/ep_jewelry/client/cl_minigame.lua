--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ep_jewelry/lua/ep_jewelry/client/cl_minigame.lua
	trace: addons/ep_jewelry/lua/autorun/load_ep_jewelry.lua:8: in function 'ClientFile'
	addons/ep_jewelry/lua/autorun/load_ep_jewelry.lua:36: in main chunk
]]

EPJewelry = EPJewelry or {}
EPJewelry.Minigame = EPJewelry.Minigame or {}

-- ============================================
-- SAFECRACKING MINIGAME - Crochetage de coffre
-- ============================================

local SAFE = {}
SAFE.Active = false
SAFE.Failed = false
SAFE.Success = false
SAFE.OnSuccess = nil
SAFE.OnFail = nil

-- conf chest
SAFE.Combination = {}
SAFE.CurrentStep = 1
SAFE.MaxSteps = 3
SAFE.DialAngle = 0 
SAFE.TargetNumber = 0
SAFE.Direction = 1 
SAFE.RequiredDirection = 1
SAFE.NumbersOnDial = 60 
SAFE.Tolerance = 2 
SAFE.LastKeyPress = 0
SAFE.FoundNumbers = {}
SAFE.HintStrength = 0
SAFE.LastClickTime = 0
SAFE.ShakeAmount = 0
SAFE.TimeLimit = 45
SAFE.StartTime = 0

local color_background = Color(39, 39, 39)
local color_header = Color(140, 0, 255)
local color_box = Color(54, 54, 54)
local color_text = Color(255, 255, 255)
local color_text_faded = Color(255, 255, 255, 156)
local color_bar_bg = Color(54, 54, 54)
local color_bar_fill = Color(140, 0, 255)
local color_success = Color(87, 241, 125)
local color_fail = Color(236, 43, 43)
local color_hint = Color(72, 223, 147)
local color_dial_bg = Color(30, 30, 34)
local color_dial_ring = Color(70, 70, 80)
local color_dial_tick = Color(100, 100, 110)
local color_dial_handle = Color(140, 0, 255)
local color_dial_center = Color(80, 0, 180)

local function GenerateCombination()
    SAFE.Combination = {}
    for i = 1, SAFE.MaxSteps do
        SAFE.Combination[i] = math.random(0, SAFE.NumbersOnDial - 1)
    end
    SAFE.DirectionPattern = {1, -1, 1}
end

local function AngleToNumber(angle)
    local normalized = (360 - angle) % 360
    return math.floor((normalized / 360) * SAFE.NumbersOnDial) % SAFE.NumbersOnDial
end

local function NumberToAngle(num)
    return (360 - (num / SAFE.NumbersOnDial) * 360) % 360
end

local function NumberDistance(a, b)
    local diff = math.abs(a - b)
    return math.min(diff, SAFE.NumbersOnDial - diff)
end

local function CheckNumber()
    local currentNum = AngleToNumber(SAFE.DialAngle)
    local targetNum = SAFE.Combination[SAFE.CurrentStep]
    local distance = NumberDistance(currentNum, targetNum)
    
    return distance <= SAFE.Tolerance
end

local function CalculateHint()
    local currentNum = AngleToNumber(SAFE.DialAngle)
    local targetNum = SAFE.Combination[SAFE.CurrentStep]
    local distance = NumberDistance(currentNum, targetNum)
    
    if distance <= 5 then
        return 1 - (distance / 5)
    end
    return 0
end

function EPJewelry.Minigame.StartSafe(onSuccess, onFail)
    SAFE.Active = true
    SAFE.Failed = false
    SAFE.Success = false
    SAFE.CurrentStep = 1
    SAFE.OnSuccess = onSuccess
    SAFE.OnFail = onFail
    SAFE.DialAngle = 0
    SAFE.Direction = 0
    SAFE.FoundNumbers = {}
    SAFE.HintStrength = 0
    SAFE.StartTime = CurTime()
    SAFE.ShakeAmount = 0
    
    GenerateCombination()
    SAFE.RequiredDirection = SAFE.DirectionPattern[1]
    
    CreateSafeFrame()
end

local function CloseSafeMinigame()
    SAFE.Active = false
    
    if IsValid(SAFE.Frame) then
        SAFE.Frame:Close()
        SAFE.Frame = nil
    end
end

local function ValidateNumber()
    if CheckNumber() then
        surface.PlaySound("buttons/lever7.wav")
        table.insert(SAFE.FoundNumbers, SAFE.Combination[SAFE.CurrentStep])
        
        if SAFE.CurrentStep >= SAFE.MaxSteps then
            SAFE.Success = true
            surface.PlaySound("doors/door_metal_thin_open1.wav")
            
            timer.Simple(1, function()
                CloseSafeMinigame()
                if SAFE.OnSuccess then
                    SAFE.OnSuccess()
                end
            end)
        else
            SAFE.CurrentStep = SAFE.CurrentStep + 1
            SAFE.RequiredDirection = SAFE.DirectionPattern[SAFE.CurrentStep]
            SAFE.Direction = 0
        end
    else
        SAFE.ShakeAmount = 10
        surface.PlaySound("buttons/button10.wav")
    end
end

local function DrawCircle(x, y, radius, segments, col)
    draw.NoTexture()
    surface.SetDrawColor(col)
    local verts = {}
    for i = 0, segments do
        local a = (i / segments) * math.pi * 2
        table.insert(verts, {
            x = x + math.cos(a) * radius,
            y = y + math.sin(a) * radius
        })
    end
    surface.DrawPoly(verts)
end

local function DrawRing(x, y, radius, thickness, segments, col)
    surface.SetDrawColor(col)
    for r = radius - thickness, radius do
        for i = 0, segments do
            local a = (i / segments) * math.pi * 2
            local nextA = ((i + 1) / segments) * math.pi * 2
            surface.DrawLine(
                x + math.cos(a) * r,
                y + math.sin(a) * r,
                x + math.cos(nextA) * r,
                y + math.sin(nextA) * r
            )
        end
    end
end

function CreateSafeFrame()
    if IsValid(SAFE.Frame) then
        SAFE.Frame:Close()
    end
    
    local panelW = EPJewelry.ss(460)
    local panelH = EPJewelry.ss(580)
    
    local frame = vgui.Create("DFrame")
    frame:SetSize(panelW, panelH)
    frame:Center()
    frame:SetTitle("")
    frame:SetDraggable(false)
    frame:ShowCloseButton(false)
    frame:MakePopup()
    frame:SetDeleteOnClose(true)
    
    frame.Paint = function(self, w, h)
        local shakeX = math.random(-SAFE.ShakeAmount, SAFE.ShakeAmount) * 0.1
        local shakeY = math.random(-SAFE.ShakeAmount, SAFE.ShakeAmount) * 0.1
        
        draw.RoundedBox(6, shakeX, shakeY, w, h, color_background)
        
        draw.RoundedBoxEx(6, shakeX, shakeY, w, EPJewelry.ss(15), color_header, true, true, false, false)
        
        draw.SimpleText(EPLIB.Lang.Get("EPJewelry.minigame.title"), EPLIB.Fonts.Get(12, "Gotham Bold", true), w/2 + shakeX, EPJewelry.ss(35) + shakeY, color_text, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        
        local dirText = SAFE.RequiredDirection == 1 and EPLIB.Lang.Get("EPJewelry.minigame.right") or EPLIB.Lang.Get("EPJewelry.minigame.left")
        local dirColor = SAFE.RequiredDirection == 1 and Color(100, 180, 255) or Color(180, 130, 255)
        draw.SimpleText(EPLIB.Lang.Get("EPJewelry.minigame.turn"):format(dirText), EPLIB.Fonts.Get(8, "Gotham Bold", true), w/2 + shakeX, EPJewelry.ss(58) + shakeY, dirColor, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        
        draw.SimpleText(EPLIB.Lang.Get("EPJewelry.minigame.validate"), EPLIB.Fonts.Get(6, "Gotham Bold", true), w/2 + shakeX, EPJewelry.ss(76) + shakeY, color_text_faded, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        
        local dialCenterX = w / 2 + shakeX
        local dialCenterY = EPJewelry.ss(240) + shakeY
        local dialRadius = EPJewelry.ss(115)
        local segments = 64
        
        if SAFE.HintStrength > 0 then
            local glowAlpha = SAFE.HintStrength * 180
            local glowRadius = dialRadius + EPJewelry.ss(8)
            DrawRing(dialCenterX, dialCenterY, glowRadius, 3, segments, Color(color_hint.r, color_hint.g, color_hint.b, glowAlpha))
        end
        
        DrawCircle(dialCenterX + 2, dialCenterY + 2, dialRadius + 4, segments, Color(15, 15, 18, 180))
        
        DrawCircle(dialCenterX, dialCenterY, dialRadius + 3, segments, color_dial_ring)
        
        DrawCircle(dialCenterX, dialCenterY, dialRadius, segments, color_dial_bg)
        
        DrawRing(dialCenterX, dialCenterY, dialRadius, 2, segments, Color(60, 60, 68))
        
        for i = 0, SAFE.NumbersOnDial - 1 do
            local angle = math.rad(NumberToAngle(i) - 90)
            
            if i % 5 == 0 then
                local tickStart = dialRadius - EPJewelry.ss(32)
                local tickEnd = dialRadius - EPJewelry.ss(24)
                surface.SetDrawColor(color_text)
                surface.DrawLine(
                    dialCenterX + math.cos(angle) * tickStart,
                    dialCenterY + math.sin(angle) * tickStart,
                    dialCenterX + math.cos(angle) * tickEnd,
                    dialCenterY + math.sin(angle) * tickEnd
                )
                
                local numRadius = dialRadius - EPJewelry.ss(16)
                local x = dialCenterX + math.cos(angle) * numRadius
                local y = dialCenterY + math.sin(angle) * numRadius
                draw.SimpleText(tostring(i), EPLIB.Fonts.Get(5, "Gotham Bold", true), x, y, color_text, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            else
                
                local tickStart = dialRadius - EPJewelry.ss(28)
                local tickEnd = dialRadius - EPJewelry.ss(25)
                surface.SetDrawColor(color_dial_tick)
                surface.DrawLine(
                    dialCenterX + math.cos(angle) * tickStart,
                    dialCenterY + math.sin(angle) * tickStart,
                    dialCenterX + math.cos(angle) * tickEnd,
                    dialCenterY + math.sin(angle) * tickEnd
                )
            end
        end
        
        local arrowY = dialCenterY - dialRadius - EPJewelry.ss(12)
        draw.NoTexture()
        surface.SetDrawColor(color_header)
        surface.DrawPoly({
            {x = dialCenterX, y = arrowY + EPJewelry.ss(18)},
            {x = dialCenterX - EPJewelry.ss(8), y = arrowY},
            {x = dialCenterX + EPJewelry.ss(8), y = arrowY}
        })
        
        local currentNum = AngleToNumber(SAFE.DialAngle)
        draw.SimpleText(tostring(currentNum), EPLIB.Fonts.Get(14, "Gotham Bold", true), dialCenterX, dialCenterY, color_text, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        
        local handleAngle = math.rad(SAFE.DialAngle)
        local handleLen = EPJewelry.ss(48)
        surface.SetDrawColor(color_dial_handle)
        surface.DrawLine(
            dialCenterX,
            dialCenterY,
            dialCenterX + math.cos(handleAngle - math.pi/2) * handleLen,
            dialCenterY + math.sin(handleAngle - math.pi/2) * handleLen
        )
        
        DrawCircle(dialCenterX, dialCenterY, EPJewelry.ss(7), 16, color_dial_center)
        DrawCircle(dialCenterX, dialCenterY, EPJewelry.ss(4), 16, color_dial_handle)
        
        local comboY = EPJewelry.ss(395)
        draw.SimpleText(EPLIB.Lang.Get("EPJewelry.minigame.combination"), EPLIB.Fonts.Get(8, "Gotham Bold", true), w/2, comboY, color_text_faded, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        
        local stepBoxW = EPJewelry.ss(50)
        local stepBoxH = EPJewelry.ss(50)
        local stepGap = EPJewelry.ss(12)
        local totalW = SAFE.MaxSteps * stepBoxW + (SAFE.MaxSteps - 1) * stepGap
        local stepStartX = w/2 - totalW / 2
        
        for i = 1, SAFE.MaxSteps do
            local boxX = stepStartX + (i - 1) * (stepBoxW + stepGap)
            local boxY = comboY + EPJewelry.ss(18)
            
            local boxColor = color_box
            local textColor = Color(100, 100, 100)
            local text = "?"
            
            if SAFE.FoundNumbers[i] then
                boxColor = Color(40, 100, 55)
                textColor = color_success
                text = tostring(SAFE.FoundNumbers[i])
            elseif i == SAFE.CurrentStep then
                boxColor = Color(60, 30, 100)
                textColor = Color(180, 140, 255)
            end
            
            draw.RoundedBox(6, boxX, boxY, stepBoxW, stepBoxH, boxColor)
            draw.SimpleText(text, EPLIB.Fonts.Get(14, "Gotham Bold", true), boxX + stepBoxW/2, boxY + stepBoxH/2, textColor, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            
            local dirSymbol = SAFE.DirectionPattern[i] == 1 and ">" or "<"
            local dirCol = color_text_faded
            if i == SAFE.CurrentStep then
                dirCol = color_header
            elseif SAFE.FoundNumbers[i] then
                dirCol = color_success
            end
            draw.SimpleText(dirSymbol, EPLIB.Fonts.Get(6, "Gotham Bold", true), boxX + stepBoxW/2, boxY + stepBoxH + EPJewelry.ss(10), dirCol, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
        
        local timeLeft = math.max(0, SAFE.TimeLimit - (CurTime() - SAFE.StartTime))
        local timeFrac = timeLeft / SAFE.TimeLimit
        local barX = EPJewelry.ss(30)
        local barY = h - EPJewelry.ss(40)
        local barW = w - EPJewelry.ss(60)
        local barH = EPJewelry.ss(18)
        
        draw.RoundedBox(4, barX, barY, barW, barH, color_bar_bg)
        
        local fillColor = color_bar_fill
        if timeLeft < 10 then
            fillColor = color_fail
        end
        local fillW = math.max(0, barW * timeFrac)
        if fillW > 0 then
            draw.RoundedBox(4, barX, barY, fillW, barH, fillColor)
        end
        
        draw.SimpleText(string.format("%.1fs", timeLeft), EPLIB.Fonts.Get(6, "Gotham Bold", true), w/2, barY + barH/2, Color(255, 255, 255, 180), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        
        if SAFE.Success then
            draw.RoundedBox(0, shakeX, shakeY, w, h, Color(0, 0, 0, 150))
            draw.RoundedBox(8, w/2 - EPJewelry.ss(110), h/2 - EPJewelry.ss(25), EPJewelry.ss(220), EPJewelry.ss(50), color_success)
            draw.RoundedBox(8, w/2 - EPJewelry.ss(108), h/2 - EPJewelry.ss(23), EPJewelry.ss(216), EPJewelry.ss(46), Color(54, 54, 54, 157))
            draw.SimpleText(EPLIB.Lang.Get("EPJewelry.minigame.unlocked"), EPLIB.Fonts.Get(8, "Gotham Bold", true), w/2, h/2, color_success, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        elseif SAFE.Failed then
            draw.RoundedBox(0, shakeX, shakeY, w, h, Color(0, 0, 0, 150))
            draw.RoundedBox(8, w/2 - EPJewelry.ss(110), h/2 - EPJewelry.ss(25), EPJewelry.ss(220), EPJewelry.ss(50), color_fail)
            draw.RoundedBox(8, w/2 - EPJewelry.ss(108), h/2 - EPJewelry.ss(23), EPJewelry.ss(216), EPJewelry.ss(46), Color(54, 54, 54, 157))
            draw.SimpleText(EPLIB.Lang.Get("EPJewelry.minigame.failed"), EPLIB.Fonts.Get(8, "Gotham Bold", true), w/2, h/2, color_fail, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
    end
    
    frame.OnClose = function()
        if SAFE.Active and not SAFE.Success then
            SAFE.Active = false
            SAFE.Failed = true
            if SAFE.OnFail then
                SAFE.OnFail()
            end
        end
    end
    
    SAFE.Frame = frame
end

hook.Add("Think", "EPJewelry:SafeThink", function()
    if not SAFE.Active or SAFE.Failed or SAFE.Success then return end
    
    if CurTime() - SAFE.StartTime > SAFE.TimeLimit then
        SAFE.Failed = true
        surface.PlaySound("buttons/button10.wav")
        
        timer.Simple(1.5, function()
            CloseSafeMinigame()
            if SAFE.OnFail then
                SAFE.OnFail()
            end
        end)
        return
    end
    
    if SAFE.ShakeAmount > 0 then
        SAFE.ShakeAmount = SAFE.ShakeAmount - FrameTime() * 30
        if SAFE.ShakeAmount < 0 then SAFE.ShakeAmount = 0 end
    end
    
    local rotateSpeed = 120 * FrameTime()
    local moved = false
    
    if input.IsKeyDown(KEY_A) or input.IsKeyDown(KEY_LEFT) then
        SAFE.DialAngle = (SAFE.DialAngle - rotateSpeed) % 360
        SAFE.Direction = -1
        moved = true
    elseif input.IsKeyDown(KEY_D) or input.IsKeyDown(KEY_RIGHT) then
        SAFE.DialAngle = (SAFE.DialAngle + rotateSpeed) % 360
        SAFE.Direction = 1
        moved = true
    end
    
    SAFE.HintStrength = CalculateHint()
    
    if moved and SAFE.HintStrength > 0.5 and CurTime() - SAFE.LastClickTime > 0.1 then
        SAFE.LastClickTime = CurTime()
        surface.PlaySound("buttons/lightswitch2.wav")
    end
    
    if input.IsKeyDown(KEY_SPACE) and CurTime() - SAFE.LastKeyPress > 0.3 then
        SAFE.LastKeyPress = CurTime()
        
        if SAFE.Direction ~= 0 and SAFE.Direction ~= SAFE.RequiredDirection then
            SAFE.ShakeAmount = 5
            surface.PlaySound("buttons/button16.wav")
        else
            ValidateNumber()
        end
    end
    
    if input.IsKeyDown(KEY_ESCAPE) and CurTime() - SAFE.LastKeyPress > 0.3 then
        SAFE.Failed = true
        CloseSafeMinigame()
        if SAFE.OnFail then
            SAFE.OnFail()
        end
    end
end)

EPJewelry.Minigame.StartMaze = EPJewelry.Minigame.StartSafe

concommand.Add("epj_test_safe", function()
    EPJewelry.Minigame.StartSafe(
        function()
            print("Coffre déverrouillé!")
        end,
        function()
            print("Échec du crochetage!")
        end
    )
end)