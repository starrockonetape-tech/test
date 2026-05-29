--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_hudv2/lua/ep_hud/menu/cl_custom.lua
	trace: addons/lyg_hudv2/lua/autorun/loader_ep_hud.lua:8: in function 'ClientFile'
	addons/lyg_hudv2/lua/autorun/loader_ep_hud.lua:29: in main chunk
]]

local frame
local lastToggleTime = 0
local toggleCooldown = 0.2
local BG_COLOR = Color(13, 13, 13, 157)
local HEADER_COLOR = Color(13, 13, 13, 157)
local SECTION_BG = Color(30, 30, 30, 200)
local SECTION_INNER = Color(50, 50, 50, 200)
local TEXT_HINT = Color(214, 214, 214, 159)
local ORANGE = Color(255, 153, 0)


function EP.HudMenu.OpenCustomMenu()
    if IsValid(frame) then
        frame:Remove()
    end

    frame = vgui.Create("LYG:Panel")
    frame:SetHeader("Customisation")
    frame:SetFrameSize(960, 560)

    frame.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, BG_COLOR)
        draw.RoundedBoxEx(6, 0, 0, w, ss(40), HEADER_COLOR, true, true, false, false)
        draw.SimpleText(self.headerText or "Template Title", EPLIB and EPLIB.Fonts.Get and EPLIB.Fonts.Get(8, "Gotham Bold", true) or "DermaDefault", w / 2, ss(20), color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        draw.SimpleText("Ici, personnalisez votre expérience de jeu.", EPLIB.Fonts.Get(6, "Gotham Bold", true), ss(480), ss(50), TEXT_HINT, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
        
        draw.SimpleText("ScrollBar", EPLIB.Fonts.Get(10, "Gotham Bold", true), ss(20), ss(80), color_white)
        draw.SimpleText("Changer la couleur des items dans votre bar d'items", EPLIB.Fonts.Get(5, "Gotham Bold", true), ss(20), ss(110), TEXT_HINT)
        
        draw.RoundedBox(6, ss(10), ss(130), ss(335), ss(310), SECTION_BG)
        draw.RoundedBox(6, ss(18), ss(145), ss(318), ss(230), SECTION_INNER)
        draw.RoundedBox(6, ss(18), ss(380), ss(318), ss(45), SECTION_INNER)

        draw.SimpleText("Hud", EPLIB.Fonts.Get(10, "Gotham Bold", true), ss(20), ss(450), color_white)
        draw.SimpleText("Changer la disposition et le type du hud", EPLIB.Fonts.Get(5, "Gotham Bold", true), ss(20), ss(480), TEXT_HINT)

        draw.SimpleText("Options", EPLIB.Fonts.Get(10, "Gotham Bold", true), ss(370), ss(80), color_white)
        draw.SimpleText("Changement et configuration diverses", EPLIB.Fonts.Get(5, "Gotham Bold", true), ss(370), ss(110), TEXT_HINT)
        
        draw.RoundedBox(6, ss(360), ss(130), ss(335), ss(310), SECTION_BG)
        

        draw.SimpleText("Crosshair", EPLIB.Fonts.Get(10, "Gotham Bold", true), ss(725), ss(80), color_white)
        draw.SimpleText("Modification du Crosshair", EPLIB.Fonts.Get(5, "Gotham Bold", true), ss(725), ss(110), TEXT_HINT)
        draw.SimpleText("Taille", EPLIB.Fonts.Get(4.5, "Gotham Bold", true), ss(890), ss(143), TEXT_HINT)
        draw.SimpleText("Style", EPLIB.Fonts.Get(4.5, "Gotham Bold", true), ss(893), ss(188), TEXT_HINT)

        local boxX, boxY = ss(725), ss(140)
        local boxW, boxH = ss(120), ss(120)
        draw.RoundedBox(6, boxX, boxY, boxW, boxH, SECTION_BG)
        draw.RoundedBox(6, ss(715), ss(130), ss(225), ss(140), SECTION_BG)
        
        local crosshairSize = EP.configCrossHair["size"] or 30
        local centerX = boxX + boxW / 2
        local centerY = boxY + boxH / 2
        local texW, texH = crosshairSize, crosshairSize
        local imageX = centerX - texW / 2
        local imageY = centerY - texH / 2

        if not EP.configCrossHair["choice"] then
            EP.configCrossHair["choice"] = "crosshair1"
        end

        surface.SetDrawColor(EP.configCrossHair["color"] or color_white)
        surface.SetMaterial(EPLIB.Materials.Get(EP.configCrossHair["choice"]))
        surface.DrawTexturedRect(imageX, imageY, texW, texH)
    end

    local crosshairStyles = { "crosshair1", "crosshair2", "crosshair3" }
    if not EP.configCrossHair["choice"] then
        EP.configCrossHair["choice"] = crosshairStyles[1]
    end

    local prevStyleBtn = vgui.Create("DButton", frame)
    prevStyleBtn:SetSize(ss(20), ss(20))
    prevStyleBtn:SetPos(ss(882), ss(205))
    prevStyleBtn:SetText("<")
    prevStyleBtn:SetFont(EPLIB.Fonts.Get(7, "Gotham Bold", true))
    prevStyleBtn:SetColor(color_white)
    prevStyleBtn.Paint = function(self, w, h)
        local bg = self:IsHovered() and Color(70, 70, 70, 200) or Color(50, 50, 50, 200)
        draw.RoundedBox(6, 0, 0, w, h, bg)
    end

    prevStyleBtn.DoClick = function()
        local currentIndex = nil
        for i, style in ipairs(crosshairStyles) do
            if style == EP.configCrossHair["choice"] then
                currentIndex = i
                break
            end
        end
        currentIndex = currentIndex or 1
        local newIndex = currentIndex - 1
        if newIndex < 1 then newIndex = #crosshairStyles end
        EP.configCrossHair["choice"] = crosshairStyles[newIndex]
        EPLIB.Datas.Set("LYG", "ConfigCustom_Crosshair", EP.configCrossHair)
    end

    local nextStyleBtn = vgui.Create("DButton", frame)
    nextStyleBtn:SetSize(ss(20), ss(20))
    nextStyleBtn:SetPos(ss(908), ss(205)) 
    nextStyleBtn:SetText(">")
    nextStyleBtn:SetFont(EPLIB.Fonts.Get(7, "Gotham Bold", true))
    nextStyleBtn:SetColor(color_white)
    nextStyleBtn.Paint = function(self, w, h)
        local bg = self:IsHovered() and Color(70, 70, 70, 200) or Color(50, 50, 50, 200)
        draw.RoundedBox(6, 0, 0, w, h, bg)
    end
    nextStyleBtn.DoClick = function()
        local currentIndex = nil
        for i, style in ipairs(crosshairStyles) do
            if style == EP.configCrossHair["choice"] then
                currentIndex = i
                break
            end
        end
        currentIndex = currentIndex or 1
        local newIndex = currentIndex + 1
        if newIndex > #crosshairStyles then newIndex = 1 end
        EP.configCrossHair["choice"] = crosshairStyles[newIndex]
        EPLIB.Datas.Set("LYG", "ConfigCustom_Crosshair", EP.configCrossHair)
    end

    local scrollPanel = vgui.Create("DScrollPanel", frame)
    scrollPanel:SetSize(ss(300), ss(200))
    scrollPanel:SetPos(ss(30), ss(160))
    
    local sbar = scrollPanel:GetVBar()
    sbar:SetHideButtons(true)
    sbar:SetWide(ss(8))
    sbar.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, Color(13, 13, 13, 157))
    end
    sbar.btnGrip.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, ORANGE)
    end

    local itemList = vgui.Create("DIconLayout", scrollPanel)
    itemList:SetSize(ss(300), ss(250))
    itemList:SetPos(0, 0)
    itemList:SetSpaceY(ss(5)) 
    
    local playerItems = {}
    for _, weapon in ipairs(LocalPlayer():GetWeapons()) do
        table.insert(playerItems, weapon:GetPrintName())
    end
    
    local selectedItem = nil
    local itemColors = EPLIB.Datas.Get("LYG", "Wepselector") or {}
    for _, item in ipairs(playerItems) do
        if not itemColors[item] then
            itemColors[item] = Color(255, 140, 0, 255)
        end
    end
    
    for _, item in ipairs(playerItems) do
        local itemPanel = itemList:Add("DButton")
        itemPanel:SetSize(ss(300), ss(40))
        itemPanel:SetText("")
        itemPanel:SetCursor("hand")
        
        itemPanel.Paint = function(self, w, h)
            local bgColor = Color(50, 50, 50, 100)
            if selectedItem == item then
                bgColor = ORANGE
            elseif self:IsHovered() then
                bgColor = Color(70, 70, 70, 200)
            end
            draw.RoundedBox(6, 0, 0, w - ss(22), h, bgColor)
            draw.RoundedBox(6, ss(241), h/2 - ss(14.5), ss(29), ss(29), itemColors[item])
            draw.RoundedBox(6, ss(242), h/2 - ss(13.5), ss(27), ss(27), Color(30, 30, 30, 200))
            draw.RoundedBox(10, ss(250), h/2 - ss(5), ss(11), ss(11), itemColors[item])
            
            local textColor = color_white
            if selectedItem == item then
                textColor = Color(0, 0, 0, 255)
            end
    
            draw.SimpleText(item, EPLIB.Fonts.Get(7, "Gotham Bold", true), ss(10), h / 2, textColor, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        end
    
        itemPanel.DoClick = function()
            selectedItem = item 
        end
    end
    
    local colorButtonsPanel = vgui.Create("DPanel", frame)
    colorButtonsPanel:SetSize(ss(292), ss(35))
    colorButtonsPanel:SetPos(ss(30), ss(385))
    colorButtonsPanel.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, SECTION_INNER)
    end
    
    local colors = {
        Color(255, 140, 0, 255),
        Color(0, 140, 255, 255),
        Color(140, 255, 0, 255),
        Color(255, 0, 140, 255),
        Color(255, 255, 0, 255),
        Color(0, 255, 140, 255),
        Color(255, 0, 0, 255),
        Color(0, 255, 255, 255),
        Color(128, 0, 128, 255)
    }
    
    for i, color in ipairs(colors) do
        local colorButton = vgui.Create("DButton", colorButtonsPanel)
        colorButton:SetSize(ss(25), ss(25))
        colorButton:SetPos((i - 1) * ss(32) + ss(5), ss(5))
        colorButton:SetText("")
    
        colorButton.Paint = function(self, w, h)
            draw.RoundedBox(6, 0, 0, w, h, color)
            draw.RoundedBox(6, 1, 1, w - 2, h - 2, Color(30, 30, 30, 150))
            draw.RoundedBox(10, ss(7), ss(7), ss(11), ss(11), color)
            if self:IsHovered() then
                draw.RoundedBox(6, 0, 0, w, h, Color(255, 255, 255, 30))
            end
        end
    
        colorButton.DoClick = function()
            if selectedItem then
                itemColors[selectedItem] = color
                EPLIB.Datas.Set("LYG", "Wepselector", itemColors)
                EP.HudMenu.itemColors = itemColors
            end
        end
    end

    -------------------- HUD --------------------
    local hudButton = vgui.Create("DButton", frame)
    hudButton:SetSize(ss(200), ss(40))
    hudButton:SetPos(ss(28), ss(500))
    hudButton:SetText("Mode édition")
    hudButton:SetFont(EPLIB.Fonts.Get(7, "Gotham Bold", true))
    hudButton:SetColor(color_white)
    hudButton.Paint = function(self, w, h)
        local bg = self:IsHovered() and Color(70, 70, 70, 200) or Color(50, 50, 50, 200)
        draw.RoundedBox(6, 0, 0, w, h, bg)
    end
    hudButton.DoClick = function()
        frame:Remove()
        RunConsoleCommand("lyg_hud")
    end

    -------------- Options ScrollPanel --------------
    local scrollPanelOpts = vgui.Create("DScrollPanel", frame)
    scrollPanelOpts:SetPos(ss(370), ss(145))
    scrollPanelOpts:SetSize(ss(315), ss(280))

    local sbarOpts = scrollPanelOpts:GetVBar()
    sbarOpts:SetHideButtons(true)
    sbarOpts:SetWide(ss(8))
    sbarOpts.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, Color(13, 13, 13, 157))
    end
    sbarOpts.btnGrip.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, ORANGE)
    end

    local elements = {
        {
            id ="cartoon",
            text = "Mode Cartoon",
            type = "checkbox",
            checked = EP.config["cartoon"] or false,
            onCheck = function()
                EP.config["cartoon"] = true
                EPLIB.Datas.Set("LYG", "ConfigCustom", EP.config)
            end,
            onUncheck = function() 
                EP.config["cartoon"] = false
                EPLIB.Datas.Set("LYG", "ConfigCustom", EP.config)
            end
        },
        {
            id ="crosshair",
            text = "Crosshair custom",
            type = "checkbox",
            checked = EP.config["crosshair"] or false,
            onCheck = function()
                EP.config["crosshair"] = true
                EPLIB.Datas.Set("LYG", "ConfigCustom", EP.config)
            end,
            onUncheck = function() 
                EP.config["crosshair"] = false
                EPLIB.Datas.Set("LYG", "ConfigCustom", EP.config)
            end
        },
        {
            id ="handup",
            text = "Lever les mains",
            type = "keybind",
            key = EP.config["handup"] or "ø",
            onKeyBind = function(key)
                EP.config["handup"] = key
                EPLIB.Datas.Set("LYG", "ConfigCustom", EP.config)
            end
        },
        {
            id ="fingerpoint",
            text = "Pointer du doigt",
            type = "keybind",
            key = EP.config["fingerpoint"] or "ø",
            onKeyBind = function(key)
                EP.config["fingerpoint"] = key
                EPLIB.Datas.Set("LYG", "ConfigCustom", EP.config)
            end
        },
        {
            id ="handback",
            text = "Bras dans le dos",
            type = "keybind",
            key = EP.config["handback"] or "ø",
            onKeyBind = function(key)
                EP.config["handback"] = key
                EPLIB.Datas.Set("LYG", "ConfigCustom", EP.config)
            end
        },
        {
            id ="salut",
            text = "Garde a vous",
            type = "keybind",
            key = EP.config["salut"] or "ø",
            onKeyBind = function(key)
                EP.config["salut"] = key
                EPLIB.Datas.Set("LYG", "ConfigCustom", EP.config)
            end
        },
        {
            id ="dances",
            text = "Roue des dances",
            type = "keybind",
            key = EP.config["dance"] or "ø",
            onKeyBind = function(key)
                EP.config["dance"] = key
                EPLIB.Datas.Set("LYG", "ConfigCustom", EP.config)
            end
        },
        {
            id ="swithgmhud",
            text = "ON/OFF Hud GM",
            type = "keybind",
            key = EP.config["GMHUD"] or "ø",
            onKeyBind = function(key)
                EP.config["GMHUD"] = key
                EPLIB.Datas.Set("LYG", "ConfigCustom", EP.config)
            end
        },
        {
            id = "performance3D2D",
            text = "Dist. de rendu 3D2D",
            type = "dropdown",
            default = (function()
            local dist = EP.config["performance3D2D"] or 4000
            if dist <= 1000 then
                return "Basse"
            elseif dist <= 4000 then
                return "Moyenne"
            else
                return "Élevée"
            end
            end)(),
            options = {"Basse", "Moyenne", "Élevée"},
            onSelect = function(value)
            if value == "Basse" then
                EP.config["performance3D2D"] = 1000
            elseif value == "Moyenne" then
                EP.config["performance3D2D"] = 4000
            elseif value == "Élevée" then
                EP.config["performance3D2D"] = 10000
            end
            EPLIB.Datas.Set("LYG", "ConfigCustom", EP.config)
            end
        }
    }

    for _, element in ipairs(elements) do
        local container = vgui.Create("DPanel", scrollPanelOpts)
        container:SetTall(ss(40))
        container:Dock(TOP) 
        container:DockPadding(ss(5), ss(5), ss(5), ss(5)) 
        container:DockMargin(0, ss(5), 0, 0)
        container:SetBackgroundColor(Color(200, 200, 200, 255))
        container.Paint = function(self, w, h)
            draw.RoundedBox(6, 0, 0, w, h, Color(50, 50, 50, 100))
        end
        
        local label = vgui.Create("DLabel", container)
        label:SetText(element.text)
        label:Dock(LEFT)
        label:SetWide(ss(150))
        label:DockMargin(ss(5), 0, 0, 0)
        label:SetTextColor(Color(0, 0, 0))
        label:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true))
        label:SetColor(color_white)

        if element.type == "checkbox" then
            local checkbox = vgui.Create("DCheckBox", container)
            checkbox:SetSize(ss(30), ss(30))
            checkbox:Dock(RIGHT)
            checkbox:SetChecked(element.checked)

            checkbox.Paint = function(self, w, h)
                draw.RoundedBox(6, 0, 0, w, h, Color(40, 40, 40, 200))
                if self:GetChecked() then
                    draw.RoundedBox(6, 2, 2, w - 4, h - 4, Color(0, 200, 100))
                else
                    draw.RoundedBox(6, 2, 2, w - 4, h - 4, Color(200, 50, 50))
                end
                if self:GetChecked() then
                    surface.SetFont(EPLIB.Fonts.Get(10, "Gotham Bold", true))
                    surface.SetTextColor(255, 255, 255, 255)
                    surface.SetTextPos(w / 2 - ss(10), h / 2 - ss(15))
                    surface.DrawText("✓")
                else
                    surface.SetFont(EPLIB.Fonts.Get(10, "Gotham Bold", true))
                    surface.SetTextColor(255, 255, 255, 255)
                    surface.SetTextPos(w / 2 - ss(11), h / 2 - ss(14))
                    surface.DrawText("✕")
                end
            end

            checkbox.OnChange = function(self)
                if self:GetChecked() then
                    element.onCheck()
                else
                    element.onUncheck()
                end
            end

            if checkbox:GetChecked() then
                element.onCheck()
            else
                element.onUncheck()
            end
        elseif element.type == "keybind" then
            local button = vgui.Create("DButton", container)
            button:SetText(string.upper(element.key))
            button:Dock(RIGHT)
            button:SetSize(ss(60), ss(30))
            button:SetFont(EPLIB.Fonts.Get(9, "Gotham Bold", true))
            button:SetColor(color_white)

            button.DoClick = function()
                button:SetText("Appuyez sur une touche")
                button:SetFont(EPLIB.Fonts.Get(4, "Gotham Bold", true))
                button:RequestFocus()
                button.OnKeyCodePressed = function(_, key)
                    local keyName = input.GetKeyName(key)
                    button:SetText(string.upper(keyName))
                    element.onKeyBind(keyName)
                    button:SetFont(EPLIB.Fonts.Get(9, "Gotham Bold", true))
                    button.OnKeyCodePressed = nil
                    button:KillFocus()
                end
            end
            
            button.Paint = function(self, w, h)
                draw.RoundedBox(6, 0, 0, w, h, Color(40, 40, 40, 200))
                draw.RoundedBox(6, 2, 2, w - 4, h - 4, ORANGE)
            end
        elseif element.type == "dropdown" then
            local dropdown = vgui.Create("DComboBox", container)
            dropdown:SetSize(ss(100), ss(30))
            dropdown:Dock(RIGHT)
            dropdown:SetFont(EPLIB.Fonts.Get(5, "Gotham Bold", true))
            dropdown:SetValue(element.default or "Choisir")
            dropdown:SetColor(color_white)
        
            for _, option in ipairs(element.options) do
                dropdown:AddChoice(option)
            end
        
            dropdown.Paint = function(self, w, h)
                draw.RoundedBox(6, 0, 0, w, h, Color(40, 40, 40, 200))
                draw.RoundedBox(6, 2, 2, w - 4, h - 4, ORANGE)
            end
        
            dropdown.OnSelect = function(_, index, value)
                element.onSelect(value)
            end
        end
        
    end

    -------------- Crosshair Color Picker et Taille --------------
    local color_picker = vgui.Create("DPanel", frame)
    color_picker:SetPos(ss(855), ss(145))
    color_picker:SetSize(ss(20), ss(110))

    local picker_colors = {
        Color(255, 0, 0), Color(255, 165, 0), Color(255, 255, 0),
        Color(0, 255, 0), Color(0, 0, 255), Color(75, 0, 130),
        Color(238, 130, 238), Color(255, 255, 255), Color(255, 255, 255)
    }

    color_picker.Paint = function(self, w, h)
        local segmentHeight = h / (#picker_colors - 1)
        for i = 1, #picker_colors - 1 do
            local color1 = picker_colors[i]
            local color2 = picker_colors[i + 1]
            for j = 0, segmentHeight do
                local t = j / segmentHeight
                local r = Lerp(t, color1.r, color2.r)
                local g = Lerp(t, color1.g, color2.g)
                local b = Lerp(t, color1.b, color2.b)
                surface.SetDrawColor(r, g, b, 255)
                surface.DrawRect(ss(5), (i - 1) * segmentHeight + j, w - ss(10), 1)
            end
        end
    end

    color_picker.OnMousePressed = function(self, mouseCode)
        local x, y = self:CursorPos()
        local segmentHeight = self:GetTall() / (#picker_colors - 1)
        local segmentIndex = math.floor(y / segmentHeight) + 1
        local t = (y % segmentHeight) / segmentHeight

        if segmentIndex < #picker_colors then
            local r = Lerp(t, picker_colors[segmentIndex].r, picker_colors[segmentIndex + 1].r)
            local g = Lerp(t, picker_colors[segmentIndex].g, picker_colors[segmentIndex + 1].g)
            local b = Lerp(t, picker_colors[segmentIndex].b, picker_colors[segmentIndex + 1].b)
            local selected_color = Color(r, g, b)
            EP.configCrossHair["color"] = selected_color
            EPLIB.Datas.Set("LYG", "ConfigCustom_Crosshair", EP.configCrossHair)
        end
    end

    if not EP.configCrossHair["size"] then
        EP.configCrossHair["size"] = 30 
    end

    local addsize = vgui.Create("DButton", frame)
    addsize:SetSize(ss(20), ss(20))
    addsize:SetPos(ss(882), ss(160))
    addsize:SetText("-")
    addsize:SetFont(EPLIB.Fonts.Get(7, "Gotham Bold", true))
    addsize:SetColor(color_white)
    addsize.Paint = function(self, w, h)
        local bg = self:IsHovered() and Color(70, 70, 70, 200) or Color(50, 50, 50, 200)
        draw.RoundedBox(6, 0, 0, w, h, bg)
    end
    addsize.DoClick = function()
        EP.configCrossHair["size"] = math.max(EP.configCrossHair["size"] - 1, 1)
        EPLIB.Datas.Set("LYG", "ConfigCustom_Crosshair", EP.configCrossHair)
    end

    local removesize = vgui.Create("DButton", frame)
    removesize:SetSize(ss(20), ss(20))
    removesize:SetPos(ss(908), ss(160))
    removesize:SetText("+")
    removesize:SetFont(EPLIB.Fonts.Get(7, "Gotham Bold", true))
    removesize:SetColor(color_white)
    removesize.Paint = function(self, w, h)
        local bg = self:IsHovered() and Color(70, 70, 70, 200) or Color(50, 50, 50, 200)
        draw.RoundedBox(6, 0, 0, w, h, bg)
    end
    removesize.DoClick = function()
        EP.configCrossHair["size"] = math.min(EP.configCrossHair["size"] + 1, 100)
        EPLIB.Datas.Set("LYG", "ConfigCustom_Crosshair", EP.configCrossHair)
    end
end
