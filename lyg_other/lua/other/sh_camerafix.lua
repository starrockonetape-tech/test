--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_other/lua/other/sh_camerafix.lua
	trace: addons/lyg_other/lua/autorun/lyg_other.lua:15: in function 'recursiveLoad'
	addons/lyg_other/lua/autorun/lyg_other.lua:34: in main chunk
]]

hook.Add("InitPostEntity", "makeCameraDestroyable", function()
	local ENT = scripted_ents.GetStored("gmod_cameraprop")

	local oldInit = ENT.t.Initialize
	function ENT.t.Initialize(self)
		oldInit(self)

		self:SetHealth(100)
	end

	function ENT.t.OnTakeDamage(self, dmginfo)
		self:TakePhysicsDamage(dmginfo)

		self:SetHealth(self:Health() - dmginfo:GetDamage())

		if self:Health() > 0 then return end

		local effectdata = EffectData()
		effectdata:SetOrigin(self:GetPos())
		util.Effect("Explosion", effectdata, true, true)

		SafeRemoveEntity(self)
	end

	hook.Remove("InitPostEntity", "makeCameraDestroyable")
end)