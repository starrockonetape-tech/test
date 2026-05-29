--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/svmod/lua/weapons/sv_spikestrip_spawner/cl_init.lua
	trace: [C]
]]

include("shared.lua")

function SWEP:DrawHUD()
	local owner = self:GetOwner()

	local tr = {}
	tr.start = owner:GetShootPos()
	tr.endpos = owner:GetShootPos() + 100 * owner:GetAimVector()
	tr.filter = {owner}
	local trace = util.TraceLine(tr)

	if trace.Hit and trace.HitNormal.z > 0.95 then
		local pos = trace.HitPos
		local ang = Angle(0, 90 + owner:EyeAngles().y, 0)

		cam.Start3D()
			render.SetColorMaterial()
			render.DrawBox(pos, ang, Vector(-10, -50, 0), Vector(10, 50, 5), Color(0, 255, 42, 100))
		cam.End3D()
	end
end

function SWEP:Initialize()
	self:SetWeaponHoldType("slam")
end
