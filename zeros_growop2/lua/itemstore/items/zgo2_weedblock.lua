--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_growop2/lua/itemstore/items/zgo2_weedblock.lua
	trace: addons/itemstore/lua/itemstore/items.lua:256: in function 'Load'
	addons/itemstore/lua/itemstore/items.lua:300: in function <addons/itemstore/lua/itemstore/items.lua:299>
]]

/*
    Addon id: 64edeaec-8955-454a-aac4-1d19d72ee4af
    Version: v1.6.4 (stable)
*/

ITEM.Name = "Weedblock"
ITEM.Description = "A block of weed."
ITEM.Model = "models/zerochain/props_growop2/zgo2_weedblock.mdl"
ITEM.Base = "base_darkrp"
ITEM.Stackable = false
ITEM.DropStack = false
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 559dd47062391625cd768f1400c65fc8acd7fb726ae373ad1e57d3270400b5e7

function ITEM:SaveData(ent)
	self:SetData("WeedID", zgo2.Plant.GetID(ent:GetWeedID()))
end

function ITEM:LoadData(ent)
	ent:SetWeedID(zgo2.Plant.GetListID(self:GetData("WeedID")))
end

function ITEM:CanMerge(item)
	return false
end

function ITEM:Drop(ply, con, slot, ent)
	if not IsValid(ent) then return end
	if not zgo2.Plant.IsValid(self:GetData("WeedID")) then
		zclib.Notify(ply, zgo2.language["InvalidPlantData"], 1)
		SafeRemoveEntity(ent)
		return
	end
	if zgo2.Weedblock.ReachedSpawnLimit(ply) then
		zclib.Notify(ply, zgo2.language["Spawnlimit"], 1)
		zclib.Inventory.Pickup(ply,ent,ent:GetClass())
		//SafeRemoveEntity(ent)
		return
	end
	zclib.Player.SetOwner(ent, ply)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- df9c6f1cb44ebbbee5a6ba3e765f9cf6d5c631571b0c88ce8fc38a548a92c4cf
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

function ITEM:GetName()
	local name = zgo2.Plant.GetName(self:GetData("WeedID"))

	return self:GetData("Name", name)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- df9c6f1cb44ebbbee5a6ba3e765f9cf6d5c631571b0c88ce8fc38a548a92c4cf
