--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ws_cw/lua/cw/shared/grenadetypes/40mm_smoke.lua
	trace: addons/ws_cw/lua/autorun/cw_init.lua:6: in function 'loadFile'
	addons/ws_cw/lua/cw/shared/cw_grenadetypes.lua:137: in main chunk
	[C]: in function 'include'
	addons/ws_cw/lua/autorun/cw_init.lua:29: in main chunk
]]

local gren = {}
gren.name = "40mm_smoke"
gren.display = " - 40MM SMOKE"
gren.grenadeEntity = "cw_40mm_smoke"

function gren:fireFunc()
	if SERVER then
		CustomizableWeaponry.grenadeTypes.createGrenadeEntity(self, gren.grenadeEntity)
	end
end

CustomizableWeaponry.grenadeTypes:addNew(gren)