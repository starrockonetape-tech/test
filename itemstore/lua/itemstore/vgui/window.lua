--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/itemstore/lua/itemstore/vgui/window.lua
	trace: addons/itemstore/lua/itemstore/cl_gui.lua:4: in main chunk
	[C]: in function 'include'
	addons/itemstore/lua/itemstore/cl_init.lua:3: in main chunk
	[C]: in function 'include'
	addons/itemstore/lua/autorun/itemstore.lua:7: in function 'v'
	lua/includes/modules/hook.lua:102: in function <lua/includes/modules/hook.lua:85>
]]

local PANEL = {}

PANEL.TitleBarHeight = 24

function PANEL:Init()
	self:SetSkin( "itemstore" )

    self.TitleBar = vgui.Create( "Panel", self )
    self.TitleBar:Dock( TOP )
    self.TitleBar:SetHeight( 24 )
    self.TitleBar.Paint = function() return self:PaintTitleBar() end

    self.Title = vgui.Create( "DLabel", self.TitleBar )
    self.Title:Dock( LEFT )

    self.CloseButton = vgui.Create( "DButton", self.TitleBar )
    self.CloseButton:SetSize( 20, 16 )
    self.CloseButton:SetFont( LYGUI.getFont(5)  )
    self.CloseButton:SetText( "" )

    self.Body = vgui.Create( "Panel", self )
    self.Body:Dock( FILL )
    self.Body:SetPadding( 5, 5, 5, 5 )
    self.Body.Paint = function() return self:PaintContent() end

    self:SetTitle( "ItemStore" )
end

function PANEL:GetTitle()
    return self.Title:GetText()
end

function PANEL:SetTitle( text )
    self.Title:SetText( text )
end

function PANEL:PaintTitleBar( w, h )
end

function PANEL:PaintContent( w, h )
end

vgui.Register( "ItemStoreWindow", PANEL )
