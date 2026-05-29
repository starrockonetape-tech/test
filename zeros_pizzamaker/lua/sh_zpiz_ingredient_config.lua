--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_pizzamaker/lua/sh_zpiz_ingredient_config.lua
	trace: addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:16: in function 'PreLoadFile'
	addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:63: in function 'Initialize'
	addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:115: in function <addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:83>
]]

/*
    Addon id: e226f4ba-3ec8-468a-b615-dd31f974c7f7
    Version: v2.5.5 (stable)
*/

zpiz = zpiz or {}
zpiz.config = zpiz.config or {}
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

zpiz.config.Ingredient = {
    // How many ingredients can each player spawn
    Limit = 50,

    // How long until the ingredient despawn, -1 disables this function
    Despawn = 60
}

// This Sets up our Fridge Shop and also the available Ingredients for Pizza
zpiz.config.Ingredients = {}
local function AddIngredient(data) return table.insert(zpiz.config.Ingredients,data) end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- e48b1083496b9fae0c07c01af15e05960544746fa993fa98ea7255ce16f57372
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

ZPIZ_ING_DOUGH = AddIngredient({
    name = "Pâte",
    model = "models/zerochain/props_pizza/zpiz_pizzadough.mdl",
    icon = Material("materials/zerochain/zpizmak/ui/icons/zpizmak_dough.png", "smooth"),
    desc = "Pâte à pizza",
    price = 20
})
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

ZPIZ_ING_TOMATO = AddIngredient({
    name = "Sauce tomate",
    model = "models/zerochain/props_pizza/zpizmak_ingredient_tomato.mdl",
    icon = Material("materials/zerochain/zpizmak/ui/icons/zpizmak_tomato.png", "smooth"),
    desc = "Base de la pizza",
    price = 35,
    color = Color(200, 0, 0)
})

ZPIZ_ING_CHEESE = AddIngredient({
    name = "Fromage",
    model = "models/zerochain/props_pizza/zpizmak_ingredient_cheese.mdl",
    icon = Material("materials/zerochain/zpizmak/ui/icons/zpizmak_cheese.png", "smooth"),
    desc = "Du bon fromage",
    price = 40,
    color = Color(252, 223, 118)
})
                                                                                                                                                                                                                                                                                                                                                                                                                                                       /* 76561198108260455 */

ZPIZ_ING_SPINAT = AddIngredient({
    name = "Épinards",
    model = "models/zerochain/props_pizza/zpizmak_ingredient_spinat.mdl",
    icon = Material("materials/zerochain/zpizmak/ui/icons/zpizmak_spinat.png", "smooth"),
    desc = "Pour devenir fort comme Popeye",
    price = 60,
    color = Color(139, 164, 60)
})

ZPIZ_ING_SALAMI = AddIngredient({
    name = "Salami",
    model = "models/zerochain/props_pizza/zpizmak_ingredient_salami.mdl",
    icon = Material("materials/zerochain/zpizmak/ui/icons/zpizmak_salami.png", "smooth"),
    desc = "Je crois que c'est du porc",
    price = 80,
    color = Color(131, 23, 29)
})
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 5517fbba9c51e4afb3050616e5245c3616cd3e70de6c6cacbdab89f89cc0b70a

ZPIZ_ING_OLIVES = AddIngredient({
    name = "Olives",
    model = "models/zerochain/props_pizza/zpizmak_ingredient_olives.mdl",
    icon = Material("materials/zerochain/zpizmak/ui/icons/zpizmak_olive.png", "smooth"),
    desc = "Même si personne ne les mange",
    price = 10,
    color = Color(156, 155, 34)
})

ZPIZ_ING_EGGPLANT = AddIngredient({
    name = "Aubergine",
    model = "models/zerochain/props_pizza/zpizmak_ingredient_eggplant.mdl",
    icon = Material("materials/zerochain/zpizmak/ui/icons/zpizmak_eggplant.png", "smooth"),
    desc = "Ne pas confondre avec l'émoji",
    price = 70,
    color = Color(90, 14, 94)
})

ZPIZ_ING_CHILLI = AddIngredient({
    name = "Piment",
    model = "models/zerochain/props_pizza/zpizmak_ingredient_chilli.mdl",
    icon = Material("materials/zerochain/zpizmak/ui/icons/zpizmak_chilli.png", "smooth"),
    desc = "Epicé !",
    price = 75,
    color = Color(255, 57, 57)
})

ZPIZ_ING_PICKLE = AddIngredient({
    name = "Cornichon",
    model = "models/zerochain/props_pizza/zpizmak_ingredient_pickle.mdl",
    icon = Material("materials/zerochain/zpizmak/ui/icons/zpizmak_pickle.png", "smooth"),
    desc = "Miam",
    price = 20,
    color = Color(25, 31, 19)
})

ZPIZ_ING_MUSHROOM = AddIngredient({
    name = "Champignon",
    model = "models/zerochain/props_pizza/zpizmak_ingredient_mushroom.mdl",
    icon = Material("materials/zerochain/zpizmak/ui/icons/zpizmak_mushroom.png", "smooth"),
    desc = "Cueillis ce matin",
    price = 15,
    color = Color(249, 220, 178)
})

ZPIZ_ING_PINEAPPLE = AddIngredient({
    name = "Ananas",
    model = "models/zerochain/props_pizza/zpizmak_ingredient_pineapple.mdl",
    icon = Material("materials/zerochain/zpizmak/ui/icons/zpizmak_pineapple.png", "smooth"),
    desc = "Pen Pineapple Apple Pen",
    price = 120,
    color = Color(238, 175, 74)
})

ZPIZ_ING_EGG = AddIngredient({
    name = "Oeuf",
    model = "models/props_phx/misc/egg.mdl",
    icon = Material("materials/zerochain/zpizmak/ui/icons/zpizmak_egg.png", "smooth"),
    desc = "Issu (normallement) d'une poule",
    price = 60,
    color = Color(229, 229, 229)
})


ZPIZ_ING_BACON = AddIngredient({
    name = "Lard",
    model = "models/zerochain/props_pizza/zpizmak_ingredient_bacon.mdl",
    icon = Material("materials/zerochain/zpizmak/ui/icons/zpizmak_bacon.png", "smooth"),
    desc = "Aussi appelé bacon",
    price = 90,
    color = Color(118, 29, 33)
})
