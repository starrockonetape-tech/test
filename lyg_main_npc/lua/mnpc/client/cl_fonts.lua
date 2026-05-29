--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_main_npc/lua/mnpc/client/cl_fonts.lua
	trace: addons/lyg_main_npc/lua/autorun/main_npc_loader.lua:31: in function 'recursiveLoad'
	addons/lyg_main_npc/lua/autorun/main_npc_loader.lua:41: in function 'recursiveLoad'
	addons/lyg_main_npc/lua/autorun/main_npc_loader.lua:47: in main chunk
]]

local function createFonts()

	surface.CreateFont("MNPC:CircularBold1", {
		font = "Circular Std Bold",
		size = ScreenScale(10),
		weight = 200,
		antialias = true,
	})

	surface.CreateFont("MNPC:CircularBold2", {
		font = "Circular Std Bold",
		size = ScreenScale(20),
		weight = 500,
		antialias = true,
	})

    surface.CreateFont("MNPC:NPC", {
		font = "Circular Std Bold",
	    size = ScreenScale(50),
	})

end

createFonts()
hook.Add("OnScreenSizeChanged", "menu_npc:OnScreenSizeChanged", createFonts)