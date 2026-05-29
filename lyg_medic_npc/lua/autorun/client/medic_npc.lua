--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_medic_npc/lua/autorun/client/medic_npc.lua
	trace: [C]
]]

surface.CreateFont("Infra30", {
	font = "Nunito",
	size = 30,
	weight = 500,
	antialias = true,
})

local sW, sH = ScrW(), ScrH()

local white = color_white
local border = Color(227, 230, 240)

local blue = Color(78, 115, 223)
local red = Color(231, 74, 59)

local gray100 = Color(248, 249, 252)
local gray500 = Color(183, 185, 204)

local orange = Color(236, 137, 6)
local grey113 = Color(29, 29, 29, 113)


local frame

local function createMedicMenu()
	local ent = net.ReadEntity()

	frame = vgui.Create("DFrame")

	local frameHeight = sH / 5
	frame:SetSize(sW / 4, frameHeight)
	frame:SetTitle("")
	frame:SetDraggable(false)
	frame:Center()
	frame:ShowCloseButton(false)
	frame:MakePopup()

	local headerHeight = math.floor(frameHeight * .2 - 1)

	surface.SetFont("Infra30")
	local _, headerTextHeight = surface.GetTextSize("")
	local headerTextMargin = (headerHeight - headerTextHeight) / 2

	frame.Paint = function(_, w, h)
		draw.RoundedBoxEx(8, 5, 0, w, h, grey113,false,true,false,true)
		draw.RoundedBoxEx(5, 0, 0, 7, h, orange,true,false,true,false)


		surface.SetFont("Infra30")
		surface.SetTextColor(orange)
		surface.SetTextPos(headerHeight / 2, headerTextMargin)
		surface.DrawText("Médecin")
	end

	frame:DockPadding(headerHeight, headerHeight * 1.25, headerHeight, headerHeight)

	local function createButton(text, color, DoClick)
		local btn = vgui.Create("DButton", frame)
		btn:SetHeight(headerHeight * .75)
		btn:SetFont("Infra30")
		btn:SetTextColor(white)
		btn:SetText(text)
		btn:DockMargin(0, headerHeight / 3, 0, 0)
		btn:Dock(TOP)

		btn.Paint = function(self, w, h)
			draw.RoundedBox(5, 0, 0, w, h, color)
		end

		btn.DoClick = DoClick
	end

	createButton("Se soigner", red, function()
		net.Start("medic_npc")
		net.WriteEntity(ent)
		net.WriteBool(true)
		net.SendToServer()

		frame:Remove()
	end)

	createButton("Prendre un kevlar" , blue, function()
		net.Start("medic_npc")
		net.WriteEntity(ent)
		net.SendToServer()

		frame:Remove()
	end)

	createButton("Rien, merci", gray500, function()
		if not IsValid(frame) then return end
		frame:Remove()
	end)
end

net.Receive("medic_npc", createMedicMenu)
