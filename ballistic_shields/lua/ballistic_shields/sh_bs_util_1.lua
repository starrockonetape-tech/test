--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ballistic_shields/lua/ballistic_shields/sh_bs_util.lua
	trace: addons/ballistic_shields/lua/bs_config.lua:1: in main chunk
	[C]: in function 'include'
	addons/ballistic_shields/lua/ballistic_shields/cl_bs_util.lua:2: in main chunk
	[C]: in function 'include'
	addons/ballistic_shields/lua/autorun/ballistic_shields_loader.lua:11: in main chunk
]]

bshields = bshields or {}
bshields.config = bshields.config or {}

bshields.shields = {
	{
		[1] = {
			["angles"] = Angle(4,6,-14),
			["position"] = Vector(0,8,-1)
		},
		[2] = {
			["angles"] = Angle(6,6,-12),
			["position"] = Vector(8,10,-4)
		},
		[3] = {
			["angles"] = Angle(-3,7,-16),
			["position"] = Vector(-1,4,-3)
		}
	},
	{
		[1] = {
			["angles"] = Angle(-12,0,0),
			["position"] = Vector(6,-4,-8)
		},
		[2] = {
			["angles"] = Angle(-12,0,0),
			["position"] = Vector(16,-3,-12)
		},
		[3] = {
			["angles"] = Angle(-12,0,0),
			["position"] = Vector(6,-3,-12)
		}
	},
	{
		[1] = {
			["angles"] = Angle(70,78,-16),
			["position"] = Vector(1,-7,-13)
		},
		[2] = {
			["angles"] = Angle(70,78,-16),
			["position"] = Vector(1,-6,-22)
		},
		[3] = {
			["angles"] = Angle(70,78,-16),
			["position"] = Vector(1,-8,-12)
		}
	}
}
