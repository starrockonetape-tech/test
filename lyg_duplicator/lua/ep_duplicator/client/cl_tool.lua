--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_duplicator/lua/ep_duplicator/client/cl_tool.lua
	trace: addons/lyg_duplicator/lua/autorun/load_ep_duplicator.lua:15: in function 'ClientFile'
	addons/lyg_duplicator/lua/autorun/load_ep_duplicator.lua:37: in main chunk
]]


EPDup.ManageMenuOpen = false
EPDup.ConstructionsOrder = EPDup.ConstructionsOrder or {}

function EPDup.loadConstructionsOrder()
    local data = file.Read("epdup_order.json", "DATA")
    if data then
        EPDup.ConstructionsOrder = util.JSONToTable(data) or {}
    end
end

function EPDup.saveConstructionsOrder()
    file.Write("epdup_order.json", util.TableToJSON(EPDup.ConstructionsOrder))
end

function EPDup.getOrderedConstructions()
    local ordered = {}
    local existing = {}
    
    for _, name in ipairs(EPDup.ConstructionsOrder) do
        if EPDup.SavedConstructions[name] then
            table.insert(ordered, name)
            existing[name] = true
        end
    end
    
    for name, _ in pairs(EPDup.SavedConstructions) do
        if not existing[name] then
            table.insert(ordered, name)
        end
    end
    
    return ordered
end

hook.Add("Initialize", "EPDup:LoadOrder", EPDup.loadConstructionsOrder)

function EPDup.openManageMenu()
    if EPDup.ManageMenuOpen then return end
    EPDup.ManageMenuOpen = true
    
    local frame = vgui.Create("LYG:Panel")
    frame:SetHeader("Mes Constructions")
    frame:SetFrameSize(800, 600)
    
    local count = table.Count(EPDup.SavedConstructions)
    local infoLabel = vgui.Create("DLabel", frame)
    infoLabel:SetPos(ss(20), ss(50))
    infoLabel:SetSize(ss(760), ss(20))
    infoLabel:SetFont(EPLIB.Fonts.Get(6,"Gotham Bold", true))
    infoLabel:SetTextColor(Color(150, 150, 150))
    infoLabel:SetText(count .. " construction(s) sauvegardée(s)")
    infoLabel:SetContentAlignment(5)
    
    local scroll = vgui.Create("DScrollPanel", frame)
    scroll:SetPos(ss(20), ss(80))
    scroll:SetSize(ss(760), ss(420))
    
    local sbar = scroll:GetVBar()
    sbar:SetWide(ss(6))
    sbar.Paint = function(self, w, h) draw.RoundedBox(3, 0, 0, w, h, Color(50, 50, 55, 150)) end
    sbar.btnGrip.Paint = function(self, w, h) draw.RoundedBox(3, 0, 0, w, h, Color(255, 140, 0)) end
    sbar.btnUp.Paint = function() end
    sbar.btnDown.Paint = function() end
    
    local yPos = 0
    local selectedConstruction = nil
    local selectedPanel = nil
    local panelList = {}
    local dragging = nil
    local dragOffset = 0
    local dragGhost = nil
    
    local orderedNames = EPDup.getOrderedConstructions()
    
    local function repositionPanels(includeDragging)
        local y = 0
        for i, pnl in ipairs(panelList) do
            if pnl ~= dragging or includeDragging then
                pnl:SetPos(0, y)
                pnl.targetY = y
            end
            y = y + ss(75)
        end
    end
    
    local function saveOrder()
        local newOrder = {}
        for _, pnl in ipairs(panelList) do
            table.insert(newOrder, pnl.constructionName)
        end
        EPDup.ConstructionsOrder = newOrder
        EPDup.saveConstructionsOrder()
    end
    
    for _, name in ipairs(orderedNames) do
        local construction = EPDup.SavedConstructions[name]
        if not construction then continue end
        local panel = vgui.Create("DPanel", scroll)
        panel:SetPos(0, yPos)
        panel:SetSize(scroll:GetWide() - ss(10), ss(70))
        panel.constructionName = name
        panel.isSelected = false
        panel.isDragging = false
        panel.targetY = yPos
        table.insert(panelList, panel)
        
        panel.Paint = function(self, w, h)
            local bgCol = self.isSelected and Color(60, 60, 70) or Color(45, 45, 52)
            if self.isDragging then
                bgCol = Color(70, 70, 80)
            end
            draw.RoundedBox(6, 0, 0, w, h, bgCol)
            
            draw.SimpleText(name, EPLIB.Fonts.Get(8, "Gotham Bold", true), ss(45), ss(20), Color(255, 255, 255), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            draw.SimpleText(construction.propsCount .. " props", EPLIB.Fonts.Get(6,"Gotham Bold", true), ss(45), ss(45), Color(150, 150, 150), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            
            local date = os.date("%d/%m/%Y %H:%M", construction.timestamp)
            draw.SimpleText(date, EPLIB.Fonts.Get(6,"Gotham Bold", true), w - ss(110), ss(35), Color(120, 120, 120), TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
        end
        
        local dragHandle = vgui.Create("DButton", panel)
        dragHandle:SetPos(ss(5), ss(15))
        dragHandle:SetSize(ss(30), ss(40))
        dragHandle:SetText("")
        dragHandle:SetCursor("sizeall")
        dragHandle.Paint = function(self, w, h)
            local col = (self:IsHovered() or panel.isDragging) and Color(255, 140, 0) or Color(100, 100, 110)
            surface.SetDrawColor(col.r, col.g, col.b, col.a or 255)
            LYGLIB.DrawMaterial("reorder-four.png", ss(2), ss(8), w - ss(4), h - ss(16))
        end
        
        dragHandle.OnMousePressed = function(self, keyCode)
            if keyCode == MOUSE_LEFT then
                dragging = panel
                panel.isDragging = true
                local _, my = scroll:LocalCursorPos()
                local _, py = panel:GetPos()
                dragOffset = my - py
                panel:SetZPos(100)
            end
        end
        
        dragHandle.OnMouseReleased = function(self, keyCode)
            if keyCode == MOUSE_LEFT and dragging == panel then
                panel.isDragging = false
                panel:SetZPos(0)
                dragging = nil
                repositionPanels(true)
                saveOrder()
                surface.PlaySound("buttons/button9.wav")
            end
        end
        
        local selectBtn = vgui.Create("DButton", panel)
        selectBtn:SetPos(ss(35), 0)
        selectBtn:SetSize(panel:GetWide() - ss(105), ss(70))
        selectBtn:SetText("")
        selectBtn.Paint = function(self, w, h)
            if self:IsHovered() and not panel.isSelected then
                draw.RoundedBox(6, 0, 0, w, h, Color(50, 50, 60, 100))
            end
        end
        selectBtn.DoClick = function()
            if selectedPanel then
                selectedPanel.isSelected = false
            end
            panel.isSelected = true
            selectedPanel = panel
            selectedConstruction = name
        end
        
        local editBtn = vgui.Create("DButton", panel)
        editBtn:SetPos(panel:GetWide() - ss(95), ss(20))
        editBtn:SetSize(ss(35), ss(35))
        editBtn:SetText("")
        editBtn.Paint = function(self, w, h)
            local col = self:IsHovered() and Color(122, 122, 122) or Color(173, 173, 173)
            draw.RoundedBox(4, 0, 0, w, h, col)
            surface.SetDrawColor(color_white)
            LYGLIB.DrawMaterial("text-sharp.png", ss(5), ss(5), w - ss(10), h - ss(10))
        end
        editBtn.DoClick = function()
            local editFrame = vgui.Create("LYG:Panel")
            editFrame:SetHeader("Renommer Construction")
            editFrame:SetFrameSize(400, 180)
            
            local infoLabel = vgui.Create("DLabel", editFrame)
            infoLabel:SetPos(ss(20), ss(60))
            infoLabel:SetSize(ss(360), ss(20))
            infoLabel:SetFont(EPLIB.Fonts.Get(6,"Gotham Bold", true))
            infoLabel:SetTextColor(Color(150, 150, 150))
            infoLabel:SetText("Nouveau nom de la construction")
            infoLabel:SetContentAlignment(5)
            
            local textEntry = vgui.Create("DTextEntry", editFrame)
            textEntry:SetPos(ss(40), ss(90))
            textEntry:SetSize(ss(320), ss(35))
            textEntry:SetValue(name)
            textEntry:SetFont(EPLIB.Fonts.Get(6,"Gotham Bold", true))
            textEntry.Paint = function(self, w, h)
                draw.RoundedBox(6, 0, 0, w, h, Color(50, 50, 55))
                self:DrawTextEntryText(Color(255, 255, 255), Color(100, 180, 255), Color(255, 255, 255))
            end
            textEntry:RequestFocus()
            textEntry:SelectAllText()
            
            local btnCancel = vgui.Create("DButton", editFrame)
            btnCancel:SetPos(ss(40), ss(135))
            btnCancel:SetSize(ss(150), ss(35))
            btnCancel:SetText("")
            btnCancel.Paint = function(self, w, h)
                local col = self:IsHovered() and Color(70, 70, 75) or Color(60, 60, 65)
                draw.RoundedBox(6, 0, 0, w, h, col)
                draw.SimpleText("Annuler", EPLIB.Fonts.Get(7,"Gotham Bold", true), w / 2, h / 2, Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            end
            btnCancel.DoClick = function() editFrame:Close() end
            
            local btnSave = vgui.Create("DButton", editFrame)
            btnSave:SetPos(ss(210), ss(135))
            btnSave:SetSize(ss(150), ss(35))
            btnSave:SetText("")
            btnSave.Paint = function(self, w, h)
                local col = self:IsHovered() and Color(255, 160, 20) or Color(255, 140, 0)
                draw.RoundedBox(6, 0, 0, w, h, col)
                draw.SimpleText("Renommer", EPLIB.Fonts.Get(7,"Gotham Bold", true), w / 2, h / 2, Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            end
            btnSave.DoClick = function()
                local newName = textEntry:GetValue()
                if newName and newName ~= "" and newName ~= name then
                    if EPDup.SavedConstructions[newName] then
                        notification.AddLegacy("Ce nom existe déjà!", NOTIFY_ERROR, 3)
                        surface.PlaySound("buttons/button10.wav")
                        return
                    end
                
                    EPDup.SavedConstructions[newName] = EPDup.SavedConstructions[name]
                    EPDup.SavedConstructions[name] = nil
                    EPDup.saveLocalData()
                    
                    notification.AddLegacy("Construction renommée!", NOTIFY_GENERIC, 3)
                    surface.PlaySound("buttons/button9.wav")
                    editFrame:Close()
                    frame:Close()
                    timer.Simple(0.1, function() EPDup.openManageMenu() end)
                else
                    surface.PlaySound("buttons/button10.wav")
                    notification.AddLegacy("Entrez un nom valide!", NOTIFY_ERROR, 3)
                end
            end
            
            textEntry.OnEnter = function() btnSave:DoClick() end
        end
        
        local deleteBtn = vgui.Create("DButton", panel)
        deleteBtn:SetPos(panel:GetWide() - ss(50), ss(20))
        deleteBtn:SetSize(ss(35), ss(35))
        deleteBtn:SetText("")
        deleteBtn.Paint = function(self, w, h)
            local col = self:IsHovered() and Color(220, 60, 60) or Color(180, 50, 50, 200)
            draw.RoundedBox(4, 0, 0, w, h, col)
            surface.SetDrawColor(color_white)
            LYGLIB.DrawMaterial("trash-sharp.png", ss(5), ss(5), w - ss(10), h - ss(10))
        end
        deleteBtn.DoClick = function()
            local confirmFrame = vgui.Create("LYG:Panel")
            confirmFrame:SetHeader("Supprimer Construction")
            confirmFrame:SetFrameSize(420, 230)
            
            local iconPanel = vgui.Create("DPanel", confirmFrame)
            iconPanel:SetPos(ss(160), ss(55))
            iconPanel:SetSize(ss(100), ss(100))
            iconPanel.Paint = function(self, w, h)
                draw.RoundedBox(50, 0, 0, w, h, Color(220, 60, 60, 30))
                surface.SetDrawColor(Color(220, 60, 60))
                LYGLIB.DrawMaterial("trash-sharp.png", ss(25), ss(25), w - ss(50), h - ss(50))
            end
            
            local msgLabel = vgui.Create("DLabel", confirmFrame)
            msgLabel:SetPos(ss(20), ss(160))
            msgLabel:SetSize(ss(380), ss(20))
            msgLabel:SetFont(EPLIB.Fonts.Get(7,"Gotham Bold", true))
            msgLabel:SetTextColor(Color(255, 255, 255))
            msgLabel:SetText("Supprimer '" .. name .. "' ?")
            msgLabel:SetContentAlignment(5)
            
            local btnCancel = vgui.Create("DButton", confirmFrame)
            btnCancel:SetPos(ss(30), ss(185))
            btnCancel:SetSize(ss(180), ss(40))
            btnCancel:SetText("")
            btnCancel.Paint = function(self, w, h)
                local col = self:IsHovered() and Color(70, 70, 75) or Color(60, 60, 65)
                draw.RoundedBox(6, 0, 0, w, h, col)
                draw.SimpleText("Annuler", EPLIB.Fonts.Get(8,"Gotham Bold", true), w / 2, h / 2, Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            end
            btnCancel.DoClick = function() confirmFrame:Close() end
            
            local btnConfirm = vgui.Create("DButton", confirmFrame)
            btnConfirm:SetPos(ss(220), ss(185))
            btnConfirm:SetSize(ss(180), ss(40))
            btnConfirm:SetText("")
            btnConfirm.Paint = function(self, w, h)
                local col = self:IsHovered() and Color(240, 80, 80) or Color(220, 60, 60)
                draw.RoundedBox(6, 0, 0, w, h, col)
                draw.SimpleText("Supprimer", EPLIB.Fonts.Get(8,"Gotham Bold", true), w / 2, h / 2, Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            end
            btnConfirm.DoClick = function()
                EPDup.deleteConstruction(name)
                notification.AddLegacy("Construction supprimée!", NOTIFY_GENERIC, 3)
                surface.PlaySound("buttons/button9.wav")
                confirmFrame:Close()
                frame:Close()
                timer.Simple(0.1, function() EPDup.openManageMenu() end)
            end
        end
        
        yPos = yPos + ss(75)
    end
    
    scroll.Think = function(self)
        if dragging and IsValid(dragging) then
            local _, my = self:LocalCursorPos()
            local newY = math.Clamp(my - dragOffset, 0, math.max(0, #panelList * ss(75) - ss(70)))
            dragging:SetPos(0, newY)
            
            local dragIndex = 0
            for i, pnl in ipairs(panelList) do
                if pnl == dragging then
                    dragIndex = i
                    break
                end
            end
            
            local targetIndex = math.Clamp(math.floor((newY + ss(35)) / ss(75)) + 1, 1, #panelList)
            
            if targetIndex ~= dragIndex then
                table.remove(panelList, dragIndex)
                table.insert(panelList, targetIndex, dragging)
                repositionPanels()
            end
        end
        
        for _, pnl in ipairs(panelList) do
            if pnl ~= dragging and pnl.targetY then
                local _, curY = pnl:GetPos()
                if curY ~= pnl.targetY then
                    local newY = Lerp(FrameTime() * 10, curY, pnl.targetY)
                    if math.abs(newY - pnl.targetY) < 1 then
                        newY = pnl.targetY
                    end
                    pnl:SetPos(0, newY)
                end
            end
        end
        
        if dragging and not input.IsMouseDown(MOUSE_LEFT) then
            dragging.isDragging = false
            dragging:SetZPos(0)
            local oldDragging = dragging
            dragging = nil
            repositionPanels(true)
            saveOrder()
            surface.PlaySound("buttons/button9.wav")
        end
    end
    
    scroll.OnMouseReleased = function(self, keyCode)
        if keyCode == MOUSE_LEFT and dragging then
            dragging.isDragging = false
            dragging:SetZPos(0)
            dragging = nil
            repositionPanels(true)
            saveOrder()
            surface.PlaySound("buttons/button9.wav")
        end
    end
    
    hook.Add("VGUIMousePressed", "EPDup_DragRelease", function(pnl, keyCode)
        if keyCode == MOUSE_LEFT and not dragging then return end
    end)
    
    hook.Add("VGUIMouseReleased", "EPDup_DragRelease", function(pnl, keyCode)
        if keyCode == MOUSE_LEFT and dragging then
            dragging.isDragging = false
            dragging:SetZPos(0)
            dragging = nil
            repositionPanels(true)
            saveOrder()
            surface.PlaySound("buttons/button9.wav")
        end
    end)
    
    frame.OnRemove = function()
        EPDup.ManageMenuOpen = false
        hook.Remove("VGUIMouseReleased", "EPDup_DragRelease")
        hook.Remove("VGUIMousePressed", "EPDup_DragRelease")
    end
    
    if count == 0 then
        local emptyLabel = vgui.Create("DLabel", scroll)
        emptyLabel:SetPos(0, ss(150))
        emptyLabel:SetSize(scroll:GetWide(), ss(30))
        emptyLabel:SetFont(EPLIB.Fonts.Get(6,"Gotham Bold", true))
        emptyLabel:SetTextColor(Color(120, 120, 120))
        emptyLabel:SetText("Aucune construction sauvegardée")
        emptyLabel:SetContentAlignment(5)
    end
    
    local btnY = ss(520)
    local spacing = ss(10)
    local totalWidth = ss(800) - ss(40)
    local btnW = (totalWidth - (spacing * 2)) / 3 
    
    local removeAllBtn = vgui.Create("DButton", frame)
    removeAllBtn:SetPos(ss(20), btnY)
    removeAllBtn:SetSize(btnW, ss(50))
    removeAllBtn:SetText("")
    removeAllBtn.Paint = function(self, w, h)
        local col = self:IsHovered() and Color(255, 80, 80) or Color(200, 50, 50)
        draw.RoundedBox(6, 0, 0, w, h, col)
        draw.SimpleText("Supprimer Tous", EPLIB.Fonts.Get(8,"Gotham Bold", true), w / 2, h / 2 - ss(8), Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        draw.SimpleText("Props Spawnés", EPLIB.Fonts.Get(6,"Gotham Bold", true), w / 2, h / 2 + ss(8), Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    removeAllBtn.DoClick = function()
        local confirmFrame = vgui.Create("LYG:Panel")
        confirmFrame:SetHeader("Confirmation")
        confirmFrame:SetFrameSize(450, 240)
        
        local iconPanel = vgui.Create("DPanel", confirmFrame)
        iconPanel:SetPos(ss(185), ss(55))
        iconPanel:SetSize(ss(80), ss(80))
        iconPanel.Paint = function(self, w, h)
            draw.RoundedBox(50, 0, 0, w, h, Color(255, 80, 80, 30))
            surface.SetDrawColor(Color(255, 80, 80))
            LYGLIB.DrawMaterial("warning-outline.png", ss(20), ss(20), w - ss(38), h - ss(40))
        end
        
        local msgLabel = vgui.Create("DLabel", confirmFrame)
        msgLabel:SetPos(ss(30), ss(145))
        msgLabel:SetSize(ss(390), ss(20))
        msgLabel:SetFont(EPLIB.Fonts.Get(5,"Gotham Bold", true))
        msgLabel:SetTextColor(Color(255, 255, 255))
        msgLabel:SetText("Voulez-vous vraiment supprimer tous les props spawnés ?")
        msgLabel:SetContentAlignment(5)
        
        local warningLabel = vgui.Create("DLabel", confirmFrame)
        warningLabel:SetPos(ss(30), ss(165))
        warningLabel:SetSize(ss(390), ss(18))
        warningLabel:SetFont(EPLIB.Fonts.Get(5.5,"Gotham Bold", true))
        warningLabel:SetTextColor(Color(255, 120, 120))
        warningLabel:SetText("Cette action est irréversible !")
        warningLabel:SetContentAlignment(5)
        
        local btnCancel = vgui.Create("DButton", confirmFrame)
        btnCancel:SetPos(ss(35), ss(195))
        btnCancel:SetSize(ss(185), ss(40))
        btnCancel:SetText("")
        btnCancel.Paint = function(self, w, h)
            local col = self:IsHovered() and Color(70, 70, 75) or Color(60, 60, 65)
            draw.RoundedBox(6, 0, 0, w, h, col)
            draw.SimpleText("Annuler", EPLIB.Fonts.Get(8,"Gotham Bold", true), w / 2, h / 2, Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
        btnCancel.DoClick = function() confirmFrame:Close() end
        
        local btnConfirm = vgui.Create("DButton", confirmFrame)
        btnConfirm:SetPos(ss(230), ss(195))
        btnConfirm:SetSize(ss(185), ss(40))
        btnConfirm:SetText("")
        btnConfirm.Paint = function(self, w, h)
            local col = self:IsHovered() and Color(255, 100, 100) or Color(220, 60, 60)
            draw.RoundedBox(6, 0, 0, w, h, col)
            draw.SimpleText("Supprimer", EPLIB.Fonts.Get(8,"Gotham Bold", true), w / 2, h / 2, Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
        btnConfirm.DoClick = function()
            net.Start("EPDup:Net")
            net.WriteUInt(6, 4)
            net.SendToServer()
            notification.AddLegacy("Props supprimés!", NOTIFY_GENERIC, 3)
            surface.PlaySound("buttons/button9.wav")
            confirmFrame:Close()
        end
    end
    
    local loadBtn = vgui.Create("DButton", frame)
    loadBtn:SetPos(ss(20) + btnW + spacing, btnY)
    loadBtn:SetSize(btnW, ss(50))
    loadBtn:SetText("")
    loadBtn.Paint = function(self, w, h)
        local col = self:IsHovered() and Color(255, 160, 20) or Color(255, 140, 0)
        draw.RoundedBox(6, 0, 0, w, h, col)
        draw.SimpleText("Spawn", EPLIB.Fonts.Get(8,"Gotham Bold", true), w / 2, h / 2, Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    loadBtn.DoClick = function()
        if selectedConstruction then
            EPDup.loadConstruction(selectedConstruction)
            frame:Close()
        else
            surface.PlaySound("buttons/button10.wav")
            notification.AddLegacy("Sélectionnez une construction!", NOTIFY_ERROR, 3)
        end
    end
    
    local cancelBtn = vgui.Create("DButton", frame)
    cancelBtn:SetPos(ss(20) + (btnW + spacing) * 2, btnY)
    cancelBtn:SetSize(btnW, ss(50))
    cancelBtn:SetText("")
    cancelBtn.Paint = function(self, w, h)
        local col = self:IsHovered() and Color(70, 70, 75) or Color(60, 60, 65)
        draw.RoundedBox(6, 0, 0, w, h, col)
        draw.SimpleText("Fermer", EPLIB.Fonts.Get(8,"Gotham Bold", true), w / 2, h / 2, Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    cancelBtn.DoClick = function() frame:Close() end
end
