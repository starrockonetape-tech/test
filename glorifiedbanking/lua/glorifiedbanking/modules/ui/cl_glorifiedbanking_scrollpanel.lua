--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/glorifiedbanking/lua/glorifiedbanking/modules/ui/cl_glorifiedbanking_scrollpanel.lua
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

    self.VBar:SetHideButtons(true)

    function self.VBar:Paint(w, h) end

    self.VBar.btnGrip.Color = Color(255, 255, 255)
    self.VBar.btnGrip.Paint = function(s, w, h)
        s.Color = GlorifiedBanking.UI.LerpColor(FrameTime() * 15, s.Color, (self.VBar.Dragging or s:IsHovered()) and self.Theme.Data.Colors.scrollBarHoverCol or self.Theme.Data.Colors.scrollBarCol)
        draw.RoundedBox(w * .46, 0, 0, w, h, s.Color)
    end
end

function PANEL:PerformLayout(w, h)
    if not (w or h) then return end

    self.VBar:SetWidth(w * .018)
    self.VBar:Dock(RIGHT)

    self:Rebuild()

    self.VBar:SetUp(h, self.pnlCanvas:GetTall())

    if self.VBar.Enabled then w = w - self.VBar:GetWide() end

    self.pnlCanvas:SetPos(0, self.VBar:GetOffset())
    self.pnlCanvas:SetWide(w)

    self:Rebuild()

    if h != self.pnlCanvas:GetTall() then
        self.VBar:SetScroll(self.VBar:GetScroll())
    end
end

vgui.Register("GlorifiedBanking.ScrollPanel", PANEL, "DScrollPanel")
