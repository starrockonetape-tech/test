--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/itemstore/lua/itemstore/items/food.lua
	trace: addons/itemstore/lua/itemstore/items.lua:256: in function 'Load'
	addons/itemstore/lua/itemstore/items.lua:300: in function <addons/itemstore/lua/itemstore/items.lua:299>
]]

ITEM.Name = itemstore.Translate( "food_name" )
ITEM.Description = itemstore.Translate( "microwavefood_desc" )
ITEM.Model = "models/props_junk/garbage_takeoutcarton001a.mdl"
ITEM.HighlightColor = itemstore.config.HighlightColours.Consumables
ITEM.Base = "base_darkrp"
ITEM.Stackable = true

function ITEM:Use( pl )
	pl:setSelfDarkRPVar( "Energy", 100 )
	umsg.Start( "AteFoodIcon", pl ) umsg.End()

	return self:TakeOne()
end

function ITEM:SaveData( ent )
	self:SetData( "Owner", ent:Getowning_ent() )
end

function ITEM:LoadData( ent )
	ent:Setowning_ent( self:GetData( "Owner" ) )
end