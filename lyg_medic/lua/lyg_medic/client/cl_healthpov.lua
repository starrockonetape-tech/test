--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_medic/lua/lyg_medic/client/cl_healthpov.lua
	trace: addons/lyg_medic/lua/autorun/loader_ep_lyg_medic.lua:8: in function 'ClientFile'
	addons/lyg_medic/lua/autorun/loader_ep_lyg_medic.lua:37: in main chunk
]]

net.Receive("LYGSAMUHealPov", function(len, ply)
		hook.Add("RenderScreenspaceEffects", "RedScreenEffect", function()
		local col = Color(255, 120, 120, 186) 
		DrawColorModify({
			["$pp_colour_addr"] = col.r / 255,
			["$pp_colour_addg"] = col.g / 255,
			["$pp_colour_addb"] = col.b / 255,
			["$pp_colour_brightness"] = 0,
			["$pp_colour_contrast"] = 1,
			["$pp_colour_colour"] = 1,
			["$pp_colour_mulr"] = 0,
			["$pp_colour_mulg"] = 0,
			["$pp_colour_mulb"] = 0
		})
		surface.PlaySound("epmedic/scissors.mp3")

	end)

	timer.Simple(1.5, function()
		hook.Remove("RenderScreenspaceEffects", "RedScreenEffect")
	end)
end)
