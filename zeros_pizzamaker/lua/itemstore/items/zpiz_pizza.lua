--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_pizzamaker/lua/itemstore/items/zpiz_pizza.lua
	trace: addons/itemstore/lua/itemstore/items.lua:256: in function 'Load'
	addons/itemstore/lua/itemstore/items.lua:300: in function <addons/itemstore/lua/itemstore/items.lua:299>
]]

/*
    Addon id: e226f4ba-3ec8-468a-b615-dd31f974c7f7
    Version: v2.5.5 (stable)
*/

ITEM.Name = "Pizza"
ITEM.Description = "A tasty Pizza"
ITEM.Model = "models/zerochain/props_pizza/zpizmak_pizza.mdl"
ITEM.Base = "base_darkrp"
ITEM.Stackable = false
ITEM.DropStack = false

function ITEM:GetName()
	return self:GetData("Name", zpiz.Pizza.GetName(self:GetData("PizzaID")))
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function ITEM:GetDescription()
	local pizzaID = self:GetData("PizzaID")
	local desc = zpiz.Pizza.GetDesc(pizzaID) .. " | Health: " .. zpiz.Pizza.GetHealth(pizzaID) .. " | Price: " .. zclib.Money.Display(zpiz.Pizza.GetPrice(pizzaID))

	return self:GetData("Description", desc)
end

function ITEM:Use(ply, con, slot)
	zpiz.Pizza.Eat(nil,self:GetData("PizzaID"),ply)
	return true
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- adb1516ac6da120a6d69e476d1574ea1d5a170c1810e1b4ce6284a7220bb91fe

function ITEM:CanPickup(pl, ent)
	if ent:GetPizzaState() == 3 then
		return true
	else
		return false
	end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- e48b1083496b9fae0c07c01af15e05960544746fa993fa98ea7255ce16f57372
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 96e9ef4bcea81d1ff7a5114798bb9657e6fd6c327dfb2506618fce4d2c44336e

function ITEM:SaveData(ent)
	self:SetData("PizzaID", ent:GetPizzaID())
end

function ITEM:LoadData(ent)
	ent:SetPizzaID(self:GetData("PizzaID"))

	//Call function to change entity state to fully baked pizza
	timer.Simple(0.1, function()
		if IsValid(ent) then
			zpiz.Pizza.ItemStoreDrop(ent)
		end
	end)
end

function ITEM:Drop(ply, con, slot, ent)
	zclib.Player.SetOwner(ent, ply)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- e48b1083496b9fae0c07c01af15e05960544746fa993fa98ea7255ce16f57372
