--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/darkrpmodification/lua/darkrp_customthings/categories.lua
	trace: gamemodes/darkrp/gamemode/libraries/modificationloader.lua:138: in function 'loadCustomDarkRPItems'
	gamemodes/darkrp/gamemode/libraries/modificationloader.lua:149: in function 'Call'
	gamemodes/darkrp/gamemode/cl_init.lua:57: in main chunk
]]

--[[-----------------------------------------------------------------------
Categories
---------------------------------------------------------------------------
The categories of the default F4 menu.

Please read this page for more information:
https://darkrp.miraheze.org/wiki/DarkRP:Categories

In case that page can't be reached, here's an example with explanation:

DarkRP.createCategory{
    name = "Citizens", -- The name of the category.
    categorises = "jobs", -- What it categorises. MUST be one of "jobs", "entities", "shipments", "weapons", "vehicles", "ammo".
    startExpanded = true, -- Whether the category is expanded when you open the F4 menu.
    color = Color(0, 107, 0, 255), -- The color of the category header.
    canSee = function(ply) return true end, -- OPTIONAL: whether the player can see this category AND EVERYTHING IN IT.
    sortOrder = 100, -- OPTIONAL: With this you can decide where your category is. Low numbers to put it on top, high numbers to put it on the bottom. It's 100 by default.
}


Add new categories under the next line!
---------------------------------------------------------------------------]]

-- Copyright © LiveYourGame, 2022

local color_white = color_white

local function createCategory(name, sortOrder)
    DarkRP.createCategory({
        name = name,
        categorises = "jobs",
        startExpanded = true,
        color = color_white,
        sortOrder = sortOrder,
    })
end

createCategory("Gouvernement", 10)
createCategory("Services secrets", 20)
createCategory("Gendarmerie", 30)
createCategory("Farm", 40)
createCategory("Banque", 50)
createCategory("Métiers de la rue", 60)
createCategory("Gangs / Gangsters", 70)
createCategory("Gangs / Mafia", 80)
createCategory("Gangs / Yakuzas", 90)
createCategory("Gangs / Braqueurs", 100)
createCategory("Gangs / Cartel", 110)
createCategory("Gangs / Crips", 120)
createCategory("Gangs / Bloods", 130)
createCategory("Services", 140)
createCategory("Drogues", 150)
createCategory("Autre", 160)
createCategory("Sécurité", 170)
createCategory("Staff", 180)
