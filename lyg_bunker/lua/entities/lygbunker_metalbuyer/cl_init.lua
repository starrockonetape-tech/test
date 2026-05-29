--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_bunker/lua/entities/lygbunker_metalbuyer/cl_init.lua
	trace: [C]
]]

include("shared.lua")

local function RX(x) return LYGBunker.w / 1920 * x end
local function RY(y) return LYGBunker.h / 1080 * y end

function ENT:Draw()
	self:DrawModel()

	local pos = self:GetPos() + self:GetUp() * 80
	local ang = LocalPlayer():GetAngles()

	ang:RotateAroundAxis(ang:Forward(), 90)
	ang:RotateAroundAxis(ang:Right(), 90)

	cam.Start3D2D(pos, ang, 0.1)
		surface.SetDrawColor(LYGBunker:GetColor("alphagray"))
		surface.DrawRect(-RX(75), -RY(25), RX(150), RY(50))
		surface.SetDrawColor(LYGBunker:GetColor("orange"))
		surface.DrawRect(-RX(75), RY(20), RX(150), RY(5))
		draw.SimpleTextOutlined("Rico", LYGBunker:Font(), 0, 0, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER, 1, color_black)
	cam.End3D2D()
end