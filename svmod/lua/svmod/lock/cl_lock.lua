--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/svmod/lua/svmod/lock/cl_lock.lua
	trace: addons/svmod/lua/autorun/svmod_loader.lua:28: in function 'RecursiveLoad'
	addons/svmod/lua/autorun/svmod_loader.lua:34: in function 'RecursiveLoad'
	addons/svmod/lua/autorun/svmod_loader.lua:38: in main chunk
]]

-- @class SVMOD
-- @clientside

-- Sets the lock of the vehicle driven by the player.
-- @tparam boolean result True to lock, false to unlock
function SVMOD:SetLockState(value)
	local Vehicle = LocalPlayer():GetVehicle()
	if not SVMOD:IsVehicle(Vehicle) or not Vehicle:SV_IsDriverSeat() then return end

	if not value then
		value = false
	end

	net.Start("SV_SetLockState")
	net.WriteBool(value)
	net.SendToServer()
end

-- Switch the lock of the vehicle driven by the player.
function SVMOD:SwitchLockState()
	local Vehicle = LocalPlayer():GetVehicle()
	if not SVMOD:IsVehicle(Vehicle) or not Vehicle:SV_IsDriverSeat() then return end

	net.Start("SV_SwitchLockState")
	net.SendToServer()
end