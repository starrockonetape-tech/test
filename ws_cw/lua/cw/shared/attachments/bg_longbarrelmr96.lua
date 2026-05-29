--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ws_cw/lua/cw/shared/attachments/bg_longbarrelmr96.lua
	trace: addons/ws_cw/lua/autorun/cw_init.lua:6: in function 'loadFile'
	addons/ws_cw/lua/cw/shared/cw_attachments.lua:358: in main chunk
	[C]: in function 'include'
	addons/ws_cw/lua/autorun/cw_init.lua:30: in main chunk
]]

local att = {}
att.name = "bg_longbarrelmr96"
att.displayName = "Long barrel"
att.displayNameShort = "Long"
att.isBG = true

att.statModifiers = {RecoilMult = 0.2,
AimSpreadMult = -0.2,
DrawSpeedMult = -0.2,
OverallMouseSensMult = -0.1,
DamageMult = 0.2}

if CLIENT then
	att.displayIcon = surface.GetTextureID("atts/longbarrel_revolver")
end

function att:attachFunc()
	self:setBodygroup(self.BarrelBGs.main, self.BarrelBGs.long)
	self:updateSoundTo("CW_MR96_FIRE_LONG", CustomizableWeaponry.sounds.UNSUPPRESSED)
end

function att:detachFunc()
	self:setBodygroup(self.BarrelBGs.main, self.BarrelBGs.short)
	self:restoreSound()
end

CustomizableWeaponry:registerAttachment(att)