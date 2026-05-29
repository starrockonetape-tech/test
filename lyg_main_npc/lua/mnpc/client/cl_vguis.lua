--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_main_npc/lua/mnpc/client/cl_vguis.lua
	trace: addons/lyg_main_npc/lua/autorun/main_npc_loader.lua:31: in function 'recursiveLoad'
	addons/lyg_main_npc/lua/autorun/main_npc_loader.lua:41: in function 'recursiveLoad'
	addons/lyg_main_npc/lua/autorun/main_npc_loader.lua:47: in main chunk
]]

local PANEL = {}

local lyg_color = Color(236, 137, 6)

function PANEL:Init()

    self.scroll = self:Add("DScrollPanel")
    self.scroll:GetVBar():SetWide(0)
    self.buttons = {}

    self.backgroundColor = Color(0, 0, 0)
    self.headColor = Color(0, 0, 0)
    self.buttonsColor = Color(0, 0, 0)
    self.hoveredButtonsColor = Color(0, 0, 0, 0)

end 

function PANEL:Paint(w, h)
    local borderRadius = 5  

    draw.RoundedBox(borderRadius, 0, 0, w, h, self:GetBackgroundColor())

    draw.RoundedBoxEx(borderRadius, 0, 0, w, h/6, self:GetHeadColor(), true, true, false, false)

    draw.SimpleText("Menu LYG", "MNPC:CircularBold2", w/2, h/12, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
end


function PANEL:PerformLayout(w, h)

    local scroll = self:GetScroll()
    if IsValid(scroll) then 

        scroll:Dock(FILL)
        scroll:DockMargin(MNPC:RX(10), h/6 + MNPC:RY(10), MNPC:RX(10), MNPC:RY(10))

    end 

end 

function PANEL:SetButtons(buttons, makeComeBackButton)

    local scroll = self:GetScroll()
    if makeComeBackButton then 

        table.insert(buttons, {
            name = "Revenir en arrière",
            color = color_red,
            params = {previousButtons = self:GetButtons()},
            doClick = function(s)
                self:SetButtons(s.previousButtons)
            end   
        })

    end 

    scroll:Clear()

    for _, button in ipairs(buttons) do 

        local btn = scroll:Add("DButton")

        for k, v in pairs(button.params or {}) do 

            btn[k] = v

        end 

        btn:Dock(TOP)
        btn:DockMargin(0, 0, 0, MNPC:RY(10))
        btn:SetTall(MNPC:RY(38))
        btn:SetText(button.name)
        btn:SetTextColor(color_white)
        btn:SetFont("MNPC:CircularBold1")

        function btn.Paint(s, w, h)
            if s:IsHovered() then
                backgroundColor = Color(189, 189, 189, 148)
            else
                backgroundColor = Color(85, 85, 85, 166)
            end
            draw.RoundedBoxEx(5, 0, 0, w, h, backgroundColor,false,true,false,true)
            draw.RoundedBoxEx(5, -5, 0, 10, h, lyg_color,true,false,true,false)

        end 

        btn.DoClick = button.doClick

    end 

    self.buttons = buttons

end 

function PANEL:GetScroll()

    return self.scroll

end 

function PANEL:GetButtons()

    return self.buttons

end 

AccessorFunc(PANEL, "backgroundColor", "BackgroundColor")
AccessorFunc(PANEL, "headColor", "HeadColor")
AccessorFunc(PANEL, "buttonsColor", "ButtonsColor")
AccessorFunc(PANEL, "hoveredButtonsColor", "HoveredButtonsColor")

vgui.Register("MNPC:Menu", PANEL, "DPanel")