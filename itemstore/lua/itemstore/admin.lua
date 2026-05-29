--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/itemstore/lua/itemstore/admin.lua
	trace: addons/itemstore/lua/itemstore/shared.lua:129: in main chunk
	[C]: in function 'include'
	addons/itemstore/lua/itemstore/cl_init.lua:1: in main chunk
	[C]: in function 'include'
	addons/itemstore/lua/autorun/itemstore.lua:7: in function 'v'
	lua/includes/modules/hook.lua:102: in function <lua/includes/modules/hook.lua:85>
]]

if SERVER then
	util.AddNetworkString( "ItemStoreAdminInventory" )
	net.Receive( "ItemStoreAdminInventory", function( len, admin )
		if not admin:IsSuperAdmin() then return end

		local pl = net.ReadEntity()

		if not IsValid( pl ) then return end
		if not pl.Inventory then return end

		pl.Inventory:SetPermissions( admin, true, true )
		pl.Inventory:Sync( admin )
		admin:OpenContainer( pl.Inventory:GetID(), itemstore.Translate( "players_inventory", pl:Name() ) )
	end )

	util.AddNetworkString( "ItemStoreAdminBank" )
	net.Receive( "ItemStoreAdminBank", function( len, admin )
		if not admin:IsSuperAdmin() then return end

		local pl = net.ReadEntity()

		if not IsValid( pl ) then return end
		if not pl.Bank then return end

		pl.Bank:SetPermissions( admin, true, true )
		pl.Bank:Sync( admin )
		admin:OpenContainer( pl.Bank:GetID(), itemstore.Translate( "players_bank", pl:Name() ) )
	end )
else
	concommand.Add( "itemstore_admin", function( pl )
		if not pl:IsSuperAdmin() then return end

		local panel = vgui.Create( "ItemStoreAdmin" )
		panel:SetSize( 200, 300 )
		panel:Center()
		panel:MakePopup()
	end )
end
