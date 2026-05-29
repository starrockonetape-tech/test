--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_yeastbeast/lua/itemstore/items/zyb_jarcrate.lua
	trace: addons/itemstore/lua/itemstore/items.lua:256: in function 'Load'
	addons/itemstore/lua/itemstore/items.lua:300: in function <addons/itemstore/lua/itemstore/items.lua:299>
]]

/*
    Addon id: 8bd4ed2c-510f-4d53-987d-80e5314f63a3
    Version: 1.1.8 (stable)
*/

ITEM.Name = "Moonshine Crate"
ITEM.Description = "A crate full of Moonshine Jars."
ITEM.Model = "models/zerochain/props_yeastbeast/yb_jarcrate.mdl"
ITEM.Base = "base_darkrp"
ITEM.Stackable = false
ITEM.DropStack = false

function ITEM:GetDescription()
	local desc = self.Description
	local JarCount = self:GetData("JarCount")
	desc = "JarCount: " .. tostring(JarCount)

	return self:GetData("Description", desc)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function ITEM:CanPickup(pl, ent)
	if ent:GetJarCount() > 0 then return true end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 80c85496b94ade228d7f4fe1ff854926b332c8f91b045e7029515f4760873b04

	return false
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 80c85496b94ade228d7f4fe1ff854926b332c8f91b045e7029515f4760873b04

function ITEM:SaveData(ent)
	self:SetData("JarCount", ent:GetJarCount())
end

function ITEM:LoadData(ent)
	ent:SetJarCount(self:GetData("JarCount"))
	timer.Simple(0.1,function()
		if IsValid(ent) then
			ent:ItemStoreSpawn()
		end
	end)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 2c549b4e0a8f1dbb5464ae023e438e41c4e3ac47b3a518b13542efae2cbae50f
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- fffa2277bd964baf87a9249f9eba06e573e6425ca8b6fb8e5822a029936abbf1
