--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_goldwasher/lua/entities/zgw_bucket_follow/cl_init.lua
	trace: [C]
]]

/*
    Addon id: fc93877c-2829-457a-90c5-e9b83cb3a3e8
    Version: v1.1.5 (stable)
*/

include("shared.lua")

function ENT:Initialize()
	self.HasEffect = false
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 4facbe9c2c330f6d4909153c5b13d5893553aa25685283361b572adeedc27bc2

function ENT:DrawTranslucent()
	self:Draw()
end

function ENT:Draw()
	self:DrawModel()
	if zclib.Convar.Get("zclib_cl_drawui") == 1 and zclib.util.InDistance(LocalPlayer():GetPos(), self:GetPos(), 500) then
		self:DrawInfo()
	end
end

function ENT:DrawInfo()
	local ang = Angle(0, LocalPlayer():EyeAngles().y - 90, 90)
	local pos = self:LocalToWorld(Vector(0, 0, 30))

	if self:GetFollow() then
		pos = self:LocalToWorld(Vector(-9, 0, 9))
		ang = self:LocalToWorldAngles(Angle(0, -90, 90))
		local vel = self:GetVelocity()
		vel = vel:Length()

		cam.Start3D2D(self:LocalToWorld(Vector(-20, 0, 60)), self:LocalToWorldAngles(Angle(0, -90, 90)), 0.1)
			if vel > 50 then
				surface.SetDrawColor(zgw.default_colors["black01"])
				surface.SetMaterial(zgw.default_materials["bucket_follow"])
				surface.DrawTexturedRect(-150, -150, 300, 300)
			else
				surface.SetDrawColor(zgw.default_colors["black01"])
				surface.SetMaterial(zgw.default_materials["bucket_idle"])
				surface.DrawTexturedRect(-150, -150, 300, 300)
			end
		cam.End3D2D()
	end

	cam.Start3D2D(pos, ang, 0.1)
		draw.RoundedBox(10, -70, -45, 140, 90, zgw.default_colors["black03"])
		draw.SimpleText(self:GetGoldRatio() .. "%", zclib.GetFont("zclib_font_big"), 0, -20, zgw.default_colors["gold"], TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		draw.SimpleText(self:GetDirt() .. zgw.config.UoM, zclib.GetFont("zclib_font_big"), 0, 15, zgw.default_colors["dirt"], TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	cam.End3D2D()
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 39350e8cd2ff69783bd74a83de8053cb76fb3be04aefe386381d80776547757a

function ENT:Think()
	/*
	THAS JUST FUCKING CANCER, THANK GOD ITS NOT IN THE FINAL VERSION
	local vel = self:GetVelocity()
	vel = vel:Length()
	zclib.util.LoopedSound(self, "zgw_chicken", self:GetFollow() and vel > 50)
	*/
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 39350e8cd2ff69783bd74a83de8053cb76fb3be04aefe386381d80776547757a

	if zclib.util.InDistance(LocalPlayer():GetPos(), self:GetPos(), 300) then
		if self:GetFollow() then
			if self.HasEffect == false then
				self.HasEffect = true
				zclib.Effect.ParticleEffectAttach("zgw_fire",PATTACH_POINT_FOLLOW, self, 1)
			end
		else
			if self.HasEffect == true then
				self.HasEffect = false
				self:StopParticles()
			end
		end
	else
		if self.HasEffect == true then
			self.HasEffect = false
			self:StopParticles()
		end
	end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function ENT:OnRemove()
	self:StopSound("zgw_chicken")
end
