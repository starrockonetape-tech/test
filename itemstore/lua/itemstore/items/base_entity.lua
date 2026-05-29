--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/itemstore/lua/itemstore/items/base_entity.lua
	trace: addons/itemstore/lua/itemstore/items.lua:256: in function 'Load'
	addons/itemstore/lua/itemstore/items.lua:300: in function <addons/itemstore/lua/itemstore/items.lua:299>
]]

ITEM.Name = "Entity Item Base"
ITEM.Model = "models/error.mdl"

function ITEM:Load()
	self:RegisterPickup( self.Class )
end

function ITEM:CreateEntity( pos )
	local ent = ents.Create( self.Class )
	if not IsValid(ent) then return end
	ent:SetPos( pos )
	self:LoadData( ent )
	ent:Spawn()

	return ent
end

function ITEM:SaveData()
end

function ITEM:LoadData( )
end