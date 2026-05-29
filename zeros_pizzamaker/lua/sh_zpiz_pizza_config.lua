--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_pizzamaker/lua/sh_zpiz_pizza_config.lua
	trace: addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:16: in function 'PreLoadFile'
	addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:64: in function 'Initialize'
	addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:115: in function <addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:83>
]]

/*
    Addon id: e226f4ba-3ec8-468a-b615-dd31f974c7f7
    Version: v2.5.5 (stable)
*/

zpiz = zpiz or {}
zpiz.config = zpiz.config or {}
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 5517fbba9c51e4afb3050616e5245c3616cd3e70de6c6cacbdab89f89cc0b70a

zpiz.config.Pizza = {}
local function AddPizza(data) return table.insert(zpiz.config.Pizza,data) end

AddPizza({
    // The name of the Pizza
    name = "Margherita",

    // The Ingredients needed
    recipe = {
        [ZPIZ_ING_TOMATO] = 1,
        [ZPIZ_ING_CHEESE] = 1,
    },

    // The desciption of the Pizza
    time = 30,

    // The desciption of the Pizza
    desc = "",

    // The price of the Pizza (The ingredient cost gets later added to this value)
    price = 175,

    // How should the Pizza look when its done
    icon = Material("materials/zerochain/zpizmak/ui/pizzas/pizza_cheese.png", "smooth"),

    // How high is the Chance that this Pizza gets choosen by a Customer (1-100)
    chance = 50,

    // How much Health gets the Player if he eats the Pizza
    health = 25,

    // Here you can define the custom health_cap
    health_cap = 100
})

AddPizza({
    name = "Reine",
    recipe = {
        [ZPIZ_ING_TOMATO] = 1,
        [ZPIZ_ING_CHEESE] = 2,
        [ZPIZ_ING_MUSHROOM] = 1,
        [ZPIZ_ING_OLIVES] = 3,
    },
    time = 35,
    desc = "",
    price = 150,
    icon = Material("materials/zerochain/zpizmak/ui/pizzas/pizza_mushroom.png", "smooth"),
    chance = 50,
    health = 30,
    health_cap = 100
})
                                                                                                                                                                                                                                                                                                                                                                                                                                                       /* 5517fbba9c51e4afb3050616e5245c3616cd3e70de6c6cacbdab89f89cc0b70a */

AddPizza({
    name = "Reine Oeuf",
    recipe = {
        [ZPIZ_ING_TOMATO] = 1,
        [ZPIZ_ING_CHEESE] = 2,
        [ZPIZ_ING_MUSHROOM] = 1,
        [ZPIZ_ING_OLIVES] = 3,
        [ZPIZ_ING_EGG] = 1,
    },
    time = 40,
    desc = "",
    price = 130,
    icon = Material("materials/zerochain/zpizmak/ui/pizzas/pizza_egg.png", "smooth"),
    chance = 50,
    health = 35,
    health_cap = 100
})

AddPizza({
    name = "Pepperoni",
    recipe = {
        [ZPIZ_ING_TOMATO] = 1,
        [ZPIZ_ING_CHEESE] = 1,
        [ZPIZ_ING_SALAMI] = 2,
        [ZPIZ_ING_OLIVES] = 1,
    },
    time = 35,
    desc = "",
    price = 100,
    icon = Material("materials/zerochain/zpizmak/ui/pizzas/pizza_salami.png", "smooth"),
    chance = 50,
    health = 40,
    health_cap = 100
})

AddPizza({
    name = "Végétarienne",
    recipe = {
        [ZPIZ_ING_TOMATO] = 1,
        [ZPIZ_ING_CHEESE] = 1,
        [ZPIZ_ING_OLIVES] = 1,
        [ZPIZ_ING_EGGPLANT] = 2,
        [ZPIZ_ING_PICKLE] = 1,
    },
    time = 50,
    desc = "",
    price = 110,
    icon = Material("materials/zerochain/zpizmak/ui/pizzas/pizza_olivia.png", "smooth"),
    chance = 50,
    health = 35,
    health_cap = 200
})
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 58d8432418899b43cd5a23c7dc7819ca8d286fae713c4ab71be825158b3ed0e9
                                                                                                                                                                                                                                                                                                                                                                                                                                                       /* 3c05e2a3a2e9abc681f0d933d3d1810ba9af64f77f43f360b32b116d0966815f */

AddPizza({
    name = "Américaine",
    recipe = {
        [ZPIZ_ING_TOMATO] = 1,
        [ZPIZ_ING_CHEESE] = 3,
        [ZPIZ_ING_BACON] = 4,
        [ZPIZ_ING_PICKLE] = 2,
        [ZPIZ_ING_EGG] = 1,
    },
    time = 60,
    desc = "",
    price = 190,
    icon = Material("materials/zerochain/zpizmak/ui/pizzas/pizza_egg.png", "smooth"),
    chance = 50,
    health = 80,
    health_cap = 100
})

AddPizza({
    name = "Sabrina",
    recipe = {
        [ZPIZ_ING_TOMATO] = 1,
        [ZPIZ_ING_CHEESE] = 1,
        [ZPIZ_ING_SPINAT] = 3,
    },
    time = 35,
    desc = "",
    price = 250,
    icon = Material("materials/zerochain/zpizmak/ui/pizzas/pizza_spinat.png", "smooth"),
    chance = 50,
    health = 60,
    health_cap = 100
})
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

AddPizza({
    name = "Hawaïenne",
    recipe = {
        [ZPIZ_ING_TOMATO] = 1,
        [ZPIZ_ING_CHEESE] = 2,
        [ZPIZ_ING_PINEAPPLE] = 1,
    },
    time = 40,
    desc = "",
    price = 270,
    icon = Material("materials/zerochain/zpizmak/ui/pizzas/pizza_hawai.png", "smooth"),
    chance = 50,
    health = 50,
    health_cap = 100
})
