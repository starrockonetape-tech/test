--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_goldwasher/lua/entities/zgw_jar/cl_init.lua
	trace: [C]
]]

/*
    Addon id: fc93877c-2829-457a-90c5-e9b83cb3a3e8
    Version: v1.1.5 (stable)
*/

include("shared.lua")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

function ENT:Initialize()
end

function ENT:DrawTranslucent()
	self:Draw()
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 5fe487fb9242d8a4bfe4f2ad5f94c9c56743e3fe3d6b5657e9bee3dfa78c803e

function ENT:Draw()
	self:DrawModel()
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 39350e8cd2ff69783bd74a83de8053cb76fb3be04aefe386381d80776547757a

	if zclib.Convar.Get("zclib_cl_drawui") == 1 and zclib.util.InDistance(LocalPlayer():GetPos(), self:GetPos(), 300) then
		self:DrawInfo()
	end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

function ENT:DrawInfo()
	cam.Start3D2D(self:GetPos() + Vector(0, 0, 25), Angle(0, LocalPlayer():EyeAngles().y - 90, 90), 0.1)
		draw.SimpleText(self:GetGold() .. zgw.config.UoM, zclib.GetFont("zgw_font01"), 0, 0, zgw.default_colors["gold"], TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	cam.End3D2D()
end

function ENT:OnRemove()
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
