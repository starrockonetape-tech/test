--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_mayor/lua/lyg_mayor/client/cl_core.lua
	trace: addons/lyg_mayor/lua/autorun/loader_lyg_mayor.lua:9: in function 'ClientFile'
	addons/lyg_mayor/lua/autorun/loader_lyg_mayor.lua:31: in main chunk
]]

LYGMayor = LYGMayor or {}

local ORANGE = EPLIB.Colors.Get("orange") or Color(255, 140, 0)
local BG_DARK = Color(35, 35, 35)
local BG_LIGHTER = Color(50, 50, 55)
local BG_HOVER = Color(60, 60, 65)

function LYGMayor.openMenu()
    if not LocalPlayer():isMayor() then
        LocalPlayer():ChatPrint("[Loterie] Vous devez être maire")
        return
    end

    if IsValid(LYGMayor.MenuFrame) then
        LYGMayor.MenuFrame:Remove()
    end
    
    local frame = vgui.Create("LYG:Panel")
    frame:SetHeader("Menu Maire")
    frame:SetFrameSize(1000, 650)
    LYGMayor.MenuFrame = frame
    
    -- Left panel - Actions Rapides
    local leftPanel = vgui.Create("DPanel", frame)
    leftPanel:SetPos(ss(20), ss(60))
    leftPanel:SetSize(ss(300), ss(570))
    leftPanel.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, BG_DARK)
    end
    
    local yPos = ss(15)
    
    -- Title
    local titleLeft = vgui.Create("DLabel", leftPanel)
    titleLeft:SetPos(ss(20), yPos)
    titleLeft:SetSize(ss(260), ss(30))
    titleLeft:SetFont(EPLIB.Fonts.Get(8, "Gotham Bold", true))
    titleLeft:SetText("Actions Rapides")
    titleLeft:SetTextColor(ORANGE)
    
    yPos = yPos + ss(45)
    
    -- Lockdown
    local lockdownBtn = vgui.Create("DButton", leftPanel)
    lockdownBtn:SetPos(ss(20), yPos)
    lockdownBtn:SetSize(ss(260), ss(45))
    lockdownBtn:SetText("")
    lockdownBtn.Paint = function(self, w, h)
        local col = self:IsHovered() and Color(220, 60, 60) or Color(180, 50, 50)
        draw.RoundedBox(6, 0, 0, w, h, col)
        draw.SimpleText("Couvre Feu", EPLIB.Fonts.Get(7, "Gotham Bold", true), ss(20), h / 2, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end
    lockdownBtn.DoClick = function()
        RunConsoleCommand("darkrp", "lockdown")
        notification.AddLegacy("Lockdown activé!", NOTIFY_GENERIC, 3)
        surface.PlaySound("buttons/button9.wav")
    end
    
    yPos = yPos + ss(55)
    
    -- Unlock lockdown
    local unlockBtn = vgui.Create("DButton", leftPanel)
    unlockBtn:SetPos(ss(20), yPos)
    unlockBtn:SetSize(ss(260), ss(45))
    unlockBtn:SetText("")
    unlockBtn.Paint = function(self, w, h)
        local col = self:IsHovered() and Color(60, 180, 60) or Color(50, 150, 50)
        draw.RoundedBox(6, 0, 0, w, h, col)
        draw.SimpleText("Lever Couvre Feu", EPLIB.Fonts.Get(7, "Gotham Bold", true), ss(20), h / 2, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end
    unlockBtn.DoClick = function()
        RunConsoleCommand("darkrp", "unlockdown")
        notification.AddLegacy("Lockdown levé!", NOTIFY_GENERIC, 3)
        surface.PlaySound("buttons/button9.wav")
    end
    
    yPos = yPos + ss(65)
    
    -- Wanted section
    -- local wantedLabel = vgui.Create("DLabel", leftPanel)
    -- wantedLabel:SetPos(ss(20), yPos)
    -- wantedLabel:SetSize(ss(260), ss(25))
    -- wantedLabel:SetFont(EPLIB.Fonts.Get(7, "Gotham Bold", true))
    -- wantedLabel:SetText("Wanted")
    -- wantedLabel:SetTextColor(Color(200, 200, 200))
    
    -- yPos = yPos + ss(35)
    
    -- local wantedEntry = vgui.Create("DTextEntry", leftPanel)
    -- wantedEntry:SetPos(ss(20), yPos)
    -- wantedEntry:SetSize(ss(260), ss(35))
    -- wantedEntry:SetPlaceholderText("Nom du joueur...")
    -- wantedEntry:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true))
    -- wantedEntry.Paint = function(self, w, h)
    --     draw.RoundedBox(6, 0, 0, w, h, BG_LIGHTER)
    --     self:DrawTextEntryText(Color(255, 255, 255), ORANGE, Color(255, 255, 255))
    -- end
    
    -- yPos = yPos + ss(45)
    
    -- local reasonEntry = vgui.Create("DTextEntry", leftPanel)
    -- reasonEntry:SetPos(ss(20), yPos)
    -- reasonEntry:SetSize(ss(260), ss(35))
    -- reasonEntry:SetPlaceholderText("Raison...")
    -- reasonEntry:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true))
    -- reasonEntry.Paint = function(self, w, h)
    --     draw.RoundedBox(6, 0, 0, w, h, BG_LIGHTER)
    --     self:DrawTextEntryText(Color(255, 255, 255), ORANGE, Color(255, 255, 255))
    -- end
    
    -- yPos = yPos + ss(45)
    
    -- local wantedBtn = vgui.Create("DButton", leftPanel)
    -- wantedBtn:SetPos(ss(20), yPos)
    -- wantedBtn:SetSize(ss(260), ss(40))
    -- wantedBtn:SetText("")
    -- wantedBtn.Paint = function(self, w, h)
    --     local col = self:IsHovered() and Color(255, 160, 20) or ORANGE
    --     draw.RoundedBox(6, 0, 0, w, h, col)
    --     draw.SimpleText("⚠ Mettre Wanted", EPLIB.Fonts.Get(7, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    -- end
    -- wantedBtn.DoClick = function()
    --     local name = wantedEntry:GetValue()
    --     local reason = reasonEntry:GetValue()
    --     if name ~= "" and reason ~= "" then
    --         RunConsoleCommand("darkrp", "wanted", name, reason)
    --         notification.AddLegacy(name .. " mis en wanted!", NOTIFY_GENERIC, 3)
    --         surface.PlaySound("buttons/button9.wav")
    --     else
    --         notification.AddLegacy("Remplissez tous les champs!", NOTIFY_ERROR, 3)
    --         surface.PlaySound("buttons/button10.wav")
    --     end
    -- end
    
    -- yPos = yPos + ss(50)
    
    -- local unwantedBtn = vgui.Create("DButton", leftPanel)
    -- unwantedBtn:SetPos(ss(20), yPos)
    -- unwantedBtn:SetSize(ss(260), ss(40))
    -- unwantedBtn:SetText("")
    -- unwantedBtn.Paint = function(self, w, h)
    --     local col = self:IsHovered() and Color(70, 150, 70) or Color(60, 130, 60)
    --     draw.RoundedBox(6, 0, 0, w, h, col)
    --     draw.SimpleText("✓ Retirer Wanted", EPLIB.Fonts.Get(7, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    -- end
    -- unwantedBtn.DoClick = function()
    --     local name = wantedEntry:GetValue()
    --     if name ~= "" then
    --         RunConsoleCommand("darkrp", "unwanted", name)
    --         notification.AddLegacy(name .. " retiré wanted!", NOTIFY_GENERIC, 3)
    --         surface.PlaySound("buttons/button9.wav")
    --     else
    --         notification.AddLegacy("Entrez un nom!", NOTIFY_ERROR, 3)
    --         surface.PlaySound("buttons/button10.wav")
    --     end
    -- end
    
    -- Right panel - Lois & Salaire
    local rightPanel = vgui.Create("DPanel", frame)
    rightPanel:SetPos(ss(340), ss(60))
    rightPanel:SetSize(ss(640), ss(570))
    rightPanel.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, BG_DARK)
    end
    
    yPos = ss(15)
    
    -- Title
    local titleRight = vgui.Create("DLabel", rightPanel)
    titleRight:SetPos(ss(20), yPos)
    titleRight:SetSize(ss(400), ss(30))
    titleRight:SetFont(EPLIB.Fonts.Get(8, "Gotham Bold", true))
    titleRight:SetText("Gestion des Lois")
    titleRight:SetTextColor(ORANGE)
    
    yPos = yPos + ss(45)
    
    -- Add law
    local addLawEntry = vgui.Create("DTextEntry", rightPanel)
    addLawEntry:SetPos(ss(20), yPos)
    addLawEntry:SetSize(ss(490), ss(35))
    addLawEntry:SetPlaceholderText("Nouvelle loi...")
    addLawEntry:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true))
    addLawEntry.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, BG_LIGHTER)
        self:DrawTextEntryText(Color(255, 255, 255), ORANGE, Color(255, 255, 255))
    end
    
    local addLawBtn = vgui.Create("DButton", rightPanel)
    addLawBtn:SetPos(ss(520), yPos)
    addLawBtn:SetSize(ss(100), ss(35))
    addLawBtn:SetText("")
    addLawBtn.Paint = function(self, w, h)
        local col = self:IsHovered() and Color(255, 160, 20) or ORANGE
        draw.RoundedBox(6, 0, 0, w, h, col)
        draw.SimpleText("+ Ajouter", EPLIB.Fonts.Get(7, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    addLawBtn.DoClick = function()
        local lawText = addLawEntry:GetValue()
        if lawText ~= "" then
            RunConsoleCommand("darkrp", "addlaw", lawText)
            addLawEntry:SetValue("")
            notification.AddLegacy("Loi ajoutée!", NOTIFY_GENERIC, 3)
            surface.PlaySound("buttons/button9.wav")
        else
            notification.AddLegacy("Entrez une loi!", NOTIFY_ERROR, 3)
            surface.PlaySound("buttons/button10.wav")
        end
    end
    addLawEntry.OnEnter = function() addLawBtn:DoClick() end
    
    yPos = yPos + ss(50)
    
    -- Remove law
    local removeLawLabel = vgui.Create("DLabel", rightPanel)
    removeLawLabel:SetPos(ss(20), yPos)
    removeLawLabel:SetSize(ss(600), ss(25))
    removeLawLabel:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true))
    removeLawLabel:SetText("Supprimer une loi (ID)")
    removeLawLabel:SetTextColor(Color(200, 200, 200))
    
    yPos = yPos + ss(30)
    
    local removeLawEntry = vgui.Create("DTextEntry", rightPanel)
    removeLawEntry:SetPos(ss(20), yPos)
    removeLawEntry:SetSize(ss(490), ss(35))
    removeLawEntry:SetPlaceholderText("ID de la loi (ex: 1, 2, 3...)")
    removeLawEntry:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true))
    removeLawEntry:SetNumeric(true)
    removeLawEntry.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, BG_LIGHTER)
        self:DrawTextEntryText(Color(255, 255, 255), ORANGE, Color(255, 255, 255))
    end
    
    local removeLawBtn = vgui.Create("DButton", rightPanel)
    removeLawBtn:SetPos(ss(520), yPos)
    removeLawBtn:SetSize(ss(100), ss(35))
    removeLawBtn:SetText("")
    removeLawBtn.Paint = function(self, w, h)
        local col = self:IsHovered() and Color(220, 60, 60) or Color(180, 50, 50)
        draw.RoundedBox(6, 0, 0, w, h, col)
        draw.SimpleText("Retirer", EPLIB.Fonts.Get(7, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    removeLawBtn.DoClick = function()
        local lawID = removeLawEntry:GetValue()
        if lawID ~= "" then
            RunConsoleCommand("darkrp", "removelaw", lawID)
            removeLawEntry:SetValue("")
            notification.AddLegacy("Loi #" .. lawID .. " retirée!", NOTIFY_GENERIC, 3)
            surface.PlaySound("buttons/button14.wav")
        else
            notification.AddLegacy("Entrez un ID!", NOTIFY_ERROR, 3)
            surface.PlaySound("buttons/button10.wav")
        end
    end
    removeLawEntry.OnEnter = function() removeLawBtn:DoClick() end
    
    yPos = yPos + ss(60)
    
    local salaryLabel = vgui.Create("DLabel", rightPanel)
    salaryLabel:SetPos(ss(20), yPos)
    salaryLabel:SetSize(ss(600), ss(30))
    salaryLabel:SetFont(EPLIB.Fonts.Get(8, "Gotham Bold", true))
    salaryLabel:SetText("Gestion de la Loterie")
    salaryLabel:SetTextColor(ORANGE)
    
    yPos = yPos + ss(40)
    
    local jackpotSlider = vgui.Create("LYG:Slider", rightPanel)
    jackpotSlider:SetPos(ss(20), yPos)
    jackpotSlider:SetSize(ss(600), ss(64))
    jackpotSlider:SetLabel("Prix du Ticket de Loterie")
    jackpotSlider:SetMinMax(100, 150000)
    jackpotSlider:SetDecimals(0)
    jackpotSlider:SetSuffix("€")
    jackpotSlider:SetValue(5000)
    
    yPos = yPos + ss(74)
    
    local lotteryBtn = vgui.Create("DButton", rightPanel)
    lotteryBtn:SetPos(ss(20), yPos)
    lotteryBtn:SetSize(ss(600), ss(50))
    lotteryBtn:SetText("")
    lotteryBtn.Paint = function(self, w, h)
        local col = self:IsHovered() and Color(ORANGE.r + 20, ORANGE.g + 20, ORANGE.b) or ORANGE
        draw.RoundedBox(6, 0, 0, w, h, col)
        draw.SimpleText("Lancer une Loterie Geante", EPLIB.Fonts.Get(8, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    lotteryBtn.DoClick = function()
        local ticketPrice = jackpotSlider:GetValue()
        if ticketPrice <= 0 then
            notification.AddLegacy("Le prix du ticket doit être supérieur à 0!", NOTIFY_ERROR, 3)
            surface.PlaySound("buttons/button10.wav")
            return
        end
        
        net.Start("LYGMayor:Lottery:Request")
            net.WriteUInt(ticketPrice, 32)
        net.SendToServer()
        
        notification.AddLegacy("Loterie lancée! Prix du ticket: " .. DarkRP.formatMoney(ticketPrice), NOTIFY_GENERIC, 5)
        surface.PlaySound("buttons/button9.wav")
        
        if IsValid(LYGMayor.MenuFrame) then
            LYGMayor.MenuFrame:Remove()
        end
    end
    
    yPos = yPos + ss(60)
    

end

-- Chat command
hook.Add("OnPlayerChat", "LYGMayor:ChatCommand", function(ply, text)
    if ply ~= LocalPlayer() then return end
    
    local cmd = string.lower(text)
    if cmd == "/maire" or cmd == "!maire" or cmd == "/mayor" or cmd == "!mayor" then
        LYGMayor.openMenu()
        return true
    end
end)

-- Console command
concommand.Add("lyg_mayor_menu", function()
    LYGMayor.openMenu()
end)

-------------------
-- LOTTERY SYSTEM
-------------------

LYGMayor.LotteryPopup = nil
LYGMayor.LotterySpinner = nil
LYGMayor.LotteryParticipants = {}

-- Charger le matériau du triangle
EPLIB.Materials.Set("lottery_triangle", "materials/triangle.png")

net.Receive("LYGMayor:Lottery:Request", function()
    local ticketPrice = net.ReadUInt(32)
    local mayorName = net.ReadString()
    
    if IsValid(LYGMayor.LotteryPopup) then
        LYGMayor.LotteryPopup:Remove()
    end
    
    local popup = vgui.Create("DPanel")
    popup:SetPos(ss(20), ScrH() / 2 - ss(150))
    popup:SetSize(ss(350), ss(200))
    LYGMayor.LotteryPopup = popup
    
    local BG_MAIN = Color(40, 40, 40, 250)
    local HEADER_BG = Color(61, 61, 61)
    
    popup.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, BG_MAIN)
        
        draw.RoundedBoxEx(6, 0, 0, w, ss(40), HEADER_BG, true, true, false, false)
        draw.SimpleText("LOTERIE GEANTE", EPLIB.Fonts.Get(8, "Gotham Bold", true), w / 2, ss(20), color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        
        draw.SimpleText(mayorName .. " lance une loterie!", EPLIB.Fonts.Get(6, "Gotham Bold", true), w / 2, ss(75), color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        
        draw.SimpleText("Prix du ticket:", EPLIB.Fonts.Get(6, "Gotham Bold", true), w / 2, ss(105), Color(180, 180, 180), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        draw.SimpleText(DarkRP.formatMoney(ticketPrice), EPLIB.Fonts.Get(7, "Gotham Bold", true), w / 2, ss(125), ORANGE, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    
    local yesBtn = vgui.Create("DButton", popup)
    yesBtn:SetPos(ss(20), ss(145))
    yesBtn:SetSize(ss(150), ss(40))
    yesBtn:SetText("")
    yesBtn.Paint = function(self, w, h)
        local col = self:IsHovered() and Color(ORANGE.r + 20, ORANGE.g + 20, ORANGE.b) or ORANGE
        draw.RoundedBox(6, 0, 0, w, h, col)
        draw.SimpleText("PARTICIPER", EPLIB.Fonts.Get(7, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    yesBtn.DoClick = function()
        net.Start("LYGMayor:Lottery:Join")
        net.SendToServer()
        
        surface.PlaySound("buttons/button9.wav")
        popup:Remove()
    end
    
    local noBtn = vgui.Create("DButton", popup)
    noBtn:SetPos(ss(180), ss(145))
    noBtn:SetSize(ss(150), ss(40))
    noBtn:SetText("")
    noBtn.Paint = function(self, w, h)
        local col = self:IsHovered() and Color(60, 60, 65) or Color(50, 50, 55)
        draw.RoundedBox(6, 0, 0, w, h, col)
        draw.SimpleText("REFUSER", EPLIB.Fonts.Get(7, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    noBtn.DoClick = function()
        surface.PlaySound("buttons/button10.wav")
        popup:Remove()
    end
    
    timer.Simple(55, function()
        if IsValid(popup) then
            popup:Remove()
        end
    end)
end)

net.Receive("LYGMayor:Lottery:Spin", function()
    local participantCount = net.ReadUInt(8)
    local winnerIndex = net.ReadUInt(8) -- Index du gagnant (0-based)
    
    LYGMayor.LotteryParticipants = {}
    
    for i = 1, participantCount do
        table.insert(LYGMayor.LotteryParticipants, {
            name = net.ReadString(),
            color = Color(math.random(20, 255), math.random(10, 255), math.random(20, 255))
        })
    end
    
    if IsValid(LYGMayor.LotteryPopup) then
        LYGMayor.LotteryPopup:Remove()
    end
    
    local wheel = vgui.Create("DPanel")
    wheel:SetPos(ScrW() - ss(420), ScrH() / 2 - ss(200))
    wheel:SetSize(ss(400), ss(400))
    LYGMayor.LotterySpinner = wheel
    
    local startTime = CurTime()
    local spinDuration = 10
    
    local anglePerSlice = 360 / participantCount
    local winnerCenterAngle = winnerIndex * anglePerSlice + (anglePerSlice / 2)
    local targetAngle = 270 - winnerCenterAngle
    local totalRotations = 15 * 360 + targetAngle
    
    wheel.Paint = function(self, w, h)
        local centerX = w / 2
        local centerY = h / 2
        local radius = math.min(w, h) / 2 - ss(20)
        
        draw.RoundedBox(8, 0, 0, w, h, Color(40, 40, 40, 200))
        
        local elapsed = CurTime() - startTime
        local progress = math.min(elapsed / spinDuration, 1)
        local easeProgress = 1 - math.pow(1 - progress, 3)
        local rotation = easeProgress * totalRotations
        
        local anglePerSlice = 360 / participantCount
        
        for i = 1, participantCount do
            local participant = LYGMayor.LotteryParticipants[i]
            local startAngle = (i - 1) * anglePerSlice + rotation
            local endAngle = i * anglePerSlice + rotation
            
            local vertices = {}
            table.insert(vertices, {x = centerX, y = centerY})
            
            for angle = startAngle, endAngle, 5 do
                local rad = math.rad(angle)
                table.insert(vertices, {
                    x = centerX + math.cos(rad) * radius,
                    y = centerY + math.sin(rad) * radius
                })
            end
            
            local rad = math.rad(endAngle)
            table.insert(vertices, {
                x = centerX + math.cos(rad) * radius,
                y = centerY + math.sin(rad) * radius
            })
            
            surface.SetDrawColor(participant.color)
            draw.NoTexture()
            surface.DrawPoly(vertices)
            
            surface.SetDrawColor(40, 40, 40)
            local rad1 = math.rad(startAngle)
            local rad2 = math.rad(endAngle)
            surface.DrawLine(centerX, centerY, centerX + math.cos(rad1) * radius, centerY + math.sin(rad1) * radius)
            
            local midAngle = (startAngle + endAngle) / 2
            local textRad = math.rad(midAngle)
            local textX = centerX + math.cos(textRad) * (radius * 0.6)
            local textY = centerY + math.sin(textRad) * (radius * 0.6)
            
            draw.SimpleText(participant.name, EPLIB.Fonts.Get(6, "Gotham Bold", true), textX, textY, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
        
        draw.NoTexture()
        surface.SetDrawColor(40, 40, 40)
        local circleVertices = {}
        for angle = 0, 360, 10 do
            local rad = math.rad(angle)
            table.insert(circleVertices, {
                x = centerX + math.cos(rad) * ss(40),
                y = centerY + math.sin(rad) * ss(40)
            })
        end
        surface.DrawPoly(circleVertices)
        
        local triSize = ss(20)
        surface.SetDrawColor(color_white)
        draw.NoTexture()
        surface.DrawPoly({
            {x = centerX, y = ss(15) + triSize},
            {x = centerX - triSize, y = ss(15)},
            {x = centerX + triSize, y = ss(15)}
        })
        
        
        -- draw.SimpleText("TIRAGE EN COURS", EPLIB.Fonts.Get(8, "Gotham Bold", true), centerX, h - ss(20), color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
end)

net.Receive("LYGMayor:Lottery:End", function()
    timer.Simple(10.5, function()
        if IsValid(LYGMayor.LotterySpinner) then
            LYGMayor.LotterySpinner:Remove()
        end
    end)
end)

net.Receive("LYGMayor:Lottery:Winner", function()
    local winnerIndex = net.ReadUInt(8)
    local winnerName = net.ReadString()
    local winnerAmount = net.ReadUInt(32)
    
    timer.Simple(10.5, function()
        if IsValid(LYGMayor.LotterySpinner) then
            LYGMayor.LotterySpinner:Remove()
        end
        
        LYGMayor.ShowWinnerPopup(winnerName, winnerAmount)
    end)
end)

function LYGMayor.ShowWinnerPopup(winnerName, amount)
    local popup = vgui.Create("DPanel")
    popup:SetPos(ScrW() / 2 - ss(300), ScrH() / 2 - ss(150))
    popup:SetSize(ss(600), ss(300))
    
    popup.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, Color(40, 40, 40, 250))
        
        local time = CurTime()
        local pulse = math.abs(math.sin(time * 2)) * 0.2 + 0.8
        local headerCol = Color(ORANGE.r * pulse, ORANGE.g * pulse, ORANGE.b * pulse)
        draw.RoundedBoxEx(6, 0, 0, w, ss(50), headerCol, true, true, false, false)
        
        draw.SimpleText("FELICITATIONS", EPLIB.Fonts.Get(9, "Gotham Bold", true), w / 2, ss(25), color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        
        draw.SimpleText("Vous avez gagné la loterie!", EPLIB.Fonts.Get(7, "Gotham Bold", true), w / 2, ss(100), color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        
        draw.SimpleText(DarkRP.formatMoney(amount), EPLIB.Fonts.Get(12, "Gotham Bold", true), w / 2, ss(160), ORANGE, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        
        draw.SimpleText("a été ajouté à votre compte", EPLIB.Fonts.Get(6, "Gotham Bold", true), w / 2, ss(220), Color(180, 180, 180), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    
    surface.PlaySound("ui/achievement_earned.wav")
    
    timer.Simple(8, function()
        if IsValid(popup) then
            popup:AlphaTo(0, 0.5, 0, function()
                popup:Remove()
            end)
        end
    end)
end
