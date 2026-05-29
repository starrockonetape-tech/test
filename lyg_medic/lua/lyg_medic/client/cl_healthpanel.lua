--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_medic/lua/lyg_medic/client/cl_healthpanel.lua
	trace: addons/lyg_medic/lua/autorun/loader_ep_lyg_medic.lua:8: in function 'ClientFile'
	addons/lyg_medic/lua/autorun/loader_ep_lyg_medic.lua:36: in main chunk
]]


///////////////////////////////////
//	  Panel
//////////////////////////////////

local orange = Color(255, 138, 8)
local boxcolor = Color(37, 37, 37, 234)
local targetp = nil

local function createButton(parent, x, y, width, height, text, font, color, hoverColor, clickAction)
	local button = vgui.Create("DButton", parent)
	button:SetPos(x, y)
	button:SetSize(width, height)
	button:SetText(text)
	button:SetFont(font)

	button.Paint = function(self, w, h)
		if self:IsHovered() then
			draw.RoundedBox(6, 0, 0, w, h, hoverColor)
		else
			draw.RoundedBox(6, 0, 0, w, h, color)
		end
	end

	button:SetTextColor(Color(255, 255, 255))
	button.DoClick = clickAction

	return button
end

local function createBlood(parent, x, y, width, height, clickAction)
	local button = vgui.Create("DButton", parent)
	button:SetPos(x, y)
	button:SetSize(width, height)
	button:SetText("")

	local bloodMaterial = Material("medic/sang.png")
	local stringMaterial = Material("medic/cicatrice.png")
	local isClicked = false
	print(isClicked)

	local randomAngle = math.random(0, 360)
	button.Paint = function(self, w, h)
		if not isClicked then
			surface.SetDrawColor(255, 255, 255, 255)
			surface.SetMaterial(bloodMaterial)
			surface.DrawTexturedRect(0, 0, w, h)
		else
			surface.SetDrawColor(255, 255, 255, 255)
			surface.SetMaterial(stringMaterial)
			surface.DrawTexturedRectRotated(w / 2, h / 2, h, w, randomAngle)
		end
	end

	button:SetTextColor(Color(255, 255, 255))

	button.DoClick = function()
		if not isClicked then
			isClicked = true
			surface.PlaySound("epmedic/scissors.mp3")
			net.Start("LYGSAMUHeal")
				net.WriteEntity(targetp)
			net.SendToServer()

			button:SetEnabled(false)
		end
	end

	return button
end





local function MedicBloodFrame()
	local frame = vgui.Create("DFrame")
	frame:SetSize(750, 750)
	frame:SetTitle("")
	frame:Center()
	frame:MakePopup()
	frame:ShowCloseButton(false)

	frame.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, boxcolor)
		draw.RoundedBoxEx(6, 0, 0, 8, h, orange, true, false, true, false)
	end

	local closeButton = createButton(frame, frame:GetWide() - 45, 10, 35, 35, "X", "EP_Title_Panel", orange, Color(174, 99, 0), function()
		frame:Close()
	end)

	local image = vgui.Create("DImage", frame)
	image:SetSize(275, 700)
	image:Center()
	image:SetMaterial(Material("materials/medic/corp.png"))

	local bloodPositions = {
		{frame:GetWide() / 2, frame:GetWide() / 2},
		{frame:GetWide() / 2 + 65, frame:GetWide() / 2 - 80},
		{frame:GetWide() / 2 - 40, frame:GetWide() / 2 - 140},
		{frame:GetWide() / 2 - 120, frame:GetWide() / 2 - 10},
		{frame:GetWide() / 2 - 20, frame:GetWide() / 2 - 200},
		{frame:GetWide() / 2 - 50, frame:GetWide() / 2 + 200},
		{frame:GetWide() / 2 - 60, frame:GetWide() / 2 - 210},
		{frame:GetWide() / 2 - 70, frame:GetWide() / 2 - 200}
	}

	for i = #bloodPositions, 2, -1 do
		local j = math.random(i)
		bloodPositions[i], bloodPositions[j] = bloodPositions[j], bloodPositions[i]
	end

	for i = 1, 5 do
		local blood = createBlood(frame, bloodPositions[i][1], bloodPositions[i][2], 35, 35)
	end
	
	return frame
end

-- local function MedicBoneFrame()
--	 local framebone = vgui.Create("DFrame")
--	 framebone:SetSize(750, 750)
--	 framebone:SetTitle("")
--	 framebone:Center()
--	 framebone:MakePopup()
--	 framebone:ShowCloseButton(false)

--	 framebone.Paint = function(self, w, h)
--		 draw.RoundedBox(6, 0, 0, w, h, boxcolor)
--		 draw.RoundedBoxEx(6, 0, 0, 8, h, orange, true, false, true, false)
--	 end

--	 local closeButton = createButton(framebone, framebone:GetWide() - 45, 10, 35, 35, "X", "EP_Title_Panel", orange, Color(174, 99, 0), function()
--		 framebone:Close()
--	 end)

--	 local image = vgui.Create("DImage", framebone)
--	 image:SetSize(275, 700)
--	 image:Center()
--	 image:SetMaterial(Material("materials/medic/corp.png"))

--	 return framebone
-- end

net.Receive("LYGSAMUSurgery", function()
	local targetPlayer = net.ReadEntity()
	if IsValid(targetPlayer) then
		targetp = targetPlayer
		MedicBloodFrame()
		-- MedicBoneFrame()
	end
end)












////////////////////////////////////////////////



