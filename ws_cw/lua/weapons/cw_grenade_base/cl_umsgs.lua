--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ws_cw/lua/weapons/cw_grenade_base/cl_umsgs.lua
	trace: addons/ws_cw/lua/weapons/cw_grenade_base/shared.lua:6: in main chunk
]]

local function CW_Flashbanged(data)
	local intensity = data:ReadFloat()
	local duration = data:ReadFloat()
	
	LocalPlayer():cwFlashbang(intensity, duration)
end

usermessage.Hook("CW_FLASHBANGED", CW_Flashbanged)