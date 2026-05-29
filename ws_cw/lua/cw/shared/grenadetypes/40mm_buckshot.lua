--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ws_cw/lua/cw/shared/grenadetypes/40mm_buckshot.lua
	trace: addons/ws_cw/lua/autorun/cw_init.lua:6: in function 'loadFile'
	addons/ws_cw/lua/cw/shared/cw_grenadetypes.lua:137: in main chunk
	[C]: in function 'include'
	addons/ws_cw/lua/autorun/cw_init.lua:29: in main chunk
]]

local gren = {}
gren.name = "40mm_buckshot"
gren.display = " - 40MM BUCK"
gren.pelletCount = 20
gren.pelletDamage = 12
gren.spread = 0.03
gren.clumpSpread = 0.04
gren.fireSound = "CW_M203_FIRE_BUCK"
gren.allowSights = true

function gren:fireFunc()
	if self:filterPrediction() then
		self:FireBullet(gren.pelletDamage, gren.spread, gren.clumpSpread, gren.pelletCount)
	end
end

CustomizableWeaponry.grenadeTypes:addNew(gren)