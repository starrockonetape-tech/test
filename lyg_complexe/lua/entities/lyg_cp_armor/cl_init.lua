--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/entities/lyg_cp_armor/cl_init.lua
	trace: [C]
]]

include("shared.lua")

ENT.RenderGroup = RENDERGROUP_TRANSLUCENT

function ENT:Draw()
	if not LYGComplexe.pData then return end
	if self:GetPos():Distance(LocalPlayer():GetPos()) > 600 then return end
		self:DrawModel()

		local pos = self:GetPos() + self:GetUp() * 54  + self:GetRight() * 0 + self:GetForward() * 7
		local ang = self:GetAngles() 

		ang:RotateAroundAxis(ang:Forward(), 90)
		ang:RotateAroundAxis(ang:Right(), 270)

		local entname = "Kevlar 175"
		local money = 0
		local font = EPLIB.Fonts.Get(10)
		local font2 = EPLIB.Fonts.Get(8)


		local boxWidth = 300
		cam.Start3D2D(pos, ang, 0.05)
			draw.RoundedBoxEx(4, -boxWidth / 2, -20, boxWidth, 40, Color(22, 22, 22, 211), true, true, false, false)
			draw.RoundedBoxEx(4, -boxWidth / 2, -20, boxWidth, 100, Color(64, 64, 64, 113), true, true, false, false)
			draw.RoundedBoxEx(8, -boxWidth / 2, -20, 5, 100, Color(255, 138, 8), true, false, true, false)
			draw.SimpleText(entname, font, 0, 0, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
			draw.SimpleText("[E] pour acheter (100.000€)", font2, 0, 45, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		cam.End3D2D()
end