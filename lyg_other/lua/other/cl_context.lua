--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_other/lua/other/cl_context.lua
	trace: addons/lyg_other/lua/autorun/lyg_other.lua:23: in function 'recursiveLoad'
	addons/lyg_other/lua/autorun/lyg_other.lua:34: in main chunk
]]


local context, alt
local isMenuOpen = false
local lastToggleTime = 0
local toggleCooldown = 0.2

local CONFIG = {
	sizeWindow = 0.23,
	logoPos = 0.022,
	optionsPos = 0.032,
	backgroundColor = Color(13, 13, 13, 157),
	buttonColor = Color(50, 50, 50, 200),
	buttonHoverColor = Color(70, 70, 70, 200),
	accentColor = Color(255, 153, 0),
	margins = ss(30.5),
	buttonHeight = ss(40),
	buttonSpacing = ss(5),
	text_hint = Color(214, 214, 214, 159),
	red = Color(200, 50, 50),
	green = Color(0, 200, 100),
}

local rankStaff = LYGInfra.staffGroups

hook.Add("ContextMenuOpen", "DisableContextMenu", function()
	if rankStaff[LocalPlayer():GetUserGroup()] then 
		return true 
	else
		return false
	end
end)

local function CreateButton(parent, text, accentColor, onClick)
    local button = vgui.Create("DButton", parent)
    button:SetText("")
    button:SetCursor("hand")
    
    button.Paint = function(self, w, h)
        local bgColor = self:IsHovered() and CONFIG.buttonHoverColor or CONFIG.buttonColor
        draw.RoundedBox(6, 0, 0, w, h, bgColor)
        if accentColor then
            draw.RoundedBox(6, 0, h - ss(3), w, ss(3), accentColor)
        end
        local fontsize = EPLIB.Fonts.Get(6, "Gotham Bold", true)
        draw.SimpleText(text, fontsize, w / 2, h / 2 - 1, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    
    if onClick then
        button.DoClick = onClick
    end
    
    return button
end

local function createFrame(title)
    local frame = vgui.Create("DFrame")
    frame:SetSize(ScrW() * CONFIG.sizeWindow, ScrH())
    frame:SetPos(ScrW() - ScrW() * CONFIG.sizeWindow, 0)
    frame:SetTitle("")
    frame:SetDraggable(false)
    frame:ShowCloseButton(false)
    frame:MakePopup()
    
    frame.m_fCreateTime = SysTime()
    frame.Paint = function(self, w, h)
    --     Derma_DrawBackgroundBlur(self, self.m_fCreateTime)
        draw.RoundedBox(0, 0, 0, w, h, CONFIG.backgroundColor)
    end
    
    local mainPanel = vgui.Create("DPanel", frame)
    mainPanel:Dock(FILL)
    mainPanel.Paint = function() end
    
    local logoPanel = vgui.Create("DPanel", mainPanel)
    logoPanel:Dock(TOP)
    logoPanel:SetTall(ss(140))
    logoPanel:DockMargin(0, ScrH() * CONFIG.logoPos, 0, 0)
    logoPanel.Paint = function(self, w, h)
        surface.SetDrawColor(255, 255, 255)
        surface.SetMaterial(Material("icons/lygico.png", "smooth"))
        local logoSize = ss(200)
        surface.DrawTexturedRect((w - logoSize) / 2, (h - logoSize / 1.6) / 2, logoSize, logoSize / 1.6)
    end
    
    local titlePanel = vgui.Create("DPanel", mainPanel)
    titlePanel:Dock(TOP)
    titlePanel:SetTall(ss(20))
    titlePanel:DockMargin(CONFIG.margins, ScrH() * CONFIG.optionsPos, 0, 0)
    titlePanel.Paint = function(self, w, h)
        draw.SimpleText(title, EPLIB.Fonts.Get(10, "Gotham Bold", true), 0, h / 2, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end
    
    local descriptionPanel = vgui.Create("DPanel", mainPanel)
    descriptionPanel:Dock(TOP)
    descriptionPanel:SetTall(ss(20))
    descriptionPanel:DockMargin(CONFIG.margins, 0, 0, 0)
    descriptionPanel.Paint = function(self, w, h)
        draw.SimpleText("Menu des commandes utiles", EPLIB.Fonts.Get(6.5, "Gotham Bold", true), 0, h / 2, CONFIG.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end
    
    return frame, mainPanel
end

local function createInputDialog(title, command, args)
    if IsValid(alt) then alt:Remove() end
    
    local inputFrame = vgui.Create("DFrame")
    inputFrame:SetSize(ss(350), ss(180))
    inputFrame:Center()
    inputFrame:SetTitle("")
    inputFrame:ShowCloseButton(false)
    inputFrame:SetDraggable(false)
    inputFrame:MakePopup()
    
    inputFrame.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, CONFIG.backgroundColor)
        draw.RoundedBox(6, 0, 0, w, ss(40), Color(30, 30, 30, 200))
        -- draw.RoundedBox(6, 0, ss(37), w, ss(3), CONFIG.accentColor)
        draw.SimpleText(title, EPLIB.Fonts.Get(7, "Gotham Bold", true), w / 2, ss(20), color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    
    local entry = vgui.Create("DTextEntry", inputFrame)
    entry:SetSize(ss(300), ss(35))
    entry:SetPos(ss(25), ss(60))
    entry:SetText("")
    entry:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true))
    entry:SetTextColor(color_white)
    entry.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, Color(30, 30, 30, 200))
        draw.RoundedBox(4, ss(2), ss(2), w - ss(4), h - ss(4), Color(50, 50, 50, 200))
        self:DrawTextEntryText(color_white, self:GetHighlightColor(), self:GetCursorColor())
    end
    
    local buttonRow = vgui.Create("DPanel", inputFrame)
    buttonRow:SetSize(ss(300), ss(40))
    buttonRow:SetPos(ss(25), ss(110))
    buttonRow.Paint = function() end
    
    local validateBtn = CreateButton(buttonRow, "Valider", CONFIG.green, function()
        RunConsoleCommand(command, args, entry:GetValue())
        inputFrame:Remove()
    end)
    validateBtn:SetSize(ss(140), ss(35))
    validateBtn:SetPos(0, 0)
    
    local cancelBtn = CreateButton(buttonRow, "Annuler", CONFIG.red, function()
        inputFrame:Remove()
    end)
    cancelBtn:SetSize(ss(140), ss(35))
    cancelBtn:SetPos(ss(160), 0)
    
    alt = inputFrame
    entry:RequestFocus()
end

local COMMANDS = {
    ["Général"] = {
        {
            name = "Stopsound",
            color = CONFIG.accentColor,
            action = function() RunConsoleCommand("stopsound") end
        },
        {
            name = "Lâcher son arme",
            color = CONFIG.accentColor,
            action = function() RunConsoleCommand("darkrp", "drop") end
        },
        {
            name = "Troisième personne",
            color = CONFIG.accentColor,
            action = function() RunConsoleCommand("simple_thirdperson_enable_toggle") end
        }
    },
    ["Argent & Items"] = {
        {
            name = "Déposer de l'argent",
            color = CONFIG.accentColor,
            action = function() createInputDialog("Déposer de l'argent", "darkrp", "dropmoney") end
        }
    },
    ["Support & info"] = {
        {
            name = "Faire un ticket",
            color = CONFIG.accentColor,
            action = function() createInputDialog("Créer un ticket", "say", "///") end
        },
        {
            name = "Warns",
            color = CONFIG.accentColor,
            action = function() RunConsoleCommand("say", "!warn") end
        },
        {
            name = "Buddies",
            color = Color(0, 183, 255),
            action = function() RunConsoleCommand("buddies") end
        }
    },
    ["Interface & Menus"] = {
        {
            name = "Modification d'HUD",
            color = CONFIG.accentColor,
            action = function() RunConsoleCommand("lyg_hud") end
        },
        {
            name = "Classement Familles",
            color = CONFIG.accentColor,
            action = function() RunConsoleCommand("lyg_family_ranking") end
        }
    },
}

local function closePanel()
    if IsValid(context) then 
        context:Remove() 
        isMenuOpen = false
    end
end
hook.Add("OnContextMenuClose", "LYGContextMenu", closePanel)

local function run()
    if not GAMEMODE then
        timer.Simple(1, run)
        return
    end

    local function openPanel()
        if (CurTime() - lastToggleTime) < toggleCooldown then
            return
        end
        
        lastToggleTime = CurTime()
        
        if isMenuOpen then
            closePanel()
            return
        end
        
        local frame, mainPanel = createFrame("Menu Contextuel")
        context = frame
        isMenuOpen = true
        
        local scrollPanel = vgui.Create("DScrollPanel", mainPanel)
        scrollPanel:Dock(FILL)
        scrollPanel:DockMargin(0, CONFIG.buttonSpacing, 0, CONFIG.buttonSpacing)
        
        local sbar = scrollPanel:GetVBar()
        sbar:SetHideButtons(true)
        sbar:SetWide(ss(8))
        sbar.Paint = function(self, w, h)
            draw.RoundedBox(6, 0, 0, w, h, Color(13, 13, 13, 157))
        end
        sbar.btnGrip.Paint = function(self, w, h)
            draw.RoundedBox(6, 0, 0, w, h, CONFIG.accentColor)
        end
        
        for categoryName, commands in SortedPairs(COMMANDS) do
            local categoryPanel = vgui.Create("DPanel", scrollPanel)
            categoryPanel:Dock(TOP)
            categoryPanel:SetTall(ss(30))
            categoryPanel:DockMargin(CONFIG.margins, CONFIG.buttonSpacing, CONFIG.margins, 0)
            categoryPanel.Paint = function(self, w, h)
                draw.SimpleText(categoryName, EPLIB.Fonts.Get(7, "Gotham Bold", true), 0, h / 2, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
                draw.RoundedBox(1, 0, h - ss(2), w, ss(2), Color(50, 50, 50, 150))
            end
            
            for _, cmd in ipairs(commands) do
                local button = CreateButton(scrollPanel, cmd.name, cmd.color, cmd.action)
                button:Dock(TOP)
                button:SetTall(CONFIG.buttonHeight)
                button:DockMargin(CONFIG.margins, CONFIG.buttonSpacing, CONFIG.margins, 0)
            end
        end
        
        local closeButton = CreateButton(scrollPanel, "Fermer le menu", CONFIG.red, function()
            closePanel()
        end)
        closeButton:Dock(TOP)
        closeButton:SetTall(CONFIG.buttonHeight)
        closeButton:DockMargin(CONFIG.margins, CONFIG.buttonSpacing * 2, CONFIG.margins, CONFIG.buttonSpacing)
        
        local propsPanel = vgui.Create("DPanel", mainPanel)
        propsPanel:Dock(BOTTOM)
        propsPanel:SetTall(ss(50))
        propsPanel:DockMargin(CONFIG.margins, 0, CONFIG.margins, CONFIG.buttonSpacing)
        propsPanel.Paint = function(self, w, h)
            LYGLIB.DrawMaterial("cube.png", w / 2- ss(25), ss(0), ss(50), ss(50))
            draw.SimpleText((LocalPlayer():GetCount("props") or 0), EPLIB.Fonts.Get(8, "Gotham Bold", true), w / 2 , h / 2, CONFIG.text_hint, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
    end

    hook.Add("OnContextMenuOpen", "LYGContextMenu", openPanel)
end
run()

concommand.Add("lyg_context", function()
    openPanel()
end)
