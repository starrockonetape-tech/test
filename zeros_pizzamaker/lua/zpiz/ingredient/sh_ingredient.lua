--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_pizzamaker/lua/zpiz/ingredient/sh_ingredient.lua
	trace: addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:30: in function 'LoadFiles'
	addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:74: in function 'Initialize'
	addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:115: in function <addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:83>
]]

/*
    Addon id: e226f4ba-3ec8-468a-b615-dd31f974c7f7
    Version: v2.5.5 (stable)
*/

zpiz = zpiz or {}
zpiz.Ingredient = zpiz.Ingredient or {}

function zpiz.Ingredient.GetData(id)
	return zpiz.config.Ingredients[id]
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function zpiz.Ingredient.GetName(id)
	local dat = zpiz.Ingredient.GetData(id)
	if dat then
		return dat.name
	else
		return "Unkown"
	end
end

function zpiz.Ingredient.GetModel(id)
	local dat = zpiz.Ingredient.GetData(id)
	if dat then
		return dat.model
	else
		return "Unkown"
	end
end

function zpiz.Ingredient.GetIcon(id)
	local dat = zpiz.Ingredient.GetData(id)
	if dat then
		return dat.icon
	else
		return zpiz.materials["zpiz_circle"]
	end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- d7b037e8bb1c6f49b5758d514d958b70d6633e5d0c024e1fbf174ccacf5f5e08
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 96e9ef4bcea81d1ff7a5114798bb9657e6fd6c327dfb2506618fce4d2c44336e
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 96e9ef4bcea81d1ff7a5114798bb9657e6fd6c327dfb2506618fce4d2c44336e

function zpiz.Ingredient.GetColor(id)
	local dat = zpiz.Ingredient.GetData(id)
	if dat then
		return dat.color
	else
		return color_white
	end
end

function zpiz.Ingredient.GetPrice(id)
	local dat = zpiz.Ingredient.GetData(id)
	if dat then
		return dat.price
	else
		return 0
	end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- e48b1083496b9fae0c07c01af15e05960544746fa993fa98ea7255ce16f57372

function zpiz.Ingredient.GetLimit(id)
	local dat = zpiz.Ingredient.GetData(id)
	if dat && isnumber(dat.limit) then
		return dat.limit
	else
		return 5
	end
end
