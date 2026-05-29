--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ws_cw/lua/cw/shared/ammotypes/am_flechetterounds.lua
	trace: addons/ws_cw/lua/autorun/cw_init.lua:6: in function 'loadFile'
	addons/ws_cw/lua/cw/shared/cw_attachments.lua:365: in main chunk
	[C]: in function 'include'
	addons/ws_cw/lua/autorun/cw_init.lua:30: in main chunk
]]

local att = {}
att.name = "am_flechetterounds"
att.displayName = "Flechette rounds"
att.displayNameShort = "Flechette"

att.statModifiers = {ClumpSpreadMult = -0.15,
	DamageMult = -0.4}

if CLIENT then
	att.displayIcon = surface.GetTextureID("atts/flechetterounds")
	att.description = {{t = "Increases amount of rounds per shot to 20.", c = CustomizableWeaponry.textColors.POSITIVE}}
end

function att:attachFunc()
	self.Shots = 20
	self:unloadWeapon()
end

function att:detachFunc()
	self.Shots = self.Shots_Orig
	self:unloadWeapon()
end

CustomizableWeaponry:registerAttachment(att)