--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_yeastbeast/lua/zerosyeastbeast/cl/zyb_highlight_cl.lua
	trace: addons/zeros_yeastbeast/lua/autorun/zyb_load.lua:34: in function 'LoadFile'
	addons/zeros_yeastbeast/lua/autorun/zyb_load.lua:43: in function 'LoadAllFiles'
	addons/zeros_yeastbeast/lua/autorun/zyb_load.lua:65: in function 'Initialize'
	addons/zeros_yeastbeast/lua/autorun/zyb_load.lua:82: in function <addons/zeros_yeastbeast/lua/autorun/zyb_load.lua:81>
]]

/*
    Addon id: 8bd4ed2c-510f-4d53-987d-80e5314f63a3
    Version: 1.1.8 (stable)
*/

if (not CLIENT) then return end
zyb = zyb or {}
zyb.f = zyb.f or {}
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

local zyb_LastHighlight = -1
local zyb_Halotable = {}
local trace
local traceEnt
function zyb.f.DrawHalo_Upgrades()
	if zyb.config.Upgrade.Cleaning then
		if CurTime() > zyb_LastHighlight then
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 2c8e057e01593f9363520e635781489050fdd7a0c40f298e1fd04f46a701b6e2

			zyb_Halotable = {}

			trace = LocalPlayer():GetEyeTrace()
			traceEnt = trace.Entity

			if IsValid(traceEnt) and traceEnt:GetClass() == "zyb_upgrade" and traceEnt:GetNoDraw() == false and traceEnt:GetIsDirty() and zyb.f.InDistance(LocalPlayer():GetPos(), traceEnt:GetPos(), 200) then
				table.insert(zyb_Halotable, traceEnt)
			end

			zyb_LastHighlight = CurTime() + 0.1
		end

                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 80c85496b94ade228d7f4fe1ff854926b332c8f91b045e7029515f4760873b04

		halo.Add(zyb_Halotable, HSVToColor(math.abs(math.sin(CurTime()) * 180), 1, 1), 5, 5, 5, true, true)
	end
end

hook.Add("PreDrawHalos", "zyb_AddHalos", zyb.f.DrawHalo_Upgrades)
