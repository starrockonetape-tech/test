--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_pizzamaker/lua/sv_zpiz_hooks.lua
	trace: addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:16: in function 'PreLoadFile'
	addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:66: in function 'Initialize'
	addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:115: in function <addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:83>
]]

/*
    Addon id: e226f4ba-3ec8-468a-b615-dd31f974c7f7
    Version: v2.5.5 (stable)
*/

if not SERVER then return end

// Here are some Hooks you can use for Custom Code

// Called when the player sells a Pizza
hook.Add("zpiz_OnPizzaSold", "zpiz_OnPizzaSold_Test", function(ply, earning, pizzaID, isburned)
    /*
    if IsValid(ply) then
        print("-----------")
        print(ply)
        print(earning)
        print(pizzaID)
        print(isburned)
        print("-----------")
    end
    */
end)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

// Called when a pizza got finished baking in the oven
hook.Add("zpiz_OnPizzaReady", "zpiz_OnPizzaReady_Test", function(pizza, pizzaowner, pizzaID, oven)
    /*
    print("-----------")
    print(pizza)
    print(pizzaowner)
    print(pizzaID)
    print(oven)
    print("-----------")
    */
end)

// Called when a pizza gets burned
hook.Add("zpiz_OnPizzaBurned", "zpiz_OnPizzaBurned_Test", function(pizza, pizzaowner, pizzaID)
    /*
    print("-----------")
    print(pizza)
    print(pizzaowner)
    print(pizzaID)
    print("-----------")
    */
end)

                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- adb1516ac6da120a6d69e476d1574ea1d5a170c1810e1b4ce6284a7220bb91fe

                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

// Called when a player eats a Oizza
hook.Add("zpiz_OnPizzaEaten", "zpiz_OnPizzaEaten_Test", function(ply, pizzaID)
    /*
    print("-----------")
    print(ply)
    print(pizzaID)
    print("-----------")
    */
end)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 96e9ef4bcea81d1ff7a5114798bb9657e6fd6c327dfb2506618fce4d2c44336e
