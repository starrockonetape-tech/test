--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_other/lua/other/sit/cl_sit.lua
	trace: addons/lyg_other/lua/autorun/lyg_other.lua:23: in function 'recursiveLoad'
	addons/lyg_other/lua/autorun/lyg_other.lua:29: in function 'recursiveLoad'
	addons/lyg_other/lua/autorun/lyg_other.lua:34: in main chunk
]]

CreateClientConVar("sitting_disallow_on_me", "0", true, true)

local function ShouldAlwaysSit(ply)
	return hook.Run("ShouldAlwaysSit", ply)
end

hook.Add("KeyPress", "seats_use", function(ply, key)
	if not IsFirstTimePredicted() and not game.SinglePlayer() then return end
	if key ~= IN_USE then return end
	local walk = ply:KeyDown(IN_WALK) or ShouldAlwaysSit(ply)
	if not walk then return end
	RunConsoleCommand("sit")
end)