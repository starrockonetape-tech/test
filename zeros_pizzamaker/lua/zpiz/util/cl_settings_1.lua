--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_pizzamaker/lua/zpiz/util/cl_settings.lua
	trace: addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:43: in function 'LoadFiles'
	addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:67: in function 'Initialize'
	addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:115: in function <addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:83>
]]

/*
    Addon id: e226f4ba-3ec8-468a-b615-dd31f974c7f7
    Version: v2.5.5 (stable)
*/

if not CLIENT then return end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

hook.Add("AddToolMenuCategories", "zpiz_CreateCategories", function()
	spawnmenu.AddToolCategory("Options", "zpiz_options", "PizzaMaker")
end)

hook.Add("PopulateToolMenu", "zpiz_PopulateMenus", function()
	spawnmenu.AddToolMenuOption("Options", "zpiz_options", "zpiz_Admin_Settings", "Admin Settings", "", "", function(CPanel)
		zclib.Settings.OptionPanel("Public Setup", nil, Color(179, 135, 84, 255), zclib.colors["ui02"], CPanel, {
			[1] = {
				name = "Save",
				class = "DButton",
				cmd = "zpiz_save"
			},
			[2] = {
				name = "Remove",
				class = "DButton",
				cmd = "zpiz_remove"
			}
		})
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

		zclib.Settings.OptionPanel("Pizza", nil, Color(179, 135, 84, 255), zclib.colors["ui02"], CPanel, {
			[1] = {
				name = "Spawn All",
				class = "DButton",
				cmd = "zpiz_pizza_all"
			},
		})
	end)

                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

end)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- e48b1083496b9fae0c07c01af15e05960544746fa993fa98ea7255ce16f57372
