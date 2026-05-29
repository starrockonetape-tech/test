--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/load/sh_load.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:1: in main chunk
]]

mLogs = mLogs or {}
mLogs.root = "mlogs/"
mLogs.prefix = "mLogs 2"
mLogs.config = {}
mLogs.version = "2.1.13"

function mLogs.Print(str)
	if type(str) ~= "table" then
		MsgC(Color(255, 100, 0), "[" .. mLogs.prefix .. "] ", color_white, tostring(str) .. "\n")
	else
		for k, v in ipairs(str) do
			MsgC(Color(255, 100, 0), "[" .. mLogs.prefix .. "] ", color_white, tostring(k) .. "\t" .. tostring(v) .. "\n")
		end
	end
end

function mLogs.GetPlayerString(ply)
	if not IsValid(ply) then return "" end

	return ply:Name() .. "(" .. ply:SteamID() .. ")"
end

mLogs.Print("Starting mLogs 2! Version: " .. mLogs.version)