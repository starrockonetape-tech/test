--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_shop/lua/lyg_shop/client/ui/pages/cl_whitelist.lua
	trace: addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:7: in function 'ClientFile'
	addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:57: in main chunk
]]

LYGShop.Wl = LYGShop.Wl or {}

function LYGShop.Wl:OpenMenu()
    if IsValid(LYGShop.Wl.Frame) then
        LYGShop.Wl.Frame:Remove()
    end
    
    LYGShop.Wl.Frame = LYGLIB.OpenTemplateFrame("Choisis tes whitelists V.I.P")
    LYGShop.Wl.Frame:SetFrameSize(800, 500)
    
    self.selectedWls = {}
    self.maxSelections = self:GetMaxSelectionsForPlayer()
    
    local infoPanel = vgui.Create("DPanel", LYGShop.Wl.Frame)
    infoPanel:SetPos(ss(20), ss(70))
    infoPanel:SetSize(ss(760), ss(40))
    infoPanel.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, Color(255, 166, 0, 150))
        draw.RoundedBox(6, ss(2), ss(2), w-ss(4), h-ss(4), Color(20, 20, 20, 200))
        
        draw.SimpleText("Sélectionne tes whitelists (" .. LYGShop.Wl.maxSelections .. ")", EPLIB.Fonts.Get(5,"Gotham Bold", true), w/2, h/2, Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    
    local grid = vgui.Create("DGrid", LYGShop.Wl.Frame)
    grid:SetPos(ss(20), ss(120))
    grid:SetSize(ss(760), ss(450))
    grid:SetCols(3)
    grid:SetColWide(ss(255))
    grid:SetRowHeight(ss(100))
    
    local whitelists = LYGShop.config and LYGShop.config.Wl or {}
    
    if not LYGShop.config then
        print("[LYGShop] Erreur: LYGShop.config n'existe pas")
        return
    end
    
    if not LYGShop.config.Wl then
        print("[LYGShop] Erreur: LYGShop.config.Wl n'existe pas")
        return
    end
    
    if table.Count(whitelists) == 0 then
        print("[LYGShop] Aucune whitelist trouvée dans la config")
        
        local errorPanel = vgui.Create("DPanel", LYGShop.Wl.Frame)
        errorPanel:SetPos(ss(20), ss(120))
        errorPanel:SetSize(ss(760), ss(30))
        errorPanel.Paint = function(self, w, h)
            draw.SimpleText("Aucune whitelist disponible", EPLIB.Fonts.Get(5,"Gotham Bold", true), w/2, h/2, Color(255, 100, 100), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
        return
    end
    
    for wlName, wlData in pairs(whitelists) do
        local panel = vgui.Create("DPanel")
        panel:SetSize(ss(250), ss(90))
        panel.wlName = wlName
        panel.wlData = wlData
        panel.selected = false
        
        panel.Paint = function(self, w, h)
            local color = self.selected and Color(255, 165, 0, 100) or Color(128, 128, 128, 100)
            draw.RoundedBox(6, 0, 0, w, h, color)
            draw.RoundedBox(6, ss(2), ss(2), w-ss(4), h-ss(4), Color(30, 30, 30, 200))
            
            draw.SimpleText(self.wlName, EPLIB.Fonts.Get(6,"Gotham Bold", true), ss(80), ss(15), Color(255, 255, 255), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
            
            local desc = self.wlData.desc or ""
            local maxWidth = w - ss(90)
            local font = EPLIB.Fonts.Get(5,"Gotham Bold", true)
            
            surface.SetFont(font)
            local words = string.Split(desc, " ")
            local lines = {}
            local currentLine = ""
            
            for i, word in ipairs(words) do
            local testLine = currentLine == "" and word or currentLine .. " " .. word
            local textWidth = surface.GetTextSize(testLine)
            
            if textWidth > maxWidth and currentLine ~= "" then
                table.insert(lines, currentLine)
                currentLine = word
            else
                currentLine = testLine
            end
            end
            
            if currentLine ~= "" then
            table.insert(lines, currentLine)
            end
            
            for i, line in ipairs(lines) do
            if i > 2 then break end 
            draw.SimpleText(line, font, ss(80), ss(35) + (i-1) * ss(12), Color(200, 200, 200), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
            end
            
            LYGLIB.DrawMaterial(wlData.image, ss(10), ss(10), ss(60), ss(65))
        
        end
        
        
        local clickButton = vgui.Create("DButton", panel)
        clickButton:Dock(FILL)
        clickButton:SetText("")
        clickButton.Paint = function() end 
        clickButton.DoClick = function()
            LYGShop.Wl:ToggleSelection(panel)
        end
        
        grid:AddItem(panel)
    end
    
    local selectButton = vgui.Create("DButton", LYGShop.Wl.Frame)
    selectButton:SetPos(ss(250), ss(440))
    selectButton:SetSize(ss(300), ss(40))
    selectButton:SetText("")
    selectButton.holdTime = 0
    selectButton.isHolding = false
    selectButton.maxHoldTime = 3
    selectButton.Paint = function(self, w, h)
        local bgColor = self:IsHovered() and EPLIB.Colors.Get("orange") or Color(EPLIB.Colors.Get("orange").r, EPLIB.Colors.Get("orange").g, EPLIB.Colors.Get("orange").b, 200)
        
        draw.RoundedBox(6, ss(2), ss(2), w, h, Color(0, 0, 0, 100))
        draw.RoundedBox(6, 0, 0, w, h, bgColor)
        
        if self.isHolding then
            local progress = math.Clamp(self.holdTime / self.maxHoldTime, 0, 1)
            draw.RoundedBox(6, ss(2), h - ss(6), (w - ss(4)) * progress, ss(4), Color(110, 63, 0, 200))
        end
        
        local text = self.isHolding and "MAINTENIR... (DÉFINITIF)" or "VALIDER (DÉFINITIF)"
        draw.SimpleText(text, EPLIB.Fonts.Get(5,"Gotham Bold", true), w/2, h/2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    selectButton.OnCursorEntered = function(self)
        self.isHolding = true
        self.holdTime = 0
    end
    selectButton.OnCursorExited = function(self)
        self.isHolding = false
        self.holdTime = 0
    end
    selectButton.Think = function(self)
        if self.isHolding and input.IsMouseDown(MOUSE_LEFT) then
            self.holdTime = self.holdTime + FrameTime()
            if self.holdTime >= self.maxHoldTime then
                self.isHolding = false
                LYGShop.Wl:ValidateSelection()
            end
        else
            if not input.IsMouseDown(MOUSE_LEFT) then
                self.holdTime = 0
            end
        end
    end
end

function LYGShop.Wl:GetMaxSelectionsForPlayer()
    local playerVIP = ply:GetNWInt("VIPRank", 0)

    return LYGShop.config.VIPWl[playerVIP] or 0
end

function LYGShop.Wl:ToggleSelection(panel)
    if panel.selected then
        panel.selected = false
        self.selectedWls[panel.wlName] = nil
    else
        if table.Count(self.selectedWls) >= self.maxSelections then
            return
        end
        panel.selected = true
        self.selectedWls[panel.wlName] = panel.wlData
    end
end

function LYGShop.Wl:ValidateSelection()
    net.Start("LYGShop:ValidateWlSelection")
    net.WriteTable(self.selectedWls)
    net.SendToServer()
    
    LYGShop.Wl.Frame:Remove()
end

-- LYGShop.Wl:OpenMenu()