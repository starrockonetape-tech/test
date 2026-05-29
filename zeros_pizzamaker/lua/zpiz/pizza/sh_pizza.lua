--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_pizzamaker/lua/zpiz/pizza/sh_pizza.lua
	trace: addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:30: in function 'LoadFiles'
	addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:73: in function 'Initialize'
	addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:115: in function <addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:83>
]]

/*
    Addon id: e226f4ba-3ec8-468a-b615-dd31f974c7f7
    Version: v2.5.5 (stable)
*/

zpiz = zpiz or {}
zpiz.Pizza = zpiz.Pizza or {}

function zpiz.Pizza.GetData(id)
	return zpiz.config.Pizza[id]
end

function zpiz.Pizza.GetName(id)
	local dat = zpiz.Pizza.GetData(id)
	if dat then
		return dat.name
	else
		return "Unkown"
	end
end

function zpiz.Pizza.GetDesc(id)
	local dat = zpiz.Pizza.GetData(id)
	if dat then
		return dat.desc
	else
		return "Unkown"
	end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function zpiz.Pizza.GetBakeTime(id)
	local dat = zpiz.Pizza.GetData(id)
	if dat then
		return dat.time
	else
		return 10
	end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- adb1516ac6da120a6d69e476d1574ea1d5a170c1810e1b4ce6284a7220bb91fe

function zpiz.Pizza.GetHealth(id)
	local dat = zpiz.Pizza.GetData(id)
	if dat then
		return dat.health
	else
		return 0
	end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 96e9ef4bcea81d1ff7a5114798bb9657e6fd6c327dfb2506618fce4d2c44336e

function zpiz.Pizza.GetHealthCap(id)
	local dat = zpiz.Pizza.GetData(id)
	if dat then
		return dat.health_cap
	else
		return 0
	end
end

function zpiz.Pizza.GetRecipe(id)
	local dat = zpiz.Pizza.GetData(id)
	if dat then
		return dat.recipe
	else
		return {}
	end
end

// Returns a random pizza according to the provided chance var
function zpiz.Pizza.GetRandom()
	local PizzaPool = {}

	for k, v in pairs(zpiz.config.Pizza) do
		for i = 1, v.chance do
			table.insert(PizzaPool, k)
		end
	end

	local pizza = PizzaPool[math.random(#PizzaPool)]

	return pizza
end

// Returns the price of the pizza + ingredient cost
function zpiz.Pizza.GetPrice(pizzaID)
	local pizzaData = zpiz.config.Pizza[pizzaID]
	if pizzaData == nil then return 0 end

	local pizzaprice = zpiz.Ingredient.GetPrice(ZPIZ_ING_DOUGH) + pizzaData.price
	for ing_id, ing_amount in pairs(zpiz.Pizza.GetRecipe(pizzaID)) do
		if (ing_amount > 0) then
			pizzaprice = pizzaprice + (zpiz.Ingredient.GetPrice(ing_id) * ing_amount)
		end
	end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

	return pizzaprice
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function zpiz.Pizza.GetIcon(id)
	local dat = zpiz.Pizza.GetData(id)
	if dat then
		return dat.icon
	else
		return zpiz.materials["zpiz_circle"]
	end
end
