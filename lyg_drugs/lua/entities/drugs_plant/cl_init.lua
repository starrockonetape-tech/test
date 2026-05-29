--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_drugs/lua/entities/drugs_plant/cl_init.lua
	trace: [C]
]]

include("shared.lua")

surface.CreateFont("DrugsGB24", {
	font = "Gotham Bold",
	size = 27,
	weight = 1000,
	antialias = true
})



function ENT:Draw()

    if LocalPlayer():GetPos():DistToSqr(self:GetPos()) > (2000 * 2000) then
        return
    end
    self:DrawModel()

    local pos = self:GetPos() + self:GetUp() * 60
    local ang = LocalPlayer():GetAngles()

    ang:RotateAroundAxis(ang:Forward(), 90)
    ang:RotateAroundAxis(ang:Right(), 90)

    local nick = "Plantations de drogue"
    local font = "DrugsGB24"

    surface.SetFont(font)
    local _, textHeight = surface.GetTextSize("A")
    local textWidth = surface.GetTextSize(nick)

    local boxWidth = textWidth * 1.4
    local boxHeight = textHeight + 40

    cam.Start3D2D(pos, ang, 0.1)
        draw.RoundedBoxEx(4, -boxWidth / 2, -20, boxWidth, 40, Color(64, 64, 64, 113), true, true, false, false)
        draw.RoundedBoxEx(8, -boxWidth / 2, 20, boxWidth, 5, Color(255, 138, 8), false, false, true, true)
        draw.SimpleText(nick, font, 0, 0, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	cam.End3D2D()
	
end
