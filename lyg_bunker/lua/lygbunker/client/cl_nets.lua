--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_bunker/lua/lygbunker/client/cl_nets.lua
	trace: addons/lyg_bunker/lua/autorun/lygbunker_loader.lua:16: in function 'recursiveLoad'
	addons/lyg_bunker/lua/autorun/lygbunker_loader.lua:23: in function 'recursiveLoad'
	addons/lyg_bunker/lua/autorun/lygbunker_loader.lua:27: in main chunk
]]

net.Receive("LYGBunker:Mission", function()
	local mission = net.ReadString()
	if mission == "delivery" then
		local action = net.ReadUInt(2)

		if action == 1 then
			local msg = net.ReadString()
			local pos = net.ReadVector()

			hook.Add("HUDPaint", "LYGBunker:DeliveryMission", function()
				local screenPos = pos:ToScreen()
				draw.SimpleText(msg, LYGBunker:Font(), screenPos.x, screenPos.y, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
			end)
		elseif action == 2 then
			hook.Remove("HUDPaint", "LYGBunker:DeliveryMission")
		end
	end
end)

net.Receive("LYGBunker:BunkerAction", function()
	local action = net.ReadUInt(3)

	if action == 1 then
		local metal = net.ReadUInt(32)
		local missions = net.ReadTable()

		LYGBunker:OpenComputerMenu(missions, metal)
	elseif action == 2 then
		LYGBunker:OpenBuyBunkerMenu()
	elseif action == 3 then
		local minerUpgrade = net.ReadBool()
		LYGBunker:LeaveBunkerChoice(minerUpgrade)
	elseif action == 4 then
		local metal = net.ReadUInt(32)
		LYGBunker:OpenSellMetalMenu(metal)
	elseif action == 5 then
		LYGBunker:MakeLoadingScreen()
	elseif action == 6 then
		local metal = net.ReadUInt(32)
		LYGBunker:OpenCraftMenu(metal)
	elseif action == 7 then
		local rawmaterialmeth = (net.ReadUInt(16)/100)
		local meth = (net.ReadUInt(16)/100)
		LYGBunker:OpenBunkerGestion(rawmaterialmeth,meth)
	end
end)

net.Receive("LYGBunker:Meth", function()
	local action = net.ReadUInt(3)
	if action == 1 then
		local pos = net.ReadVector()
		local startTime = CurTime()

		local icon = Material("materials/icons/box.png")

		hook.Add("HUDPaint", "LYGBunker:MethRawMaterial", function()
			local screenPos = pos:ToScreen()
			local remainingTime = math.Round(startTime + 120 - CurTime(),0)

			surface.SetDrawColor(color_white)
			surface.SetMaterial(icon)
			surface.DrawTexturedRect(screenPos.x - 16, screenPos.y - 50, 32, 32)
			draw.SimpleText(remainingTime .. " sec", LYGBunker:Font(), screenPos.x, screenPos.y, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end)

	elseif action == 2 then
		hook.Remove("HUDPaint", "LYGBunker:MethRawMaterial")
	end
end)