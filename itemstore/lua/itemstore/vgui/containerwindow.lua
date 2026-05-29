--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/itemstore/lua/itemstore/vgui/containerwindow.lua
	trace: addons/itemstore/lua/itemstore/cl_gui.lua:4: in main chunk
	[C]: in function 'include'
	addons/itemstore/lua/itemstore/cl_init.lua:3: in main chunk
	[C]: in function 'include'
	addons/itemstore/lua/autorun/itemstore.lua:7: in function 'v'
	lua/includes/modules/hook.lua:102: in function <lua/includes/modules/hook.lua:85>
]]

local PANEL = {}

if itemstore.config.UseNewUI then
	function PANEL:Init()
		self:SetSkin( "itemstore" )
	
		self.Container = vgui.Create( "ItemStoreNewContainer", self )
		self.Container:Dock( FILL )
	end
	
	function PANEL:Refresh()
		self.Container:Refresh()
	end
	
	function PANEL:SetContainerID( id )
		self.Container:SetContainerID( id )
	
		local con = itemstore.containers.Get( id )
		if not con then return end
	
		local p = 1
		local sw, sh = 48, 48
		local cw, ch = con:GetWidth(), con:GetHeight()
		local w, h = 10 + ( sw + p ) * cw, 34 + 37 + ( sh + p ) * ch
	
		self:SetSize( w, h )
	end
	
	function PANEL:GetContainerID()
		return self.Container:GetContainerID()
	end
else
	function PANEL:Init()
		self:SetSkin( "itemstore" )

		self.Container = vgui.Create( "ItemStoreContainer", self )
		self.Container:SizeToContents()
	end

	function PANEL:PerformLayout()
		self:SetSize( self.Container:GetWide() + 10, self.Container:GetTall() + 32 )
		self.Container:SetPos( 5, 27 )

		self.BaseClass.PerformLayout( self )
	end

	function PANEL:Refresh()
		self.Container:Refresh()
	end

	function PANEL:SetContainerID( id )
		self.Container:SetContainerID( id )
	end

	function PANEL:GetContainerID()
		return self.Container:GetContainerID()
	end
end

vgui.Register( "ItemStoreContainerWindow", PANEL, "DFrame" )
