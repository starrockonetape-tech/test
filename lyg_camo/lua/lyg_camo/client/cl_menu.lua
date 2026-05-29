--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_camo/lua/lyg_camo/client/cl_menu.lua
	trace: addons/lyg_camo/lua/autorun/loader_ep_lyg_camo.lua:28: in function 'loadFiles'
	addons/lyg_camo/lua/autorun/loader_ep_lyg_camo.lua:39: in main chunk
]]

local modules = {
	include("lyg_camo/client/modules/camo_inv.lua"),
	include("lyg_camo/client/modules/camo_shop.lua")
}

local buttonColor = Color(31, 31, 31, 185)
local buttonHoveredColor = Color(87, 87, 87, 180)

function EPCamo:OpenCamoMenu()
	local frame = vgui.Create("DFrame")
	frame:SetSize(580, 700)
	frame:SetTitle("")
	frame:SetPos(85, 80)
	frame:MakePopup()
	frame:ShowCloseButton(false)
	frame.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, Color(50, 50, 50, 200))
		draw.RoundedBox(0, 6, 70, 70, h - 70, Color(50, 50, 50, 150))
		draw.RoundedBox(6, 0, 0, w, 70, Color(50, 50, 50, 200))
		draw.RoundedBoxEx(6, 0, 0, 8, h, LYGUIColor(orange), true, false, true, false)
		draw.DrawText("Skins d'armes LYG", LYGUI.getFont(15), 25, 12, Color(255, 255, 255))
	end

	closeButton = LYGUI.button(frame, frame:GetWide() - 55, 15, 40, 40, "X", LYGUI.getFont(13), LYGUIColor(orange), Color(174, 99, 0), function()
		frame:Close()
	end)

	local container = frame:Add("DPanel")
	container:SetSize(485, 605)
	container:SetPos(85, 80)

	for i = 1, #modules do
		local module = modules[i]
		LYGUI.buttonIcons(frame, 17, 20 + i * 60, 50, 50, module.icon, buttonColor, buttonHoveredColor, function()
			container:Clear()
			module.func(container)
		end)
	end

	modules[1].func(container)
end


net.Receive("EP:CamoMenu", function()
	EPCamo:OpenCamoMenu()
end)
