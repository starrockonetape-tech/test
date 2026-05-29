--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_camo/lua/lyg_camo/client/modules/camo_inv.lua
	trace: addons/lyg_camo/lua/lyg_camo/client/cl_menu.lua:2: in main chunk
	[C]: in function 'include'
	addons/lyg_camo/lua/autorun/loader_ep_lyg_camo.lua:28: in function 'loadFiles'
	addons/lyg_camo/lua/autorun/loader_ep_lyg_camo.lua:39: in main chunk
]]

local buttonWidth = 80
local buttonHeight = 80
local buttonSpacing = 14
local maxButtonsPerLine = 5
local startX = 14
local startY = 50

local function main(container)
	local currentX = startX
	local currentY = startY
	


	for index, data in pairs(EPCamo.Config.Camo) do
		local camoModel = data["model"]
		local xOffset = (index - 1) % maxButtonsPerLine * (buttonWidth + buttonSpacing)
		local yOffset = math.floor((index - 1) / maxButtonsPerLine) * (buttonHeight + buttonSpacing)

		LYGUI.buttonModelMat(container, startX + xOffset, startY + yOffset, buttonWidth, buttonHeight, data["camo"], data["rarity"], Color(75, 75, 75, 166), function()
			
			local wep = ply:GetActiveWeapon():GetClass() 
			local skins = 0
			if not EPCamo.Config.Skins[wep] == nil then 
				skins = EPCamo.Config.Skins[wep]
			end
			net.Start("EP:Camo")
				net.WriteUInt(1, 6)
				net.WriteString(data["name"])
				net.WriteUInt(skins, 2)
			net.SendToServer()

			LYGUI.sendNotification("Vous venez d'équiper le camo :" .. data["name"], Color(223, 89, 27))
		end)

		if index % maxButtonsPerLine == 0 then
			currentX = startX
			currentY = currentY + buttonHeight + buttonSpacing
		else
			currentX = currentX + buttonWidth + buttonSpacing
		end
	end

	container.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, Color(34, 34, 34, 218))
		draw.DrawText("Vos skins d'armes", LYGUI.getFont(12), 25, 12, Color(255, 255, 255))
	end
end

return {
	icon = "materials/staffs/weapons.png",
	func = main
}