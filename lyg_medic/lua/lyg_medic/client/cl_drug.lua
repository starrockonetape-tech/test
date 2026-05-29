--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_medic/lua/lyg_medic/client/cl_drug.lua
	trace: addons/lyg_medic/lua/autorun/loader_ep_lyg_medic.lua:8: in function 'ClientFile'
	addons/lyg_medic/lua/autorun/loader_ep_lyg_medic.lua:35: in main chunk
]]

surface.CreateFont("GothamBold_SAMU_Drugs_Big", {
	font = "Gotham Bold",
	size = 50,
	weight = 700,
})

surface.CreateFont("GothamBold_SAMU_Drugs_Text", {
	font = "Gotham Bold",
	size = 16,
	weight = 700,
})


net.Receive("LYGSAMUDrugScreen", function(len, ply)
	local drugs = net.ReadFloat()
	local drugs_time = 40
	local startTime = RealTime()
	local borderRadius = 6


	hook.Add("HUDPaint", "LYGDrugsOverlay", function()
		local col = Color(255, 120, 120, 90)
		local material = Material("medic/drugs/effect1.png")
		local drugName = ""

		if drugs == 1 then
			col = Color(52, 171, 48, 159) -- WEED
			drugName = "WEED"
		elseif drugs == 2 then
			col = Color(108, 61, 146, 149) -- LEAN
			drugName = "LEAN"
		elseif drugs == 3 then
			col = Color(63, 104, 118, 117) -- METH
			drugName = "METH"
		elseif drugs == 4 then
			col = Color(136, 165, 166, 135) -- COKAÏN
			material = Material("medic/drugs/effect2.png")
			drugName = "COKAÏN"
		elseif drugs == 5 then
			col = Color(8, 8, 8, 238) -- GHB
			drugName = "GHB"
		elseif drugs == 10 then
			col = Color(255, 255, 255, 238) -- GHB
			drugName = "Naloxone"
			hook.Remove("HUDPaint", "LYGDrugsOverlay")
		end

		surface.SetDrawColor(col)
		surface.DrawRect(0, 0, ScrW(), ScrH())

		local rotation = (RealTime() * 45) % 360 

		surface.SetMaterial(material)

		local size = 500 * (RealTime() - startTime)
		local halfSize = size / 2

		cam.Start2D() 
		surface.DrawTexturedRectRotated(ScrW() / 2, ScrH() / 2, size, size, rotation)
		cam.End2D()

		local text = "Vous êtes drogué pendant " .. math.ceil(drugs_time - (RealTime() - startTime)) .. " secondes (" .. drugName .. ")"

		draw.RoundedBox(borderRadius, ScrW() / 2-210, ScrH() - 100, 420, 30, Color(50, 50, 50, 200))
		draw.RoundedBoxEx(borderRadius, ScrW() / 2-210, ScrH() - 100, 6, 30, Color(15, 187, 255), true, false, true, false)
		
		draw.SimpleText(text, "GothamBold_SAMU_Drugs_Text", ScrW() / 2,  ScrH() - 85, color_whites, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

		if RealTime() - startTime > drugs_time then
			hook.Remove("HUDPaint", "LYGDrugsOverlay")
		end
	end)
	
end)
