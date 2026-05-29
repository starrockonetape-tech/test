--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_camo/lua/lyg_camo/client/modules/camo_shop.lua
	trace: addons/lyg_camo/lua/lyg_camo/client/cl_menu.lua:3: in main chunk
	[C]: in function 'include'
	addons/lyg_camo/lua/autorun/loader_ep_lyg_camo.lua:28: in function 'loadFiles'
	addons/lyg_camo/lua/autorun/loader_ep_lyg_camo.lua:39: in main chunk
]]



local function main(container)

	container.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, Color(34, 34, 34, 218))
		draw.DrawText("Boutique de skins", LYGUI.getFont(12), 25, 12, Color(255, 255, 255))
	end
end

return {
	icon = "materials/icons/lygmarket.png",
	func = main
}