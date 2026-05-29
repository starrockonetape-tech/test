--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_event/lua/lyg_event/client/cl_menu.lua
	trace: addons/lyg_event/lua/autorun/loader_ep_lyg_event.lua:27: in function 'loadFiles'
	addons/lyg_event/lua/autorun/loader_ep_lyg_event.lua:39: in main chunk
]]


local buttonColor = Color(31, 31, 31, 185)
local buttonHoveredColor = Color(87, 87, 87, 180)
local backgroundcontainer = Color(31, 31, 31, 145)
surface.CreateFont("DermaDefaultBold.shadow", {
    font = "Tahoma", -- Police de base
    size = 13,
    weight = 700,    -- Gras
    antialias = true,
})

net.Receive("LYGEvent:OpenMenu", function()

	local frame = vgui.Create("DFrame")
	frame:SetSize(840, 600)
	frame:SetTitle("")
	frame:Center()
	frame:MakePopup()
	frame:ShowCloseButton(false)
	frame.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, Color(50, 50, 50, 200))
		draw.RoundedBox(6, 0, 0, w, 70, Color(50, 50, 50, 200))


		draw.RoundedBoxEx(6, 0, 0, 8, h, LYGUIColor(orange), true, false, true, false)

		draw.DrawText("Event Panel", LYGUI.getFont(15), 25, 12, Color(255, 255, 255))
	end

	closeButton = LYGUI.button(frame, frame:GetWide() - 55, 15, 40, 40, "X", LYGUI.getFont(11), LYGUIColor(orange), Color(174, 99, 0), function()
		frame:Close()
	end)

	local container = frame:Add("DPanel")
	container:SetSize(810, 600)
	container:SetPos(20, 80)
	container.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, Color(50, 50, 50, 200))
		draw.RoundedBox(6, 10, 10, 300, 220, backgroundcontainer)
		draw.DrawText("Bloquer une zone", LYGUI.getFont(8), 25, 18, Color(255, 255, 255))

		draw.RoundedBox(6, 350, 10, 450, 220, backgroundcontainer)
		draw.DrawText("Scoreboard", LYGUI.getFont(8), 515, 20, Color(255, 255, 255))

	end

	local buttonList = {
		{
			text = "Bloquer/Débloquer le Quartier Ri", posX = 20, posY = 50, width = 280, height = 50, onClick = function() 
				net.Start("LYGEvent:Event")
				net.WriteUInt(1, 6)
				net.SendToServer()
			end 
		},
		{ 
			text = "Bloquer/Débloquer le Chalet", posX = 20, posY = 110, width = 280, height = 50, onClick = function() print("Button 2 clicked!") 
			end
		},
		{
			text = "Activer/Désactiver", posX = 475, posY = 55, width = 200, height = 50, onClick = function() 
				net.Start("LYGEvent:Event")
				net.WriteUInt(10, 6)
				net.SendToServer()
			end
		},
		{ 
			text = "[Rouge] +1", posX = 470, posY = 115, width = 100, height = 40, onClick = function() 
				LYGEvent.teamPoints[1] = LYGEvent.teamPoints[1] + 1 
				net.Start("LYGEvent:Event")
				net.WriteUInt(11, 6)
				net.WriteUInt(LYGEvent.teamPoints[1], 5)
				net.WriteUInt(LYGEvent.teamPoints[2], 5)
				net.SendToServer()
			end 
		},
		{ text = "[Rouge] -1", posX = 470, posY = 165, width = 100, height = 40, onClick = function()
				LYGEvent.teamPoints[1] = LYGEvent.teamPoints[1] - 1 
				net.Start("LYGEvent:Event")
				net.WriteUInt(11, 6)
				net.WriteUInt(LYGEvent.teamPoints[1], 5)
				net.WriteUInt(LYGEvent.teamPoints[2], 5)
				net.SendToServer()
			end 
		},
		{ 
			text = "[Bleu] +1", posX = 580, posY = 115, width = 100, height = 40, onClick = function()
				LYGEvent.teamPoints[2] = LYGEvent.teamPoints[2] + 1 
				net.Start("LYGEvent:Event")
				net.WriteUInt(11, 6)
				net.WriteUInt(LYGEvent.teamPoints[1], 5)
				net.WriteUInt(LYGEvent.teamPoints[2], 5)
				net.SendToServer()
			end 
		},
		{ 
			text = "[Bleu] -1", posX = 580, posY = 165, width = 100, height = 40, onClick = function()
				LYGEvent.teamPoints[2] = LYGEvent.teamPoints[2] - 1 
				net.Start("LYGEvent:Event")
				net.WriteUInt(11, 6)
				net.WriteUInt(LYGEvent.teamPoints[1], 5)
				net.WriteUInt(LYGEvent.teamPoints[2], 5)
				net.SendToServer()
			end
		},
	}


	for _, buttonData in ipairs(buttonList) do
		local button = vgui.Create("DButton", container)
		button:SetPos(buttonData.posX, buttonData.posY)
		button:SetSize(buttonData.width, buttonData.height)
		button:SetText(buttonData.text)
		button:SetFont(LYGUI.getFont(6))
		button:SetTextColor(Color(255, 255, 255))
		button.Paint = function(self, w, h)
			if self:IsHovered() then
				draw.RoundedBox(6, 0, 0, w, h, buttonHoveredColor)
			else
				draw.RoundedBox(6, 0, 0, w, h, buttonColor)
			end
		end
		button.DoClick = buttonData.onClick
	end
end)

