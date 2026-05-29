--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_growop2/lua/zgo2/joint/cl_joint.lua
	trace: addons/zeros_growop2/lua/autorun/zgo2_load.lua:44: in function 'LoadFiles'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:128: in function 'Initialize'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:191: in function <addons/zeros_growop2/lua/autorun/zgo2_load.lua:160>
]]

/*
    Addon id: 64edeaec-8955-454a-aac4-1d19d72ee4af
    Version: v1.6.4 (stable)
*/

zgo2 = zgo2 or {}
zgo2.Joint = zgo2.Joint or {}
zgo2.Joint.List = zgo2.Joint.List or {}

/*

	Bongs are used to smoke da weed

*/
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 4ad90722fb4e69a385911ef52bdc190897cfd7da1dc360107bcfed72f39429cf

function zgo2.Joint.Initialize(Joint)
	Joint:SetHoldType(Joint.HoldType)
	Joint.LastWeed = -1
	Joint.LastWeedAmount = -1
	Joint.WeedLevel = -1
end

function zgo2.Joint.DrawHUD(Joint)
	local weed = Joint:GetWeedID()
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

	if Joint.LastWeed ~= weed then
		Joint.LastWeed = weed

		if Joint.LastWeed ~= -1 then
			Joint.WeedLevel = Joint:GetWeedAmount()
		end
	end

	local weed_amount = Joint:GetWeedAmount()
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- a16625da4881422ce6e73af668b92cf7ce2c302565d145913781c8d4735dcaa7

	if Joint.LastWeedAmount ~= weed_amount then
		Joint.LastWeedAmount = weed_amount
	end

	if Joint.LastWeed ~= -1 then
		Joint.WeedLevel = Joint.WeedLevel - 2 * FrameTime()
		Joint.WeedLevel = math.Clamp(Joint.WeedLevel, Joint.LastWeedAmount, zgo2.config.DoobyTable.WeedPerJoint)
		local width = (315 / zgo2.config.DoobyTable.WeedPerJoint) * Joint.WeedLevel
		draw.RoundedBox(5, 800 * zclib.wM, 1027 * zclib.hM, 320 * zclib.wM, 45 * zclib.hM, zclib.colors[ "black_a100" ])
		draw.RoundedBox(5, 803 * zclib.wM, 1029 * zclib.hM, width * zclib.wM, 41 * zclib.hM, zgo2.Plant.GetColor(weed))
		draw.SimpleText(zgo2.Plant.GetName(weed), zclib.GetFont("zclib_font_medium"), 960 * zclib.wM, 1065 * zclib.hM, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_BOTTOM)
	end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function zgo2.Joint.Think(Joint)
	zclib.util.LoopedSound(LocalPlayer(), "zgo2_joint_loop", Joint:GetIsSmoking())
end

function zgo2.Joint.Holster(Joint)
	if IsValid(LocalPlayer()) then
		LocalPlayer():StopSound("zgo2_joint_loop")
	end
end

function zgo2.Joint.OnRemove(Joint)
	if IsValid(LocalPlayer()) then
		LocalPlayer():StopSound("zgo2_joint_loop")
	end
end
