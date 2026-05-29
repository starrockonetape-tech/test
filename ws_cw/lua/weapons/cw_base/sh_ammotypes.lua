--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ws_cw/lua/weapons/cw_base/sh_ammotypes.lua
	trace: addons/ws_cw/lua/weapons/cw_base/shared.lua:87: in main chunk
]]

function CW_AddAmmoType(name)
	game.AddAmmoType({name = name,
	dmgtype = DMG_BULLET})
	
	if CLIENT then
		language.Add(name .. "_ammo", name .. " Ammo")
	end
end