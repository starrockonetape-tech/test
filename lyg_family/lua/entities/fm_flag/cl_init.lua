--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_family/lua/entities/fm_flag/cl_init.lua
	trace: [C]
]]

include("shared.lua")

local zoneColor = Color(255, 174, 0, 80)
local progressColor = Color(93, 194, 93)
local colorc = Color(111,219,89,239)
local colora200 = Color(0,0,0,200)
function ENT:Draw()
	if LocalPlayer():GetPos():DistToSqr(self:GetPos()) > 10000000 then return end
	self:DrawModel()
	self:DrawCaptureZone()
	self:DrawCaptureProgress()
end

function ENT:DrawCaptureZone()
	local radius = self.CaptureRadius or 300
	local center = self:GetPos() + Vector(0, 0, 2)
	local segments = 64

	render.SetColorMaterial()
	render.StartBeam(segments + 1)
	for i = 0, segments do
		local angle = (i / segments) * math.pi * 2
		local x = math.cos(angle) * radius
		local y = math.sin(angle) * radius
		local point = center + Vector(x, y, 0)
		render.AddBeam(point, 3, i / segments, zoneColor)
	end
	-- Ferme le cercle
	render.AddBeam(center + Vector(radius, 0, 0), 1, 1, zoneColor)
	render.EndBeam()
end

function ENT:DrawCaptureProgress()
	local pos = self:GetPos() + Vector(15, -15, 80)
	local ang = Angle(0, LocalPlayer():EyeAngles().y - 90, 90)

	local teamName = self:GetEPLibNWVar("Captur", "Personne")
	local progress = self:GetEPLibNWVar("Captur_time", 0)
	teamName = team.GetName(teamName)
	progress = math.Clamp(progress, 0, 1)

	cam.Start3D2D(pos, ang, 0.05)

	local boxW, boxH = 400, 120
	local barH = 20
	local padding = 10

	draw.RoundedBox(6, -boxW / 2, -boxH / 2, boxW, boxH, colora200)

	local title = (teamName ~= "Personne") and teamName or "Zone neutre"
	draw.SimpleText(title, EPLIB.Fonts.Get(15), 0, -boxH / 2 + padding, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)

	draw.RoundedBox(4, -boxW / 2 + padding, 10, boxW - padding * 2, barH, Color(50, 50, 50, 180))

	draw.RoundedBox(4, -boxW / 2 + padding, 10, (boxW - padding * 2) * progress, barH, progressColor)
	if not (LocalPlayer():GetPos():DistToSqr(self:GetPos()) > 30000) then
		EPLIB.UI.drawRoundedMaterial(-boxW / 2 + padding, 10, (boxW - padding * 2) * progress, barH, 6, EPLIB.Materials.Get("line_big_patern"), colorc,  450, 450)
	end
	draw.SimpleText(math.Round(progress * 100) .. "%", EPLIB.Fonts.Get(8), 0, 10 + barH / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

cam.End3D2D()

end
