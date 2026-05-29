--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_bunker/lua/entities/lygbunker_computer/cl_init.lua
	trace: [C]
]]

include("shared.lua")

surface.CreateFont("LYGScreenFont", {
	font = "Gotham Bold",
	size = 14,
})

function ENT:Draw()
	self:DrawModel()
	if self:GetPos():Distance(LocalPlayer():GetPos()) > 100 then return end

	local ENTPos = self:GetPos() + Vector(0, 0, 26)
	local ENTAng = self:GetAngles()
	ENTAng:RotateAroundAxis(ENTAng:Forward(), 0)
	ENTAng:RotateAroundAxis(ENTAng:Right(), 360)
	ENTAng:RotateAroundAxis(ENTAng:Up(), 0)

	cam.Start3D2D(ENTPos + ENTAng:Up() * 0.5, ENTAng, 0.5)

		surface.SetDrawColor(Color(255,255,255))
		surface.SetMaterial(Material("icons/bunker-gestion.png"))
		surface.DrawTexturedRect(-5, 47, 10, 10)

	cam.End3D2D()
end