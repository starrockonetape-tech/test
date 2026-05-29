--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_growop2/lua/itemstore/items/zgo2_jar.lua
	trace: addons/itemstore/lua/itemstore/items.lua:256: in function 'Load'
	addons/itemstore/lua/itemstore/items.lua:300: in function <addons/itemstore/lua/itemstore/items.lua:299>
]]

/*
    Addon id: 64edeaec-8955-454a-aac4-1d19d72ee4af
    Version: v1.6.4 (stable)
*/

ITEM.Name = "Jar"
ITEM.Description = "A weed jar."
ITEM.Model = "models/zerochain/props_growop2/zgo2_jar.mdl"
ITEM.Base = "base_darkrp"
ITEM.Stackable = false
ITEM.DropStack = false

function ITEM:SaveData(ent)
	self:SetData("WeedID", zgo2.Plant.GetID(ent:GetWeedID()))
	self:SetData("WeedAmount", math.Round(ent:GetWeedAmount()))
	self:SetData("WeedTHC", math.Round(ent:GetWeedTHC()))
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- df9c6f1cb44ebbbee5a6ba3e765f9cf6d5c631571b0c88ce8fc38a548a92c4cf

function ITEM:LoadData(ent)
	ent:SetWeedID(zgo2.Plant.GetListID(self:GetData("WeedID")))
	ent:SetWeedAmount(self:GetData("WeedAmount"))
	ent:SetWeedTHC(self:GetData("WeedTHC") or 50)
	zgo2.Jar.UpdateBodygroups(ent)
end

function ITEM:CanMerge(item)
	return false
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 559dd47062391625cd768f1400c65fc8acd7fb726ae373ad1e57d3270400b5e7

function ITEM:Drop(ply, con, slot, ent)
	if not IsValid(ent) then return end
	if not zgo2.Plant.IsValid(self:GetData("WeedID")) then
		zclib.Notify(ply, zgo2.language["InvalidPlantData"], 1)
		SafeRemoveEntity(ent)
		return
	end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 74dacb1b98ef4a36266b885f1ebfdca9e9b35fb1a6f3c10013ca65c4e495c0bc

	if zgo2.Jar.ReachedSpawnLimit(ply) then
		zclib.Notify(ply, zgo2.language[ "Spawnlimit" ], 1)
		zclib.Inventory.Pickup(ply,ent,ent:GetClass())
		//SafeRemoveEntity(ent)
		return
	end
	zclib.Player.SetOwner(ent, ply)
end

function ITEM:GetName()
	local name = zgo2.Plant.GetName(self:GetData("WeedID")) .. " " .. self:GetData("WeedAmount") .. zgo2.config.UoM .. " THC: ".. (self:GetData("WeedTHC") or 50) .. "%"
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

	return self:GetData("Name", name)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- df9c6f1cb44ebbbee5a6ba3e765f9cf6d5c631571b0c88ce8fc38a548a92c4cf
