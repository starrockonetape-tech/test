--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_djtb/lua/entities/cars_buyer/cl_init.lua
	trace: [C]
]]

include("shared.lua")

function ENT:Draw()
	self:DrawModel()
	-- From WCD (this addons depends of it)

	if LocalPlayer():GetPos():DistToSqr(self:GetPos()) > 500000 then return end

	self.up = self.up or self:OBBMaxs().z + 6

	local pos = self:GetPos() + self:GetUp() * self.up
	local ang = LocalPlayer():GetAngles()
	ang:RotateAroundAxis(ang:Forward(), 90)
	ang:RotateAroundAxis(ang:Right(), 90)
	cam.Start3D2D(pos, ang, .1)
		draw.SimpleTextOutlined("Recéleur de voitures", "WCD::FontDealer", 0, 0, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER, 2, color_black)
	cam.End3D2D()
end