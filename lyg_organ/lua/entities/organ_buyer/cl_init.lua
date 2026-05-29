--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_organ/lua/entities/organ_buyer/cl_init.lua
	trace: [C]
]]

include("shared.lua")

function ENT:Draw()
	self:DrawModel()
	local pos = self:GetPos()
	local ang = self:GetAngles()
	ang:RotateAroundAxis(ang:Up(), 90)
	ang:RotateAroundAxis(ang:Forward(), 90)

	if LocalPlayer():GetPos():Distance(self:GetPos()) < 256 then
		cam.Start3D2D(pos + ang:Up(), Angle(0, LocalPlayer():EyeAngles().y - 90, 90), 0.25)
		draw.SimpleTextOutlined("Acheteur d'Organes", "HUDNumber5", 0, -325, Color(150, 0, 0, 200), TEXT_ALIGN_CENTER, TEXT_ALIGN_LEFT, 1, Color(25, 25, 25, 100))
		cam.End3D2D()
	end
end
