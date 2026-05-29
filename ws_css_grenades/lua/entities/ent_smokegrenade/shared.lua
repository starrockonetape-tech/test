--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ws_css_grenades/lua/entities/ent_smokegrenade/shared.lua
	trace: addons/ws_css_grenades/lua/entities/ent_smokegrenade/cl_init.lua:1: in main chunk
]]

--ENT.Base = "base_entity"
ENT.Type = "anim"
ENT.PrintName = "SMOKE GRENADE"
ENT.Author = "WORSHIPPER"
ENT.Contact = ""
ENT.Purpose = ""
ENT.Instructions = ""

--[[---------------------------------------------------------
Remove
---------------------------------------------------------]]
function ENT:OnRemove()
end

--[[---------------------------------------------------------
PhysicsUpdate
---------------------------------------------------------]]
function ENT:PhysicsUpdate()
end

--[[---------------------------------------------------------
PhysicsCollide
---------------------------------------------------------]]
function ENT:PhysicsCollide(data, phys)
	if data.Speed > 150 then
		self.Entity:EmitSound(Sound("HEGrenade.Bounce"))
	end

	local impulse = -data.Speed * data.HitNormal * .2 + (data.OurOldVelocity * -.4)
	phys:ApplyForceCenter(impulse)
end