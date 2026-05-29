--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_pizzamaker/lua/zpiz_languages/sh_zpiz_language_fr.lua
	trace: addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:30: in function 'LoadFiles'
	addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:62: in function 'Initialize'
	addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:115: in function <addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:83>
]]

/*
    Addon id: e226f4ba-3ec8-468a-b615-dd31f974c7f7
    Version: v2.5.5 (stable)
*/

zpiz = zpiz or {}
zpiz.language = zpiz.language or {}

if (zpiz.config.SelectedLanguage == "fr") then
    zpiz.language.VGUI_Recipe = "Recettes"
    zpiz.language.VGUI_RecipeBakeTime = "Temps de cuisson:"
    zpiz.language.VGUI_RecipeProfit = "Profit:"
    zpiz.language.VGUI_ShopTitle = "Magasin d'ingrédients"
    zpiz.language.Customer_ServPizza_good = "Merci !"
    zpiz.language.Customer_ServPizza_bad = "C'est brulé mais je la prends quand même."
    zpiz.language.Customer_Pays = "Pizza vendue !"
    zpiz.language.FridgeShop_NoMoney = "Vous n'avez pas assez d'argent !"
    zpiz.language.FridgeShop_BoughtItem = "Vous avez acheté un/une $ItemName pour $ItemPrice"
    zpiz.language.FridgeShop_LimitReached = "Vous avez atteint la limite d'ingrédient!"
    zpiz.language.OpenSign_open = "Ouvert au business"
    zpiz.language.OpenSign_closed = "Fermé"
    zpiz.language.OpenSign_Revenue = "Revenue: "
    zpiz.language.OpenSign_RevenueMessage = "Vos revenus jusqu'à maintenant sont "
    zpiz.language.Oven_PizzaBaking = "Cuisson..."
    zpiz.language.Oven_PizzaReady = "Appuyez sur ´Utiliser´ pour retirer la pizza"
    zpiz.language.Oven_PizzaBurned = "Brûlé !"
    zpiz.language.PizzaConsum_Good = {"Délicieux !"}
    zpiz.language.PizzaConsum_Bad = {"Elle peut avoir un mauvais goût"}
    zpiz.language.Pizza_Ready = "Une pizza est prête !"
    zpiz.language.Pizza_Burned = "Une pizza vient de brûler !"
end
