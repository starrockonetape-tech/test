--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_medic/lua/lyg_medic/client/cl_hud.lua
	trace: addons/lyg_medic/lua/autorun/loader_ep_lyg_medic.lua:8: in function 'ClientFile'
	addons/lyg_medic/lua/autorun/loader_ep_lyg_medic.lua:38: in main chunk
]]

local targetPlayer = nil

surface.CreateFont("GothamBold_SAMU", {
	font = "Gotham Bold",
	size = 16,
	weight = 700,
})
surface.CreateFont("GothamBold_SAMU_big", {
	font = "Gotham Bold",
	size = 20,
	weight = 700,
})


hook.Add("HUDPaint", "HUDPaint.LYGSAMUHudinfoPlayer", function()
	if not EP.Medic.Config.TEAM[team.GetName(LocalPlayer():Team())] or not EP.Medic.Config.TEAMGM[team.GetName(LocalPlayer():Team())] then return end
	local trace = util.TraceLine({
		start = ply:EyePos(),
		endpos = ply:EyePos() + ply:EyeAngles():Forward() * 80,
		filter = ply
	})

	if IsValid(trace.Entity) and trace.Entity:IsPlayer() and trace.Entity:Health() < 100 then
		targetPlayer = trace.Entity
		if IsValid(targetPlayer) then
			local pos = targetPlayer:GetPos():ToScreen()
			local w = ScrW()/2
			local h = ScrH()/2
			local borderRadius = 6
			local useKey = (input.LookupBinding("+use") or "E"):upper()

			draw.RoundedBox(borderRadius, w-100, h, 200, 40, Color(50, 50, 50, 200))
			draw.RoundedBoxEx(borderRadius, w-100, h+35, 200, 6, Color(15, 187, 255), false, false, true, true)
			if (trace.Entity:Health() > 50)then
				draw.SimpleText("Blessé Légèrement", "GothamBold_SAMU_big", w,  h+17.5, color_whites, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
			else 
				draw.SimpleText("Gravement Blessé", "GothamBold_SAMU_big", w,  h+17.5, color_whites, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

				draw.RoundedBox(borderRadius, w-145, h+ 80, 290, 30, Color(50, 50, 50, 200))
				draw.RoundedBoxEx(borderRadius, w-145, h+80, 6, 30, Color(15, 187, 255), true, false, true, false)
				
				draw.SimpleText(("[%s] pour commancer a soigner"):format(useKey), "GothamBold_SAMU", w,  h+93.5, color_whites, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
			end
		end
	end
end)
