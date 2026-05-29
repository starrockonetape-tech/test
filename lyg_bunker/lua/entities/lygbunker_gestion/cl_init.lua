--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_bunker/lua/entities/lygbunker_gestion/cl_init.lua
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
	ENTAng:RotateAroundAxis(ENTAng:Right(), 270)
	ENTAng:RotateAroundAxis(ENTAng:Up(), 90)

	cam.Start3D2D(ENTPos + ENTAng:Up() * 0.3, ENTAng, 0.5)
		surface.SetDrawColor(Color(139,139,139))
		surface.DrawRect(-22,3,42,32)
		surface.SetDrawColor(Color(185,185,185))
		surface.SetMaterial(Material("icons/bunker-gestion.png"))
		surface.DrawTexturedRect(-6, 15, 10, 10)
	cam.End3D2D()
end