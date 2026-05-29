--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_shop/lua/lyg_shop/client/ui/pages/cl_unbox.lua
	trace: addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:7: in function 'ClientFile'
	addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:50: in main chunk
]]

LYGShop = LYGShop or {}
LYGShop.debug = LYGShop.debug or {}

local unboxFrame

LYGShop.config = LYGShop.config or {}
LYGShop.config.UnboxAnim = {
	Time = 5.5,	-- Temps total de l'animation (en secondes)
	MinTime = 4.2, -- Temps minimum de l'animation
	PreLoops = 24, -- Nombre de tours avant la récompense
	PostLoops = 2  -- Nombre de tours après la récompense
}

local function createUnboxFrame(boxID, targetItemID)

	if IsValid(unboxFrame) then
		unboxFrame:Close()
		unboxFrame = nil
	end

	local boxConfig = LYGShop.config.boxes[boxID]
	if not boxConfig then return end

	unboxFrame = vgui.Create("DFrame")
	unboxFrame:SetSize(ss(918), ss(540))
	unboxFrame:Center()
	unboxFrame:SetTitle("")
	unboxFrame:SetDraggable(true)
	unboxFrame:MakePopup()
	unboxFrame:ShowCloseButton(false)
	unboxFrame.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, Color(44, 44, 44))
		draw.RoundedBox(6, 0, 0, ss(918), ss(34), Color(27, 27, 27, 140))

		draw.SimpleText(LYGShop.config.boxes[boxID].name or "", EPLIB.Fonts.Get(5, "Gotham Bold", true), w / 2, ss(16), Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

	end


	LYGShop.debug.unboxFrame = unboxFrame
	-- LYGShop.frame:AlphaTo(0, 3)

	local list = boxConfig.items
	local count = #list
	if count == 0 then return end

	local cardW, cardH = ss(120), ss(160)
	local padding = ss(5)
	local visibleSlots = 7
	local totalWidth = (cardW + padding) * visibleSlots - padding

	local sliderX, sliderY = ss(25), ss(50)
	local sliderH = cardH + ss(40)

	local cratePanel = vgui.Create("DModelPanel", unboxFrame)
	cratePanel:SetSize(ss(441), ss(255))
	cratePanel:SetPos(ss(238), ss(272))
	cratePanel:SetModel(boxConfig.model or "models/jimmytxi/lyg/csgo_case/csgo_case.mdl")
	cratePanel:SetAnimated(false)
	cratePanel:SetFOV(75)
	cratePanel:SetColor(boxConfig.color or Color(255, 255, 255))
	cratePanel:SetCamPos(Vector(50, 30, 25))
	cratePanel:SetLookAt(Vector(0, 0, 15))
	cratePanel.Think = function(self)
		if not IsValid(self.Entity) then return end
		local ang = self.Entity:GetAngles()
		ang.y = (RealTime() * 60) % 360
		self.Entity:SetAngles(Angle(ang.p, ang.y, ang.r))
	end
	cratePanel:SetMouseInputEnabled(false)
	cratePanel:SetKeyboardInputEnabled(false)
	function cratePanel:LayoutEntity(ent)
		-- if IsValid(ent) then
		-- 	ent:SetAngles(ent:GetAngles())
		-- 	local seq = ent:LookupSequence("open")
		-- 	if seq and seq > 0 then
		-- 		if ent:GetSequence() ~= seq then
		-- 			ent:ResetSequence(seq)
		-- 		end
		-- 		ent:SetCycle((CurTime() % ent:SequenceDuration(seq)) / ent:SequenceDuration(seq))
		-- 	end
		-- end
	end

	timer.Simple(0.1, function()
		if not IsValid(cratePanel) then return end
		local ent = cratePanel.Entity
		if IsValid(ent) then
			local seq = ent:LookupSequence("open")
			if seq and seq > 0 then
				ent:ResetSequence(seq)
				ent:SetCycle(0)
				ent:SetPlaybackRate(1)
				cratePanel.LayoutEntity = function() end
				timer.Simple(ent:SequenceDuration(seq) / 1, function()
					if IsValid(ent) then
						local idleSeq = ent:LookupSequence("opened")
						if idleSeq and idleSeq > 0 then
							ent:ResetSequence(idleSeq)
							ent:SetCycle(1)
							ent:SetPlaybackRate(0)
						end
					end
				end)
			end
		end
	end)

	local animCfg = LYGShop.config.UnboxAnim
	local preLoops = math.max(2, math.floor(animCfg.PreLoops - count / 4))
	local postLoops = math.max(2, math.floor(animCfg.PostLoops - count / 8))

	local function weightedRandom(list)
		local total = 0
		for _, entry in ipairs(list) do
			total = total + entry[2]
		end

		local rnd = math.Rand(0, total)
		local cumulative = 0
		for _, entry in ipairs(list) do
			cumulative = cumulative + entry[2]
			if rnd <= cumulative then
				return entry[1]
			end
		end

		return list[1][1]
	end

	local carouselIDs = {}
	for i = 1, preLoops * count do
		table.insert(carouselIDs, weightedRandom(list))
	end

	table.insert(carouselIDs, targetItemID)

	for i = 1, postLoops * count do
		table.insert(carouselIDs, weightedRandom(list))
	end

	local positions = {}
	for i = 1, #carouselIDs do
		positions[i] = (i - 1) * (cardW + padding)
	end



	local function FindBaseIndex()
		for i = 1, count do
			if list[i][1] == targetItemID then
				return i
			end
		end
		return 1
	end

	local baseIdx = FindBaseIndex()
	local targetIndex = preLoops * count + 1


	local centerX = (totalWidth / 2) - (cardW / 2)
	local endOffset = centerX - positions[targetIndex]

	local clipPanel = vgui.Create("DPanel", unboxFrame)
	clipPanel:SetPos(sliderX, sliderY)
	clipPanel:SetSize(totalWidth, sliderH)

	clipPanel.Paint = function(self, w, h)
		draw.RoundedBox(4, 0, 0, w, h, Color(0, 0, 0, 150))
	end

	local overlayPanel = vgui.Create("DPanel", unboxFrame)
	overlayPanel:SetPos(sliderX, sliderY)
	overlayPanel:SetSize(totalWidth, sliderH)
	overlayPanel:SetZPos(1000) 
	overlayPanel.Paint = function(self, w, h)
		local triW, triH = ss(5), ss(200)
		local cx = w / 2
		local cy = h / 2
		surface.SetDrawColor(252, 88, 88)
		surface.DrawRect(cx - triW / 2, cy - triH / 2, triW, triH)
		
		local gradientW = ss(60)
		
		surface.SetDrawColor(252, 88, 88, 10)
		surface.SetMaterial(Material("gui/gradient"))
		surface.DrawTexturedRectRotated(cx - triW / 2 - gradientW / 2 + ss(1.5) , cy, gradientW, triH, 180)
		
		surface.SetDrawColor(252, 88, 88, 10)
		surface.SetMaterial(Material("gui/gradient"))
		surface.DrawTexturedRect(cx + triW / 2, cy - triH / 2, gradientW, triH)
	end

	clipPanel.CardContainers = {}

	for i, id in ipairs(carouselIDs) do
		local item = LYGShop.config.items[id]
		local container = vgui.Create("DPanel", clipPanel)
		container:SetSize(cardW, cardH)
		container:SetVisible(false)

		container.CardModel = nil
		container.IsModel = false

		container.Paint = function(self, w, h)
			local rarity = LYGShop.config.rarity[item.rarity] or { color = Color(80, 80, 80) }
			draw.RoundedBox(6, 0, ss(4), w, h - ss(4), rarity.color)
			draw.RoundedBox(6, 0, 0, w, h - ss(2), Color(46, 46, 46))

			EPLIB.UI.drawRoundedMaterial(0, 0, w, h - ss(2), 6, Material("gui/gradient_up"), ColorAlpha(rarity.color or Color(80,80,80), 80), w, h)

			draw.SimpleText(item.name or "", EPLIB.Fonts.Get(5, "Gotham Bold", true), w / 2, h - ss(20), Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

		end

		if item.type == "camo" and item.mat and item.mat ~= "" then
			local matPanel = vgui.Create("DImage", container)
			matPanel:SetSize(ss(80), ss(80))
			matPanel:SetPos(ss(20), ss(20))
			matPanel:SetImage(item.mat)
			container.CardModel = matPanel

		elseif (item.type == "car" or item.type == "other") and item.preview and item.preview.mdl then
			local mdlPanel = vgui.Create("DModelPanel", container)
			mdlPanel:SetSize(ss(80), ss(80))
			mdlPanel:SetPos(ss(20), ss(20))
			mdlPanel:SetModel(item.preview.mdl or item.mdl or "models/error.mdl")
			local cam = item.cam or { pos = Vector(0, 0, 0), ang = Angle(0, 0, 0), fov = 45 }
			mdlPanel:SetCamPos(cam.pos)
			mdlPanel:SetLookAng(cam.ang)
			mdlPanel:SetFOV(cam.fov)
			mdlPanel:SetAnimated(false)
			mdlPanel:SetMouseInputEnabled(false)
			mdlPanel:SetKeyboardInputEnabled(false)
			function mdlPanel:LayoutEntity(ent) end
			container.CardModel = mdlPanel
			container.IsModel = true

		elseif item.type == "dance" and item.preview and item.preview.anim then
			local mdlPanel = vgui.Create("DModelPanel", container)
			mdlPanel:SetSize(ss(80), ss(80))
			mdlPanel:SetPos(ss(20), ss(20))
			local playerModel = LocalPlayer():GetModel() or "models/player/wiltos.mdl"
			mdlPanel:SetModel(playerModel)
			mdlPanel:SetAnimated(true)
			local cam = item.cam or { pos = Vector(0, 0, 0), ang = Angle(0, 0, 0), fov = 45 }
			mdlPanel:SetCamPos(cam.pos)
			mdlPanel:SetLookAng(cam.ang)
			mdlPanel:SetFOV(cam.fov)
			mdlPanel:SetMouseInputEnabled(false)
			mdlPanel:SetKeyboardInputEnabled(false)
			timer.Simple(0, function()
				local ent = mdlPanel.Entity
				if IsValid(ent) then ent:ResetSequence(item.preview.anim) end
			end)
			function mdlPanel:LayoutEntity(ent)
				local seq = ent:GetSequence()
				local dur = ent:SequenceDuration(seq)
				if dur and dur > 0 then
					ent:SetCycle((CurTime() % dur) / dur)
				end
			end
			container.CardModel = mdlPanel
			container.IsModel = true

		elseif item.type == "card" and item.preview and item.preview.img then
			local img = vgui.Create("DImage", container)
			img:SetSize(ss(80), ss(80))
			img:SetPos(ss(20), ss(20))
			img:SetImage(item.preview.img)
			container.CardModel = img
		end

		clipPanel.CardContainers[i] = container
	end

	clipPanel.ShowScroll = false
	clipPanel.StartTime = nil
	clipPanel.EndOffset = endOffset
	clipPanel.Offset = 0
	clipPanel.Finished = false
	clipPanel.FinishTime = nil

	local animLength = math.max(animCfg.MinTime, animCfg.Time * 2 - count * 0.18)
	local soundPath = "lyg_case/sound_case.wav"

	timer.Simple(1.5, function()
		if not IsValid(clipPanel) then return end
		clipPanel.ShowScroll = true
		clipPanel.StartTime = CurTime()
	end)

	clipPanel.PaintOver = function(self, w, h)
		if not self.ShowScroll then return end

		local elapsed = CurTime() - (self.StartTime or CurTime())
		local delta = math.min(elapsed / animLength, 1)
		local ease = 1 - math.pow(1 - delta, 2)
		self.Offset = Lerp(ease, 0, self.EndOffset)

		local x1, y1 = self:LocalToScreen(0, 0)
		local x2, y2 = self:LocalToScreen(w, h)
		render.SetScissorRect(x1, y1, x2, y2, true)

		local centerPos = (w / 2) - (cardW / 2)
		local closestDist = math.huge
		local centerIndex = nil
		for i = 1, #carouselIDs do
			local x = positions[i] + self.Offset
			local dist = math.abs(x - centerPos)
			if dist < closestDist then
				closestDist = dist
				centerIndex = i
			end
		end

		if centerIndex and self.LastCenterIndex ~= centerIndex then
			surface.PlaySound(soundPath)
			self.LastCenterIndex = centerIndex
		end

		if delta >= 1 and not self.Finished then
			self.Finished = true
			self.FinishTime = CurTime()
		end

		local fadeProgress = 0
		if self.Finished and self.FinishTime then
			fadeProgress = math.Clamp((CurTime() - self.FinishTime) / 0.6, 0, 1)
			self.Scale = Lerp(fadeProgress, 1, 1.20)
			self.FadeAlpha = Lerp(fadeProgress, 0, 220)
		else
			self.Scale = 1
			self.FadeAlpha = 0
		end

		for i = 1, #carouselIDs do
			local container = self.CardContainers[i]
			local x = positions[i] + self.Offset
			local y = (h - cardH) / 2

			if x > -cardW and x < w then
				if self.Finished and self.FinishTime then
					if i == targetIndex then
						local scale = self.Scale
						local cx = x + cardW / 2
						local cy = y + cardH / 2
						container:SetVisible(true)
						container:SetAlpha(255)
						container:SetZPos(1000)
						container:MoveToFront()

						local newW = cardW * scale
						local newH = cardH * scale
						container:SetSize(newW, newH)
						container:SetPos(cx - newW / 2, cy - newH / 2)

						if container.CardModel then
							if container.IsModel then
								local mdl = container.CardModel
								mdl:SetSize(ss(80) * scale, ss(80) * scale)
								mdl:SetPos((newW - ss(80) * scale) / 2, (newH - ss(80) * scale) / 2)
								mdl:MoveToFront()
							else
								local img = container.CardModel
								img:SetSize(ss(80) * scale, ss(80) * scale)
								img:SetPos((newW - ss(80) * scale) / 2, (newH - ss(80) * scale) / 2)
								img:MoveToFront()
							end
						end
					else
						container:SetVisible(true)
						container:SetAlpha(255 - self.FadeAlpha)
						container:SetSize(cardW, cardH)
						container:SetPos(x, y)
						container:SetZPos(0)
					end
				else
					container:SetVisible(true)
					container:SetAlpha(255)
					container:SetSize(cardW, cardH)
					container:SetPos(x, y)
					container:SetZPos(0)
					if container.CardModel then
						if container.IsModel then
							local mdl = container.CardModel
							mdl:SetSize(ss(80), ss(80))
							mdl:SetPos(ss(20), ss(20))
						else
							local img = container.CardModel
							img:SetSize(ss(80), ss(80))
							img:SetPos(ss(20), ss(20))
						end
					end
				end
			else
				container:SetVisible(false)
			end
		end

		render.SetScissorRect(0, 0, 0, 0, false)

		if self.Finished and self.FinishTime and fadeProgress >= 1 and not self.ResultShown then
			self.ResultShown = true
			local finalID = carouselIDs[targetIndex]
			local finalItem = LYGShop.config.items[finalID]

			LYGUI.sendNotification("Vous avez gagné : " .. (finalItem.name or ""), EPLIB.Colors.Get("green"))
			net.Start("LYGShop:FetchInv")
			net.SendToServer()

			-- LYGShop.frame:AlphaTo(255, 3, 2)
			timer.Simple(5, function()

				if IsValid(resultLabel) then
					resultLabel:Remove()
				end

				if IsValid(unboxFrame) then
					unboxFrame:Close()
					unboxFrame = nil
				end
			end)
		end
	end
end

function LYGShop.openBox(boxID)
	net.Start("LYGShop:OpenBox")
	net.WriteString(boxID)
	net.SendToServer()
end

net.Receive("LYGShop:OpenBox", function()
	createUnboxFrame(net.ReadString(), net.ReadString())
end)
