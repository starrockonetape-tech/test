--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_staff/lua/epstaff/modules/records/cl_records.lua
	trace: addons/lyg_staff/lua/autorun/load_ep_staff.lua:7: in function 'ClientFile'
	addons/lyg_staff/lua/autorun/load_ep_staff.lua:56: in main chunk
]]

local CONFIG = {
    accentColor = EPLIB.Colors.Get("orange"),
    backgroundColor = Color(45, 45, 45, 220),
    cardColor = Color(68, 68, 68, 255),
    headerColor = Color(61, 61, 61, 96),
    margins = ss(20),
    cardSpacing = ss(10),
    buttonHeight = ss(35)
}

local SANCTION_TYPES = {
    ["Warn"] = {
        color = Color(255, 193, 7),
        icon = "warning",
        name = "Avertissement"
    },
    ["Jail"] = {
        color = Color(156, 39, 176),
        icon = "alarm",
        name = "Jail"
    },
    ["Ban"] = {
        color = Color(244, 67, 54),
        icon = "ban",
        name = "Bannissement"
    }
}
local function CreateModernButton(parent, text, color, onClick)
    local button = vgui.Create("DButton", parent)
    button:SetText("")
    
    button.Paint = function(self, w, h)
        local bgColor = self:IsHovered() and Color(102, 102, 102) or Color(77, 75, 75)
        
        if color then
            draw.RoundedBox(ss(8), 1, h - ss(12), w - 2, ss(10), color)
        end
        
        draw.RoundedBox(ss(6), 0, 0, w, h - ss(5), bgColor)
        
        draw.SimpleText(text, EPLIB.Fonts.Get(6, "Gotham Bold", true), w / 2, h / 2 - 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    
    if onClick then
        button.DoClick = onClick
    end
    
    return button
end
local function CreateSanctionCard(parent, record, index)
    local card = vgui.Create("DPanel", parent)
    card:Dock(TOP)
    card:SetTall(ss(80))
    card:DockMargin(CONFIG.margins, CONFIG.cardSpacing, CONFIG.margins, 0)
    
    local warnDate = os.time({
        year = tonumber(string.sub(record.date, 1, 4)),
        month = tonumber(string.sub(record.date, 6, 7)),
        day = tonumber(string.sub(record.date, 9, 10)),
        hour = 0, min = 0, sec = 0
    })
    
    local now = os.time()
    local isOld = now - warnDate > 60 * 60 * 24 * 60
    local alpha = isOld and 150 or 255
    
    local sanctionType = SANCTION_TYPES[record.type] or SANCTION_TYPES["Warn"]
    
    card.Paint = function(self, w, h)
        draw.RoundedBox(ss(8), 0, 0, w, h, Color(CONFIG.cardColor.r, CONFIG.cardColor.g, CONFIG.cardColor.b, alpha))
        
        draw.RoundedBoxEx(ss(8), 0, 0, ss(6), h, sanctionType.color, true, false, true, false)

        
        if sanctionType.icon and LYGLIB.GetMaterial(sanctionType.icon .. ".png") then
            local iconSize = ss(32)
            surface.SetDrawColor(color_white)
            LYGLIB.DrawMaterial(sanctionType.icon .. ".png", ss(15), h / 2 - iconSize / 2, iconSize, iconSize)
        end
        
        local typeText = sanctionType.name
        draw.SimpleText(typeText, EPLIB.Fonts.Get(7, "Gotham Bold", true), ss(50), ss(12), Color(255, 255, 255, alpha), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        
        local reason = record.reason
        if string.len(reason) > 60 then
            reason = string.sub(reason, 1, 57) .. "..."
        end
        draw.SimpleText("Raison: " .. reason, EPLIB.Fonts.Get(5, "Gotham Bold", true), ss(50), ss(35), Color(200, 200, 200, alpha), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        
        draw.SimpleText(record.date, EPLIB.Fonts.Get(5, "Gotham Bold", true), w - ss(15), ss(12), Color(180, 180, 180, alpha), TEXT_ALIGN_RIGHT, TEXT_ALIGN_TOP)
        
        local serverNum = math.log(record.server, 2)
        local adminInfo = "Par: " .. record.admin_nick .. " (Serv #" .. serverNum .. ")"
        draw.SimpleText(adminInfo, EPLIB.Fonts.Get(5, "Gotham Bold", true), w - ss(15), ss(35), Color(160, 160, 160, alpha), TEXT_ALIGN_RIGHT, TEXT_ALIGN_TOP)
        
        if isOld then
            draw.RoundedBox(ss(4), w - ss(80), ss(55), ss(65), ss(18), Color(150, 150, 150, 200))
            draw.SimpleText("ANCIEN", EPLIB.Fonts.Get(4, "Gotham Bold", true), w - ss(47), ss(64), Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
        
        draw.SimpleText("#" .. index, EPLIB.Fonts.Get(4, "Gotham Bold", true), ss(15), ss(55), Color(100, 100, 100, alpha), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
    end
    
    return card
end

local function recordsFrame(records)
    local frame = LYGLIB.OpenTemplateFrame("Historique des Sanctions")
    
    if not IsValid(frame) then
        print("[LYG Staff] Erreur: Impossible de créer le frame LYGLIB")
        return
    end
    
    local mainPanel = vgui.Create("DPanel", frame)
    mainPanel:Dock(FILL)
    mainPanel:DockMargin(CONFIG.margins, CONFIG.margins, CONFIG.margins, CONFIG.margins)
    mainPanel.Paint = function() end
    
    local headerPanel = vgui.Create("DPanel", mainPanel)
    headerPanel:Dock(TOP)
    headerPanel:SetTall(ss(80))
    headerPanel:DockMargin(0, 0, 0, CONFIG.cardSpacing)
    headerPanel.Paint = function(self, w, h)
        draw.RoundedBox(ss(8), 0, 0, w, h, CONFIG.headerColor)

        draw.SimpleText("Historique des Sanctions", EPLIB.Fonts.Get(9, "Gotham Bold", true), ss(20), ss(15), Color(255, 255, 255), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        
        local totalSanctions = #records
        local activeWarns = 0
        local oldSanctions = 0
        local now = os.time()
        
        for _, record in ipairs(records) do
            local warnDate = os.time({
                year = tonumber(string.sub(record.date, 1, 4)),
                month = tonumber(string.sub(record.date, 6, 7)),
                day = tonumber(string.sub(record.date, 9, 10)),
                hour = 0, min = 0, sec = 0
            })
            
            if now - warnDate > 60 * 60 * 24 * 60 then
                oldSanctions = oldSanctions + 1
            else
                activeWarns = activeWarns + 1
            end
        end
        
        local statsText = string.format("Total: %d | Actives: %d | Anciennes: %d", totalSanctions, activeWarns, oldSanctions)
        draw.SimpleText(statsText, EPLIB.Fonts.Get(6, "Gotham Bold", true), ss(20), ss(45), Color(200, 200, 200), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        
        local legendY = ss(15)
        local legendX = w - ss(300)
        
        for typeName, typeData in pairs(SANCTION_TYPES) do
            draw.RoundedBox(ss(4), legendX, legendY, ss(12), ss(12), typeData.color)
            draw.SimpleText(typeData.name, EPLIB.Fonts.Get(5, "Gotham Bold", true), legendX + ss(18), legendY + ss(6), Color(255, 255, 255), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            legendY = legendY + ss(16)
        end
    end
    
    local scrollPanel = vgui.Create("DScrollPanel", mainPanel)
    scrollPanel:Dock(FILL)
    scrollPanel:DockMargin(0, 0, 0, 0)
    
    local sbar = scrollPanel:GetVBar()
    sbar:SetWide(ss(8))
    sbar.Paint = function(self, w, h)
        draw.RoundedBox(ss(4), 0, 0, w, h, Color(0, 0, 0, 100))
    end
    sbar.btnUp.Paint = function() end
    sbar.btnDown.Paint = function() end
    sbar.btnGrip.Paint = function(self, w, h)
        draw.RoundedBox(ss(4), 0, 0, w, h, CONFIG.accentColor)
    end
    
    if #records == 0 then
        local noDataPanel = vgui.Create("DPanel", scrollPanel)
        noDataPanel:Dock(TOP)
        noDataPanel:SetTall(ss(200))
        noDataPanel:DockMargin(CONFIG.margins, ss(50), CONFIG.margins, 0)
        noDataPanel.Paint = function(self, w, h)
            draw.RoundedBox(ss(8), 0, 0, w, h, Color(68, 68, 68, 100))
            
            local iconSize = ss(48)
            if LYGLIB.GetMaterial("info.png") then
                surface.SetDrawColor(color_white)
                LYGLIB.DrawMaterial("info.png", w / 2 - iconSize / 2, ss(40), iconSize, iconSize)
            end
            
            draw.SimpleText("Aucune sanction trouvée", EPLIB.Fonts.Get(8, "Gotham Bold", true), w / 2, ss(110), Color(150, 150, 150), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
            draw.SimpleText("Ce joueur n'a pas d'historique de sanctions", EPLIB.Fonts.Get(6, "Gotham Bold", true), w / 2, ss(140), Color(120, 120, 120), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
        end
        
        return frame
    end
    
    table.sort(records, function(a, b)
        return a.date > b.date
    end)
    
    for i, record in ipairs(records) do
        CreateSanctionCard(scrollPanel, record, i)
    end
    
    local actionPanel = vgui.Create("DPanel", mainPanel)
    actionPanel:Dock(BOTTOM)
    actionPanel:SetTall(CONFIG.buttonHeight + CONFIG.cardSpacing * 2)
    actionPanel:DockMargin(0, CONFIG.cardSpacing, 0, 0)
    actionPanel.Paint = function() end
    
	local exportBtn = CreateModernButton(actionPanel, "Exporter l'historique", Color(33, 150, 243), function()
		local jsonData = util.TableToJSON(records, true)
		SetClipboardText(jsonData)
		LocalPlayer():ChatPrint("[LYG Staff] Historique exporté dans le presse-papier (format JSON)")
	end)
	exportBtn:SetSize(ss(180), CONFIG.buttonHeight)
	exportBtn:SetPos(0, CONFIG.cardSpacing)
    
    
    return frame
end

net.Receive("EPStaffGetRecords", function()
	local records = {}
	local recordsLen = net.ReadUInt(6)
	for i = 1, recordsLen do
		records[i] = {
			["server"] = net.ReadUInt(7),
			["type"] = net.ReadString(),
			["reason"] = net.ReadString(),
			["admin_nick"] = net.ReadString(),
			["date"] = net.ReadString()
		}
	end
	recordsFrame(records)
end)
