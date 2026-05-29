--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_yeastbeast/lua/entities/zyb_motor/cl_init.lua
	trace: [C]
]]

/*
    Addon id: 8bd4ed2c-510f-4d53-987d-80e5314f63a3
    Version: 1.1.8 (stable)
*/

include("shared.lua")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function ENT:Draw()
	self:DrawModel()
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 2c8e057e01593f9363520e635781489050fdd7a0c40f298e1fd04f46a701b6e2

function ENT:DrawTranslucent()
	self:Draw()
end

function ENT:Initialize()
	self.IsRunning = false
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- fffa2277bd964baf87a9249f9eba06e573e6425ca8b6fb8e5822a029936abbf1

function ENT:Think()
	if zyb.f.InDistance(LocalPlayer():GetPos(), self:GetPos(), 300) then
		local running = self:GetRunning()

		if self.IsRunning ~= running then
			self.IsRunning = running
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

			if self.IsRunning then
				zyb.f.PlayClientAnimation(self, "run", 1)
			else
				zyb.f.PlayClientAnimation(self, "idle", 1)
			end
		end
	else
		self.IsRunning = false
	end
	self:SetNextClientThink(CurTime())
	return true
end
