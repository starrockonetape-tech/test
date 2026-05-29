--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_ac/lua/ep_ac/modules/cl_trigger.lua
	trace: addons/lyg_ac/lua/autorun/epac_autorun.lua:15: in function 'recursiveLoad'
	addons/lyg_ac/lua/autorun/epac_autorun.lua:21: in function 'recursiveLoad'
	addons/lyg_ac/lua/autorun/epac_autorun.lua:25: in main chunk
]]

local SwiftAC_CheckCV = {}
local BANANA_NAMESPACE,BANANA_CLASS = 0,1

local function no(b_reason, b_info) end

local function send_backup_message()
	net.Start("76561197960287930")
	net.WriteUInt(69, 8)
	net.SendToServer()
end

local function check_synced_convars()
	send_backup_message()
end

local function unsafe_player_ban(b_reason, b_info)
	check_synced_convars()
end

local function no3() end
local function check_synced_convars() end

local function no2() end
local function send_backup_message() end


hook.Add("InitPostEntity", "InitMePls", function()
	unsafe_player_ban("missing convar ")
end)
