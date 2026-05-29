--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/glorifiedbanking/lua/glorifiedbanking/modules/ui/cl_glorifiedbanking_dropdown.lua
	trace: addons/glorifiedbanking/lua/autorun/sh_glorifiedbanking_autoincluder.lua:62: in function 'IncludeFile'
	addons/glorifiedbanking/lua/autorun/sh_glorifiedbanking_autoincluder.lua:75: in function 'IncludeFolder'
	addons/glorifiedbanking/lua/autorun/sh_glorifiedbanking_autoincluder.lua:81: in function 'IncludeFolder'
	addons/glorifiedbanking/lua/autorun/sh_glorifiedbanking_autoincluder.lua:95: in function 'gbIncludeFolder'
	addons/glorifiedbanking/lua/autorun/sh_glorifiedbanking_autoincluder.lua:106: in function 'v'
	lua/includes/modules/hook.lua:102: in function 'Call'
	gamemodes/darkrp/gamemode/cl_init.lua:57: in main chunk
]]


local PANEL = {}

function PANEL:Init()
    self.Theme = self:GetParent().Theme

    self.DropButton:SetVisible(false)

    self:SetFont("GlorifiedBanking.AdminMenu.Dropdown")
    self:SetColor(self.Theme.Data.Colors.dropdownSelectedTextCol)

    self.BackgroundColour = Color(0, 0, 0)
end

function PANEL:Paint(w, h)
    self.BackgroundColour = GlorifiedBanking.UI.LerpColor(FrameTime() * 10, self.BackgroundColour, self:IsHovered() and self.Theme.Data.Colors.dropdownBackgroundHoverCol or self.Theme.Data.Colors.dropdownBackgroundCol)

    draw.RoundedBox(h * .2, 0, 0, w, h, self.BackgroundColour)
end

vgui.Register("GlorifiedBanking.Dropdown", PANEL, "DComboBox")
