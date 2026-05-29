--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/itemstore/lua/itemstore/vgui/itemtooltip.lua
	trace: addons/itemstore/lua/itemstore/cl_gui.lua:4: in main chunk
	[C]: in function 'include'
	addons/itemstore/lua/itemstore/cl_init.lua:3: in main chunk
	[C]: in function 'include'
	addons/itemstore/lua/autorun/itemstore.lua:7: in function 'v'
	lua/includes/modules/hook.lua:102: in function <lua/includes/modules/hook.lua:85>
]]

local BaseClass = baseclass.Get( "DListLayout" )

local PANEL = {}

AccessorFunc( PANEL, "ContainerID", "ContainerID", FORCE_NUMBER )
AccessorFunc( PANEL, "Slot", "Slot", FORCE_NUMBER )
AccessorFunc( PANEL, "Item", "Item" )

function PANEL:Init()
	self:SetWide( 200 )
	self:SetDrawOnTop( true )
	self:DockPadding( 5, 5, 5, 5 )
	self:SetSkin( "itemstore" )

	self.Name = self:Add( "DLabel" )
	self.Name:SetFont( LYGUI.getFont(5) )
	self.Name:SetWrap( true )
end

PANEL.Blur = Material( "pp/blurscreen" )
function PANEL:Paint( w, h )
	self.Blur:SetFloat( "$blur", 2 )
	self.Blur:Recompute()
	render.UpdateScreenEffectTexture()

	local x, y = self:LocalToScreen( 0, 0 )

	surface.SetDrawColor( 255, 255, 255 )
	surface.SetMaterial( self.Blur )
	surface.DrawTexturedRect( x * -1, y * -1, ScrW(), ScrH() )

end

function PANEL:PerformLayout()
	self.Name:SizeToContents()

	BaseClass.PerformLayout( self )
end

function PANEL:Refresh()
	local item = self:GetItem()

	if not item then
		self.Model.Entity:Remove()
		self.Name:SetText( "" )

		return
	end

	local name = item:GetName()

	if item:GetAmount() > 1 then
		name = name .. " x" .. item:GetAmount()
	end


	self.Name:SetText( name )
	self.Name:SizeToContents()
	self:InvalidateLayout( true )
end

vgui.Register( "ItemStoreTooltip", PANEL, "DListLayout" )
