--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/enchanced-sweps/lua/autorun/client/bes_client.lua
	trace: [C]
]]

local taser_color = Color(255, 255, 255, 150)

local function blind()
	draw.RoundedBox(0, 0, 0, ScrW(), ScrH(), taser_color)
end

net.Receive("BES_TASERED", function()
	util.ScreenShake(vector_origin, 5, 100, 10, 5)

	hook.Add("HUDPaint", "BES_TASERED", blind)

	timer.Simple(10, function()
		hook.Remove("HUDPaint", "BES_TASERED")
	end)
end)