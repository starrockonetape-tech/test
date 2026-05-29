--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_growop2/lua/itemstore/items/zgo2_baggy.lua
	trace: addons/itemstore/lua/itemstore/items.lua:256: in function 'Load'
	addons/itemstore/lua/itemstore/items.lua:300: in function <addons/itemstore/lua/itemstore/items.lua:299>
]]

/*
    Addon id: 64edeaec-8955-454a-aac4-1d19d72ee4af
    Version: v1.6.4 (stable)
*/

ITEM.Name = "Weed Baggy"
ITEM.Description = "A bag of weed."
ITEM.Model = "models/zerochain/props_growop2/zgo2_baggy.mdl"
ITEM.Base = "base_darkrp"
ITEM.Stackable = false
ITEM.DropStack = false
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 559dd47062391625cd768f1400c65fc8acd7fb726ae373ad1e57d3270400b5e7

function ITEM:SaveData(ent)
	self:SetData("WeedID", zgo2.Plant.GetID(ent:GetWeedID()))
	self:SetData("WeedAmount", math.Round(ent:GetWeedAmount()))
	self:SetData("WeedTHC", math.Round(ent:GetWeedTHC()))
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

function ITEM:LoadData(ent)
	ent:SetWeedID(zgo2.Plant.GetListID(self:GetData("WeedID")))
	ent:SetWeedAmount(self:GetData("WeedAmount"))
	ent:SetWeedTHC(self:GetData("WeedTHC") or 50)
end

function ITEM:CanMerge(item)
	return false
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

function ITEM:Drop(ply, con, slot, ent)
	if not IsValid(ent) then return end
	if not zgo2.Plant.IsValid(self:GetData("WeedID")) then
		zclib.Notify(ply, zgo2.language["InvalidPlantData"], 1)
		SafeRemoveEntity(ent)
		return
	end
	if zgo2.Baggy.ReachedSpawnLimit(ply) then
		zclib.Notify(ply, zgo2.language[ "Spawnlimit" ], 1)
		zclib.Inventory.Pickup(ply,ent,ent:GetClass())
		//SafeRemoveEntity(ent)
		return false
	end
	zclib.Player.SetOwner(ent, ply)
end

function ITEM:GetName()
	local name = zgo2.Plant.GetName(self:GetData("WeedID")) .. " " .. self:GetData("WeedAmount") .. zgo2.config.UoM .. " THC: ".. (self:GetData("WeedTHC") or 50) .. "%"
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

	return self:GetData("Name", name)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
