--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_printer/lua/ep_printer/client/cl_admin.lua
	trace: addons/lyg_printer/lua/autorun/ep_printer_loader.lua:8: in function 'ClientFile'
	addons/lyg_printer/lua/autorun/ep_printer_loader.lua:35: in main chunk
]]

--///////////////////
--	  UI des Logs
--///////////////////
local orange = Color(255, 138, 8)
local boxcolor = Color(50, 50, 50, 200)

local function createButton(parent, x, y, width, height, text, font, color, hoverColor, clickAction)
    local button = vgui.Create("DButton", parent)
    button:SetPos(x, y)
    button:SetSize(width, height)
    button:SetText(text)
    button:SetFont(font)
    button.Paint = function(self, w, h)
        if self:IsHovered() then
            draw.RoundedBox(6, 0, 0, w, h, hoverColor)
        else
            draw.RoundedBox(6, 0, 0, w, h, color)
        end
    end
    button:SetTextColor(color_white)
    button.DoClick = clickAction
    return button
end

local function logsFrame(logs)
    logs = logs or {}
    
    local frame = vgui.Create("DFrame")
    frame:SetSize(900, 550)
    frame:SetTitle("")
    frame:Center()
    frame:MakePopup()
    frame:ShowCloseButton(false)
    
    frame.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, boxcolor)
        draw.RoundedBoxEx(6, 0, 0, 8, h, orange, true, false, true, false)
        draw.DrawText("LYG Printer Logs (Dev by Evan Pole)", LYGUI.getFont(12), 15, 12.5, color_white)
        draw.RoundedBox(3, 50, 60, 800, 5, orange)
        draw.RoundedBox(6, 40, 130, 820, 400, boxcolor)
    end
    
    local closeButton = createButton(frame, frame:GetWide() - 45, 10, 35, 35, "X", LYGUI.getFont(12), orange, Color(174, 99, 0), function()
        frame:Close()
    end)
    
    local searchBox = vgui.Create("DTextEntry", frame)
    searchBox:SetPos(50, 80)
    searchBox:SetSize(800, 40)
    searchBox:SetPlaceholderText("Search...")
    searchBox:SetFont(LYGUI.getFont(6))
    searchBox.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, boxcolor)
        self:DrawTextEntryText(color_white, orange, color_white)
    end

    local scrollPanel = vgui.Create("DScrollPanel", frame)
    scrollPanel:SetPos(50, 150)
    scrollPanel:SetSize(800, 400)
    
    local listView = vgui.Create("DListView", scrollPanel)
    listView:SetPos(0, 0)
    listView:SetSize(scrollPanel:GetWide(), scrollPanel:GetTall())
    listView.Paint = function() return end
    
    local function addColumn(name, width)
        local col = listView:AddColumn(name)
        col:SetFixedWidth(width)
        col.Header:SetTextColor(color_white)
        col.Header:SetFont(LYGUI.getFont(6))
        col.Header.Paint = function() end
        return col
    end

    addColumn("Time", 200)
    addColumn("Amount", 200)
    addColumn("Owner", 200)
    addColumn("Taker", 200)
    
    local linePaintFunc = function(self, w, h)
        for k, column in ipairs(self.Columns) do
            column:SetTextColor(color_white)
            column:SetFont(LYGUI.getFont(4))
            column:SetContentAlignment(TEXT_ALIGN_CENTER)
            column:SizeToContents()
        end
    end

    local function populateList(filteredLogs)
        listView:Clear()
        for i = 1, #filteredLogs do
            local log = filteredLogs[i]
            local timeStr = os.date("%Y-%m-%d %H:%M:%S", log.time or os.time())
            local line = listView:AddLine(timeStr, tostring(log.amount).."€", log.owner, log.taker)
            line.Paint = linePaintFunc

            line.OnRightClick = function()
                local menu = DermaMenu()
                menu:AddOption("Copy Time", function() SetClipboardText(timeStr) end)
                menu:AddOption("Copy Amount", function() SetClipboardText(tostring(log.amount).."€") end)
                menu:AddOption("Copy Owner", function() SetClipboardText(log.owner) end)
                menu:AddOption("Copy Taker", function() SetClipboardText(log.taker) end)
                menu:Open()
            end
        end
    end

    searchBox.OnChange = function()
        local searchText = searchBox:GetValue():lower()
        local filteredLogs = {}
        for _, log in ipairs(logs) do
            if (log.owner and string.find(log.owner:lower(), searchText)) or (log.taker and string.find(log.taker:lower(), searchText)) or string.find(tostring(log.amount):lower(), searchText) or string.find(os.date("%Y-%m-%d %H:%M:%S", log.time or os.time()):lower(), searchText) then
                table.insert(filteredLogs, log)
            end
        end
        populateList(filteredLogs)
    end

    populateList(logs)
end

net.Receive("EPPrinter.OpenLogs", function()
    local logs = {}
    logs = EPLIB.Nets.ReadTable()
    logsFrame(logs)
end)
