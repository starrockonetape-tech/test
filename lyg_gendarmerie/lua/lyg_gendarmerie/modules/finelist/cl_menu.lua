--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_gendarmerie/lua/lyg_gendarmerie/modules/finelist/cl_menu.lua
	trace: addons/lyg_gendarmerie/lua/autorun/loader_ep_lyg_gen.lua:6: in function 'ClientFile'
	addons/lyg_gendarmerie/lua/autorun/loader_ep_lyg_gen.lua:44: in main chunk
]]

-------------------------------------------------------------------------------------
-- FineList
-------------------------------------------------------------------------------------
net.Receive("LYGGM:FineList", function()
    local target = net.ReadEntity()
    local fineList = EPLIB.Nets.ReadTable()

    local frame = vgui.Create("DFrame")
    frame:SetTitle("")
    frame:SetSize(400, 600)
    frame:Center()
    frame:MakePopup()
    frame:ShowCloseButton(false)

    frame.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, Color(50, 50, 50, 200))
        draw.RoundedBoxEx(6, 0, 0, 8, h, Color(255, 128, 0), true, false, true, false)
        draw.SimpleText("Carnet d'amendes", EPLIB.Fonts.Get(10), frame:GetWide() / 2, 15, Color(255, 255, 255), TEXT_ALIGN_CENTER)
    end

    local closeButton = vgui.Create("DButton", frame)
    closeButton:SetText("X")
    closeButton:SetFont(EPLIB.Fonts.Get(10))
    closeButton:SetSize(40, 40)
    closeButton:SetPos(frame:GetWide() - 50, 10)
    closeButton.Paint = function(self, w, h)
        if self:IsHovered() then
            draw.RoundedBox(6, 0, 0, w, h, Color(174, 99, 0))
        else
            draw.RoundedBox(6, 0, 0, w, h, Color(255, 128, 0))
        end
    end
    closeButton:SetTextColor(Color(255, 255, 255))
    closeButton.DoClick = function()
        frame:Close()
    end

    local searchBox = vgui.Create("DTextEntry", frame)
    searchBox:SetSize(360, 30)
    searchBox:SetPos(25, 60)
    searchBox:SetPlaceholderText("Rechercher une amende...")
    searchBox:SetFont(EPLIB.Fonts.Get(7))
    searchBox.Paint = function(self, w, h)
        draw.RoundedBox(4, 4, 0, w - 4, h, Color(68, 68, 68, 126))
        
        local text = self:GetValue()
        surface.SetFont(self:GetFont())
        local textWidth, textHeight = surface.GetTextSize(text)
        
        local xPos = (w - textWidth) / 2
        local yPos = (h - textHeight) / 2
        
        if text == "" then
            draw.SimpleText("Rechercher ...", self:GetFont(), w / 2, h / 2, Color(150, 150, 150), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        else
            draw.SimpleText(text, self:GetFont(), xPos, yPos, Color(255, 255, 255), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        end
    end


    local finesPanel = vgui.Create("DScrollPanel", frame)
    finesPanel:SetSize(360, 430)
    finesPanel:SetPos(25, 105)
    local scrollBar = finesPanel:GetVBar()

    scrollBar.Paint = function(self, w, h) return end
    scrollBar.btnGrip.Paint = function(self, w, h) 
        draw.RoundedBox(4, 4, 0, w - 4, h, Color(223, 130, 25))
    end

    scrollBar.Paint = function(self, w, h)
        return
    end

    scrollBar.btnUp.Paint = function(self, w, h)
        return
    end

    scrollBar.btnDown.Paint = function(self, w, h)
        return
    end

    local totalAmount = 0
    local selectedFines = {}

    local totalLabel = vgui.Create("DLabel", frame)
    totalLabel:SetPos(25, 550)
    totalLabel:SetSize(380, 30)
    totalLabel:SetFont(EPLIB.Fonts.Get(10))
    totalLabel:SetText("Total: 0 €")
    totalLabel:SetTextColor(Color(255, 255, 255))

    local function CreateFineEntry(fine)
        local isChecked = selectedFines[fine.text] or false

        local checkboxPanel = vgui.Create("DPanel", finesPanel)
        checkboxPanel:Dock(TOP)
        checkboxPanel:SetTall(40)
        checkboxPanel:DockMargin(0, 0, 0, 5)
        checkboxPanel.Paint = function(self, w, h)
            draw.RoundedBox(4, 0, 0, w, h, Color(70, 70, 70, 255))
        end

        local checkbox = vgui.Create("DCheckBox", checkboxPanel)
        checkbox:SetPos(8, 7)
        checkbox:SetSize(25, 25)
        checkbox:SetChecked(isChecked)

        checkbox.Paint = function(self, w, h)
            if self:GetChecked() then
                draw.RoundedBox(6, 1, 1, w-2, h-2, Color(46, 204, 113))
                draw.SimpleText("✔", EPLIB.Fonts.Get(6), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            else
                draw.RoundedBox(6, 1, 1, w-2, h-2, Color(122, 122, 122))
            end
            if self:IsHovered() then
                surface.SetDrawColor(Color(255, 255, 255, 100))
                surface.DrawRect(0, 0, w, h)
            end
        end

        local label = vgui.Create("DLabel", checkboxPanel)
        label:SetPos(40, 12)
        label:SetText(fine.text .. " - " .. fine.amount .. " €")
        label:SetFont(EPLIB.Fonts.Get(6))
        label:SizeToContents()
        label:SetTextColor(Color(255, 255, 255))

        checkbox.OnChange = function(self, checked)
            if checked then
                totalAmount = totalAmount + fine.amount
                selectedFines[fine.text] = fine
            else
                totalAmount = totalAmount - fine.amount
                selectedFines[fine.text] = nil
            end
            totalLabel:SetText("Total: " .. totalAmount .. " €")
        end
    end

    local function PopulateFineList(searchText)
        finesPanel:Clear()

        for _, fine in ipairs(fineList) do
            if string.find(string.lower(fine.text), string.lower(searchText)) then
                CreateFineEntry(fine)
            end
        end
    end

    searchBox.OnChange = function(self)
        local searchText = self:GetValue()
        PopulateFineList(searchText)
    end

    PopulateFineList("")

    local payeButton = vgui.Create("DButton", frame)
    payeButton:SetSize(100, 40)
    payeButton:SetPos(280, 545)
    payeButton:SetText("Envoyer")
    payeButton:SetTextColor(color_white)
    payeButton:SetFont(EPLIB.Fonts.Get(8))

    payeButton.Paint = function(s, w, h)
        draw.RoundedBox(6, 0, 0, w, h, s:IsHovered() and Color(41, 187, 119) or Color(55, 224, 111))
        EPLIB.UI.drawRoundedMaterial(1, 1, w-2, h-2, 8, EPLIB.Materials.Get("line_patern"), Color(129,129,129,82), w, 100)
    end

    payeButton.DoClick = function()
        local finesToSend = {}
        for _, fine in pairs(selectedFines) do
            table.insert(finesToSend, fine)
        end
    
        net.Start("LYGGM:GM")
        net.WriteUInt(7, 6)
        net.WriteUInt(totalAmount, 25)
        EPLIB.Nets.WriteTable(finesToSend)
        net.WriteEntity(target)
        net.SendToServer()
        frame:Close()
    end

end)

net.Receive("LYGGM:FineListGive", function()
    local money = net.ReadUInt(25)
    local fineList = EPLIB.Nets.ReadTable()

    local frame = vgui.Create("DFrame")

    frame:SetTitle("")
    frame:SetSize(400, 500)
    frame:Center()
    frame:MakePopup()
    frame:ShowCloseButton(false)

    frame.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, Color(50, 50, 50, 200))
        draw.RoundedBoxEx(6, 0, 0, 8, h, Color(255, 128, 0), true, false, true, false)
        draw.SimpleText("Votre amende", EPLIB.Fonts.Get(10), frame:GetWide() / 2, 15, Color(255, 255, 255), TEXT_ALIGN_CENTER)
        draw.RoundedBox(6, 20, 45, w-40, h-140, Color(50, 50, 50, 200))

        local startY = 50 
        local lineHeight = 25
        local total = 0

        for i, fine in ipairs(fineList) do
            local reasonText = fine.text .. " + " .. fine.amount .. "€"
            total = total + fine.amount
            draw.SimpleText(reasonText, EPLIB.Fonts.Get(5), frame:GetWide() / 2, startY + (i - 1) * lineHeight, Color(255, 255, 255), TEXT_ALIGN_CENTER)
        end
        draw.SimpleText("A payer : " .. total .. " €", EPLIB.Fonts.Get(8), frame:GetWide() / 2, 415, Color(255, 255, 255), TEXT_ALIGN_CENTER)
    end


    local payeButton = vgui.Create("DButton", frame)
    payeButton:SetSize(100, 40)
    payeButton:SetPos(95, 450)
    payeButton:SetText("Payer")
    payeButton:SetTextColor(color_white)
    payeButton:SetFont(EPLIB.Fonts.Get(8))

    payeButton.Paint = function(s, w, h)
        draw.RoundedBox(6, 0, 0, w, h, s:IsHovered() and Color(41, 187, 119) or Color(55, 224, 111))
        EPLIB.UI.drawRoundedMaterial(1, 1, w-2, h-2, 8, EPLIB.Materials.Get("line_patern"), Color(129,129,129,82), w, 100)
    end

    payeButton.DoClick = function()
        net.Start("LYGGM:GM")
        net.WriteUInt(8, 6)
        net.SendToServer()
        frame:Close()
    end

    local rejectButton = vgui.Create("DButton", frame)
    rejectButton:SetSize(100, 40)
    rejectButton:SetPos(205, 450)
    rejectButton:SetText("Refuser")
    rejectButton:SetTextColor(color_white)
    rejectButton:SetFont(EPLIB.Fonts.Get(8))

    rejectButton.Paint = function(s, w, h)
        draw.RoundedBox(6, 0, 0, w, h, s:IsHovered() and Color(187, 41, 41) or Color(224, 55, 55))
        EPLIB.UI.drawRoundedMaterial(1, 1, w-2, h-2, 8, EPLIB.Materials.Get("line_patern"), Color(129,129,129,82), w, 100)
    end

    rejectButton.DoClick = function()
        net.Start("LYGGM:GM")
        net.WriteUInt(9, 6)
        net.SendToServer()
        frame:Close()
    end

end)
