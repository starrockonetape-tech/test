--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/itemstore/lua/itemstore/vgui/container.lua
	trace: addons/itemstore/lua/itemstore/cl_gui.lua:4: in main chunk
	[C]: in function 'include'
	addons/itemstore/lua/itemstore/cl_init.lua:3: in main chunk
	[C]: in function 'include'
	addons/itemstore/lua/autorun/itemstore.lua:7: in function 'v'
	lua/includes/modules/hook.lua:102: in function <lua/includes/modules/hook.lua:85>
]]

local PANEL = {}

function PANEL:Init()
    self.Pages = {}
    self.Slots = {}
    self.Buttons = {}
    
        self.ButtonPanel = vgui.Create("DPanel", self)
        self.ButtonPanel:Dock(TOP)
        self.ButtonPanel:DockMargin(0, 0, 0, 5)
        self.ButtonPanel.Paint = function(self, w, h)
        end

    table.insert(itemstore.containers.Panels, self)
end

function PANEL:SetContainerID(id)
    self.ContainerID = id
    self:Refresh()
end

function PANEL:GetContainerID()
    return self.ContainerID
end

function PANEL:Refresh()
    local id = self:GetContainerID()
    local con = itemstore.containers.Get(id)

    if con then
        -- Clear existing buttons
        self.ButtonPanel:Clear()
        self.Buttons = {}

        for i = 1, con:GetSize() do
            local page_id = con:GetPageFromSlot(i)
            local page = self.Pages[page_id]

            if not page then
                page = vgui.Create("DIconLayout", self)
                page:SetSpaceX(1)
                page:SetSpaceY(1)
                page:SetVisible(false) 
                page:Dock(FILL)

                self.Pages[page_id] = page
            end

            local slot = self.Slots[i]

            if not slot then
                slot = page:Add("ItemStoreNewSlot")
                slot:SetSize(55, 55)
                slot:SetContainerID(self:GetContainerID())
                slot:SetSlot(i)

                self.Slots[i] = slot
            end

            slot:SetItem(con:GetItem(i))
            slot:Refresh()
        end
        if #self.Pages != 1 then
            
            for page_id, page in pairs(self.Pages) do
                local button = vgui.Create("DButton", self.ButtonPanel)
                button:SetText(itemstore.Translate("page", page_id))
                button:SetSize(50, 20)
                button:Dock(LEFT)
                button:DockMargin(0, 0, 5, 0)
                button:SetFont(LYGUI.getFont(5))
                button.Paint = function(self, w, h)
                    if self:IsHovered() then
                        draw.RoundedBox(6, 0, 0, w, h, Color(22, 22, 22))
                    else
                        draw.RoundedBox(6, 0, 0, w, h, Color(20, 20, 20, 182))
                    end
                    button:SetTextColor(color_white)
                end

                button.DoClick = function()
                    -- Hide all pages
                    for _, p in pairs(self.Pages) do
                        p:SetVisible(false)
                    end
                    -- Show the selected page
                    page:SetVisible(true)
                    page:InvalidateLayout(true)
                end

                table.insert(self.Buttons, button)
            end
        else
        self.ButtonPanel:SetTall(0)

        end
        -- Initially show the first page if available
        if self.Pages[1] then
            self.Pages[1]:SetVisible(true)
        end
    end

    -- Update layout after adding buttons and pages
    self:InvalidateLayout(true)
    self:SizeToContents()
end

function PANEL:SizeToContents()
    local id = self:GetContainerID()
    local con = itemstore.containers.Get(id)

    if con then
        local w = con:GetWidth() * 56
        local h = con:GetHeight() * 59
        if con.Pages != 1 then
            h = con:GetHeight() * 59 + self.ButtonPanel:GetTall()
        end


        self:SetSize(w, h)
    end
end

function PANEL:PerformLayout(w, h)
    if #self.Pages != 1 then
        self.ButtonPanel:SetPos(0, 0)
        self.ButtonPanel:SetWide(w)
        for page_id, page in pairs(self.Pages) do
            if page:IsVisible() then
                page:SetPos(0, self.ButtonPanel:GetTall())
                page:SetSize(w, h - self.ButtonPanel:GetTall())
            end
        end
    end
end

vgui.Register("ItemStoreContainer", PANEL, "EditablePanel")
