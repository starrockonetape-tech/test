--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_fruitslicer/lua/itemstore/items/zfs_smoothie.lua
	trace: addons/itemstore/lua/itemstore/items.lua:256: in function 'Load'
	addons/itemstore/lua/itemstore/items.lua:300: in function <addons/itemstore/lua/itemstore/items.lua:299>
]]

/*
    Addon id: ed875db8-901f-4a77-9a9e-38679a156e38
    Version: 3.1.0 (stable)
*/

ITEM.Name = "Smoothie"
ITEM.Description = "A tasty smoothie."
ITEM.Model = "models/zerochain/fruitslicerjob/fs_fruitcup.mdl"
ITEM.Base = "base_darkrp"
ITEM.Stackable = false
ITEM.DropStack = false
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 87ec6a1a43fc7b35ae3d8fa59d7b8de741ddee7dbbd229803ee724069df147d0

function ITEM:GetName()
	local ProductID = self:GetData("ProductID")
	local ToppingID = self:GetData("ToppingID")
	local pname = zfs.config.Smoothies[ ProductID ].Name
	local tname = zfs.config.Toppings[ ToppingID ].Name
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 6525853e5c47462f4957a4607ff2f12e4d9303c8162af0bc9f81aea2a40a9df3

	return self:GetData("Name", pname .. " [" .. tname .. "]")
end

function ITEM:GetDescription()
	local dat = zfs.Smoothie.GetData(self:GetData("ProductID"))

	return self:GetData("Description", dat.info)
end

function ITEM:GetColor()
	return self:GetData("Color", zfs.Smoothie.GetColor(self:GetData("ProductID")))
end

function ITEM:SaveData(ent)
	self:SetData("ProductID", ent:GetProductID())
	self:SetData("ToppingID", ent:GetToppingID())
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 6525853e5c47462f4957a4607ff2f12e4d9303c8162af0bc9f81aea2a40a9df3

function ITEM:LoadData(ent)
	local ProductID = self:GetData("ProductID")
	local ToppingID = self:GetData("ToppingID")

	if ProductID and ToppingID then
		ent:SetProductID(ProductID)
		ent:SetToppingID(ToppingID)
	else
		SafeRemoveEntity(ent)
	end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function ITEM:Drop(ply, con, slot, ent)
	zclib.Player.SetOwner(ent, ply)
	zfs.Smoothie.Visuals(ent)
end
