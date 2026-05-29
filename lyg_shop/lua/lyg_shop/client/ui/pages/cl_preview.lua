--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_shop/lua/lyg_shop/client/ui/pages/cl_preview.lua
	trace: addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:7: in function 'ClientFile'
	addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:51: in main chunk
]]

LYGShop.Preview = LYGShop.Preview or {}

local function GenerateCards(scrollPanel, data)
	local cardW, cardH = ss(115), ss(136)
	local cardsPerRow = 4
	local padding = ss(10)
	local xStart, yStart = 0, 5

	for i, itemChance in ipairs(data) do
		local item = LYGShop.config.items[itemChance[1]]
		if not item then continue end
		local itemID, chance = itemChance[1], itemChance[2]		
		local row = math.floor((i - 1) / cardsPerRow)
		local col = (i - 1) % cardsPerRow

		local card = vgui.Create("DButton", scrollPanel)
		card:SetSize(cardW, cardH)
		card:SetPos(xStart + col * (cardW + padding), yStart + row * (cardH + padding))
		card:SetText("")
		card:SetCursor("hand")
		card.itemData = item
		card.dropChance = chance 
		local rarity = LYGShop.config.rarity[item.rarity]

		card.Paint = function(self, w, h)
			draw.RoundedBox(6, 0, 2, w, h-2, rarity.color)
			draw.RoundedBox(6, 0, 0, w, h-2, Color(56, 56, 56))
			EPLIB.UI.drawRoundedMaterial(0, 0, w, h-2, 6, Material("gui/gradient_up"), ColorAlpha(rarity.color or Color(80,80,80), 80), w, h-2)

			draw.SimpleText(item.name or "", EPLIB.Fonts.Get(5, "Gotham Bold", true), w / 2, h - ss(16), Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end

		if item.type == "camo" then
			local rarity = LYGShop.config.rarity[item.rarity]

			card.Paint = function(self, w, h)
				draw.RoundedBox(8, 0, 0, w, h, Color(80, 80, 80, 220))

				draw.RoundedBox(6, 0, 8, w, h-8, rarity.color)
				draw.RoundedBox(6, 0, 0, w, h-2, Color(56, 56, 56))
				draw.SimpleText(item.name or "", EPLIB.Fonts.Get(4.5, "Gotham Bold", true), w / 2, h - ss(16), Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
				if item.mat and item.mat ~= "" then
					render.SuppressEngineLighting(true)
					draw.NoTexture()

					local mat = Material(item.mat)
					if mat then
						EPLIB.UI.drawRoundedMaterial(ss(20), ss(15), ss(75), ss(75), 8, mat, Color(126,126,126,82), 100, 100)
					end
					render.SuppressEngineLighting(false)
				end

			end

		elseif item.type == "car" or item.type == "other" then
			if item.mdl and item.mdl ~= "" then
				local mdlPanel = vgui.Create("DModelPanel", card)
				mdlPanel:SetSize(cardW, cardH - ss(20))
				mdlPanel:SetPos(0, 0)
				mdlPanel:SetModel(item.preview and item.preview.mdl or item.mdl)
				local cam = item.cam or {pos = Vector(0, 0, 0), ang = Angle(0, 0, 0), fov = 45}
				mdlPanel:SetCamPos(cam.pos)
				mdlPanel:SetLookAng(cam.ang)
				mdlPanel:SetFOV(cam.fov)
				mdlPanel:SetAnimated(false)
				mdlPanel:SetMouseInputEnabled(false)
				mdlPanel:SetKeyboardInputEnabled(false)
				function mdlPanel:LayoutEntity(ent) end
			end

		elseif item.type == "dance" then
			local mdlPanel = vgui.Create("DModelPanel", card)
			mdlPanel:SetSize(cardW, cardH - ss(20))
			mdlPanel:SetPos(0, 0)
			local playerModel = LocalPlayer():GetModel() or "models/player/wiltos.mdl"
			mdlPanel:SetModel(playerModel)
			mdlPanel:SetAnimated(true)
			local cam = item.cam or {pos = Vector(0, 0, 0), ang = Angle(0, 0, 0), fov = 45}
			mdlPanel:SetCamPos(cam.pos)
			mdlPanel:SetLookAng(cam.ang)
			mdlPanel:SetFOV(cam.fov)
			mdlPanel:SetMouseInputEnabled(false)
			mdlPanel:SetKeyboardInputEnabled(false)
			if item.preview and item.preview.anim and item.preview.anim ~= "" then
				timer.Simple(0, function()
					local ent = mdlPanel.Entity
					if IsValid(ent) then
						ent:ResetSequence(item.preview.anim)
					end
				end)
			elseif item.iddance and item.iddance ~= "" then
				timer.Simple(0, function()
					local ent = mdlPanel.Entity
					if IsValid(ent) then
						ent:ResetSequence(item.iddance)
					end
				end)
			end
			function mdlPanel:LayoutEntity(ent)
				local seq = ent:GetSequence()
				local dur = ent:SequenceDuration(seq)
				if dur and dur > 0 then
					ent:SetCycle((CurTime() % dur) / dur)
				end
			end

		elseif item.type == "card" then
			if item.preview and item.preview.img and item.preview.img ~= "" then
				local img = vgui.Create("DImage", card)
				img:SetSize(cardW, cardH - ss(20))
				img:SetPos(0, 0)
				img:SetImage(item.preview.img)
			end
		end

		card.DoClick = function()
			local preview = LYGShop.Preview.SidePreview
			if not IsValid(preview) then return end

			for _, child in ipairs(preview:GetChildren()) do
				child:Remove()
			end

			local pw, ph = preview:GetWide(), preview:GetTall()

			if item.type == "camo" then
				local weaponModel = "models/weapons/w_rif_ak47.mdl"
				local mdlPreview = vgui.Create("DModelPanel", preview)
				mdlPreview:SetSize(pw, ph)
				mdlPreview:SetPos(0, 0)
				mdlPreview:SetModel(weaponModel)
				local cam = item.cam or {pos = Vector(0, 0, 0), ang = Angle(0, 0, 0), fov = 45}
				mdlPreview:SetCamPos(cam.pos)
				mdlPreview:SetLookAng(cam.ang)
				mdlPreview:SetFOV(cam.fov)
				mdlPreview:SetAnimated(false)
				local ent = mdlPreview.Entity
				if IsValid(ent) and item.mat and item.mat ~= "" then
					ent:SetMaterial(item.mat)
				end
				mdlPreview:SetMouseInputEnabled(false)
				mdlPreview:SetKeyboardInputEnabled(false)
				function mdlPreview:LayoutEntity(ent) end

			elseif item.type == "car" then
				local mdlPreview = vgui.Create("DModelPanel", preview)
				mdlPreview:SetSize(pw, ph)
				mdlPreview:SetPos(0, 0)
				mdlPreview:SetModel(item.preview and item.preview.mdl or item.mdl)
				local cam = item.cam or {pos = Vector(0, 0, 0), ang = Angle(0, 0, 0), fov = 45}
				mdlPreview:SetCamPos(cam.pos)
				mdlPreview:SetLookAng(cam.ang)
				mdlPreview:SetFOV(cam.fov)
				mdlPreview:SetAnimated(false)
				mdlPreview:SetMouseInputEnabled(false)
				mdlPreview:SetKeyboardInputEnabled(false)
				function mdlPreview:LayoutEntity(ent) end

			elseif item.type == "dance" then
				local mdlPreview = vgui.Create("DModelPanel", preview)
				mdlPreview:SetSize(pw, ph)
				mdlPreview:SetPos(0, 0)
				local playerModel = LocalPlayer():GetModel() or "models/player/wiltos.mdl"
				mdlPreview:SetModel(playerModel)
				mdlPreview:SetAnimated(true)
				local cam = item.cam or {pos = Vector(0, 0, 0), ang = Angle(0, 0, 0), fov = 45}
				mdlPreview:SetCamPos(cam.pos)
				mdlPreview:SetLookAng(cam.ang)
				mdlPreview:SetFOV(cam.fov)
				mdlPreview:SetMouseInputEnabled(false)
				mdlPreview:SetKeyboardInputEnabled(false)
				if item.preview and item.preview.anim and item.preview.anim ~= "" then
					timer.Simple(0, function()
						local ent = mdlPreview.Entity
						if IsValid(ent) then
							ent:ResetSequence(item.preview.anim)
						end
					end)
				elseif item.iddance and item.iddance ~= "" then
					timer.Simple(0, function()
						local ent = mdlPreview.Entity
						if IsValid(ent) then
							ent:ResetSequence(item.iddance)
						end
					end)
				end
				function mdlPreview:LayoutEntity(ent)
					local seq = ent:GetSequence()
					local dur = ent:SequenceDuration(seq)
					if dur and dur > 0 then
						ent:SetCycle((CurTime() % dur) / dur)
					end
				end

			elseif item.type == "other" then
				local mdlPreview = vgui.Create("DModelPanel", preview)
				mdlPreview:SetSize(pw, ph)
				mdlPreview:SetPos(0, 0)
				mdlPreview:SetModel(item.preview and item.preview.mdl or item.mdl)
				local cam = item.cam or {pos = Vector(0, 0, 0), ang = Angle(0, 0, 0), fov = 45}
				mdlPreview:SetCamPos(cam.pos)
				mdlPreview:SetLookAng(cam.ang)
				mdlPreview:SetFOV(cam.fov)
				mdlPreview:SetAnimated(false)
				mdlPreview:SetMouseInputEnabled(false)
				mdlPreview:SetKeyboardInputEnabled(false)
				function mdlPreview:LayoutEntity(ent) end

			elseif item.type == "card" then
				if item.preview and item.preview.img and item.preview.img ~= "" then
					local imgPreview = vgui.Create("DImage", preview)
					imgPreview:SetSize(pw, ph)
					imgPreview:SetPos(0, 0)
					imgPreview:SetImage(item.preview.img)
				end
			end
		end
	end
end

function LYGShop.OpenPreview(boxItems)
	if LYGShop.Preview and IsValid(LYGShop.Preview) then
		LYGShop.Preview:Close()
		LYGShop.Preview = nil
	end

	LYGShop.Preview = vgui.Create("DFrame")
	LYGShop.Preview:SetSize(ss(918), ss(540))
	LYGShop.Preview:Center()
	LYGShop.Preview:SetTitle("")
	LYGShop.Preview:SetDraggable(true)
	LYGShop.Preview:MakePopup()
	LYGShop.Preview:ShowCloseButton(false)
	LYGShop.Preview.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, Color(44, 44, 44))
		draw.RoundedBox(6, 0, 0, ss(918), ss(34), Color(27, 27, 27, 140))
		draw.RoundedBox(6, ss(532), ss(51), ss(364), ss(463), Color(66, 66, 66))
		draw.SimpleText("Aperçu1", EPLIB.Fonts.Get(5, "Gotham Bold", true), ss(15), ss(16), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
	end

	local closeButton = vgui.Create("DButton", LYGShop.Preview)
	closeButton:SetSize(ss(23), ss(23))
	closeButton:SetPos(ss(889), ss(6))
	closeButton:SetText("✖")
	closeButton:SetFont(EPLIB.Fonts.Get(5, "Gotham Bold", true))
	closeButton:SetTextColor(color_white)
	closeButton.Paint = function(self, w, h)
		draw.RoundedBox(4, 0, 0, w, h, EPLIB.Colors.Get("orange"))
	end
	closeButton.DoClick = function()
		LYGShop.Preview:Close()
		LYGShop.Preview = nil
	end

	local scrollPanel = vgui.Create("DScrollPanel", LYGShop.Preview)
	scrollPanel:SetSize(ss(493), ss(466))
	scrollPanel:SetPos(ss(18), ss(48))

	local sidePreview = vgui.Create("DPanel", LYGShop.Preview)
	sidePreview:SetSize(ss(364), ss(463))
	sidePreview:SetPos(ss(532), ss(51))
	sidePreview.Paint = function(self, w, h) end
	LYGShop.Preview.SidePreview = sidePreview

	local infoPanel = vgui.Create("DPanel", LYGShop.Preview)
	infoPanel:SetSize(ss(364), ss(90))
	infoPanel:SetPos(ss(532), ss(424))
	infoPanel.Paint = function(self, w, h)
		if not self.item then return end

		draw.RoundedBox(6, 0, 0, w, h, Color(36,36,36,230))
		draw.SimpleText(self.item.name or "", EPLIB.Fonts.Get(8, "Gotham Bold", true), 14, 8, color_white, TEXT_ALIGN_LEFT)

		if self.rarity then
			draw.RoundedBox(4, 12, 38, 80, 20, self.rarity.color or color_white)
			draw.SimpleText(self.rarity.name or "Inconnu", EPLIB.Fonts.Get(4.5, "Gotham Bold", true), 52, 48, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end

		if self.chance then
			draw.SimpleText(string.format("Taux de drop : %.3f%%", self.chance), EPLIB.Fonts.Get(4.5, "Gotham Bold", true), 100, 42, color_white, TEXT_ALIGN_LEFT)
		else
			draw.SimpleText("Taux de drop : Inconnu", EPLIB.Fonts.Get(4.5, "Gotham Bold", true), 100, 42, color_white, TEXT_ALIGN_LEFT)
		end
	end
	infoPanel:Hide()
	LYGShop.Preview.InfoPanel = infoPanel

	local function GenerateCards(scrollPanel, data)
		local cardW, cardH = ss(115), ss(136)
		local cardsPerRow = 4
		local padding = ss(10)
		local xStart, yStart = 0, 5

		for i, itemChance in ipairs(data) do
			local item = LYGShop.config.items[itemChance[1]]
			if not item then continue end
			local chance = itemChance[2]
			local rarity = LYGShop.config.rarity[item.rarity]

			local row = math.floor((i - 1) / cardsPerRow)
			local col = (i - 1) % cardsPerRow

			local card = vgui.Create("DButton", scrollPanel)
			card:SetSize(cardW, cardH)
			card:SetPos(xStart + col * (cardW + padding), yStart + row * (cardH + padding))
			card:SetText("")
			card:SetCursor("hand")

			-- Base Paint
			card.Paint = function(self, w, h)
				draw.RoundedBox(6, 0, 2, w, h-2, rarity.color)
				draw.RoundedBox(6, 0, 0, w, h-2, Color(56, 56, 56))
				EPLIB.UI.drawRoundedMaterial(0, 0, w, h-2, 6, Material("gui/gradient_up"), ColorAlpha(rarity.color or Color(80,80,80), 80), w, h-2)
				draw.SimpleText(item.name or "", EPLIB.Fonts.Get(5, "Gotham Bold", true), w / 2, h - ss(16), Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
			end

			-- Camouflage
			if item.type == "camo" then
				card.Paint = function(self, w, h)
				draw.RoundedBox(6, 0, 2, w, h-2, rarity.color)
				draw.RoundedBox(6, 0, 0, w, h-2, Color(56, 56, 56))
				EPLIB.UI.drawRoundedMaterial(0, 0, w, h-2, 6, Material("gui/gradient_up"), ColorAlpha(rarity.color or Color(80,80,80), 80), w, h-2)
				draw.SimpleText(item.name or "", EPLIB.Fonts.Get(5, "Gotham Bold", true), w / 2, h - ss(16), Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
					if item.mat and item.mat ~= "" then
						render.SuppressEngineLighting(true)
						draw.NoTexture()

						local mat = Material(item.mat)
						if mat then
							EPLIB.UI.drawRoundedMaterial(ss(20), ss(15), ss(75), ss(75), 8,
								mat, Color(126,126,126,82), 100, 100)
						end
						render.SuppressEngineLighting(false)
					end
				end
			elseif item.type == "car" or item.type == "other" then
				if item.mdl and item.mdl ~= "" then
					local mdlPanel = vgui.Create("DModelPanel", card)
					mdlPanel:SetSize(cardW, cardH - ss(20))
					mdlPanel:SetPos(0, 0)
					mdlPanel:SetModel(item.preview and item.preview.mdl or item.mdl)
					local cam = item.cam or {pos=Vector(0,0,0), ang=Angle(0,0,0), fov=45}
					mdlPanel:SetCamPos(cam.pos) mdlPanel:SetLookAng(cam.ang) mdlPanel:SetFOV(cam.fov)
					mdlPanel:SetAnimated(false) mdlPanel:SetMouseInputEnabled(false) mdlPanel:SetKeyboardInputEnabled(false)
					function mdlPanel:LayoutEntity(ent) end
				end
			elseif item.type == "dance" then
				local mdlPanel = vgui.Create("DModelPanel", card)
				mdlPanel:SetSize(cardW, cardH - ss(20))
				mdlPanel:SetPos(0, 0)
				mdlPanel:SetModel(LocalPlayer():GetModel() or "models/player/wiltos.mdl")
				mdlPanel:SetAnimated(true)
				local cam = item.cam or {pos=Vector(0,0,0), ang=Angle(0,0,0), fov=45}
				mdlPanel:SetCamPos(cam.pos) mdlPanel:SetLookAng(cam.ang) mdlPanel:SetFOV(cam.fov)
				mdlPanel:SetMouseInputEnabled(false) mdlPanel:SetKeyboardInputEnabled(false)
				timer.Simple(0, function()
					if IsValid(mdlPanel.Entity) then
						mdlPanel.Entity:ResetSequence(item.preview and item.preview.anim or item.iddance or "")
					end
				end)
				function mdlPanel:LayoutEntity(ent)
					local seq, dur = ent:GetSequence(), ent:SequenceDuration()
					if dur and dur > 0 then ent:SetCycle((CurTime() % dur) / dur) end
				end
			elseif item.type == "card" then
				if item.preview and item.preview.img and item.preview.img ~= "" then
					local img = vgui.Create("DImage", card)
					img:SetSize(cardW, cardH - ss(20))
					img:SetPos(0, 0)
					img:SetImage(item.preview.img)
				end
			end

			card.DoClick = function()
				local preview = LYGShop.Preview.SidePreview
				if not IsValid(preview) then return end
				for _, child in ipairs(preview:GetChildren()) do child:Remove() end

				-- Update info
				infoPanel.item   = item
				infoPanel.rarity = rarity
				infoPanel.chance = chance
				infoPanel:Show()

				local pw, ph = preview:GetWide(), preview:GetTall()

				if item.type == "camo" then
					local mdlPreview = vgui.Create("DModelPanel", preview)
					mdlPreview:SetSize(pw, ph) mdlPreview:SetPos(0, 0)
					mdlPreview:SetModel("models/weapons/w_rif_ak47.mdl")
					local cam = item.cam or {pos=Vector(0,0,0), ang=Angle(0,0,0), fov=45}
					mdlPreview:SetCamPos(cam.pos) mdlPreview:SetLookAng(cam.ang) mdlPreview:SetFOV(cam.fov)
					mdlPreview:SetAnimated(false) mdlPreview:SetMouseInputEnabled(false) mdlPreview:SetKeyboardInputEnabled(false)
					function mdlPreview:LayoutEntity(ent) end
					if IsValid(mdlPreview.Entity) and item.mat and item.mat ~= "" then
						mdlPreview.Entity:SetMaterial(item.mat)
					end
				elseif item.type == "car" or item.type == "other" then
					local mdlPreview = vgui.Create("DModelPanel", preview)
					mdlPreview:SetSize(pw, ph) mdlPreview:SetPos(0, 0)
					mdlPreview:SetModel(item.preview and item.preview.mdl or item.mdl)
					local cam = item.cam or {pos=Vector(0,0,0), ang=Angle(0,0,0), fov=45}
					mdlPreview:SetCamPos(cam.pos) mdlPreview:SetLookAng(cam.ang) mdlPreview:SetFOV(cam.fov)
					mdlPreview:SetAnimated(false) mdlPreview:SetMouseInputEnabled(false) mdlPreview:SetKeyboardInputEnabled(false)
					function mdlPreview:LayoutEntity(ent) end
				elseif item.type == "dance" then
					local mdlPreview = vgui.Create("DModelPanel", preview)
					mdlPreview:SetSize(pw, ph) mdlPreview:SetPos(0, 0)
					mdlPreview:SetModel(LocalPlayer():GetModel() or "models/player/wiltos.mdl")
					mdlPreview:SetAnimated(true)
					local cam = item.cam or {pos=Vector(0,0,0), ang=Angle(0,0,0), fov=45}
					mdlPreview:SetCamPos(cam.pos) mdlPreview:SetLookAng(cam.ang) mdlPreview:SetFOV(cam.fov)
					mdlPreview:SetMouseInputEnabled(false) mdlPreview:SetKeyboardInputEnabled(false)
					timer.Simple(0, function()
						if IsValid(mdlPreview.Entity) then
							mdlPreview.Entity:ResetSequence(item.preview and item.preview.anim or item.iddance or "")
						end
					end)
					function mdlPreview:LayoutEntity(ent)
						local seq, dur = ent:GetSequence(), ent:SequenceDuration()
						if dur and dur > 0 then ent:SetCycle((CurTime() % dur) / dur) end
					end
				elseif item.type == "card" then
					if item.preview and item.preview.img and item.preview.img ~= "" then
						local imgPreview = vgui.Create("DImage", preview)
						imgPreview:SetSize(pw, ph) imgPreview:SetPos(0, 0)
						imgPreview:SetImage(item.preview.img)
					end
				end
			end
		end
	end

	GenerateCards(scrollPanel, boxItems)
end


function LYGShop.OpenBoxPreview(boxID)
	local boxData = LYGShop.config.boxes[boxID]
	if not boxData or not boxData.items then return end

	LYGShop.OpenPreview(boxData.items)
end

concommand.Add("LYGSHOP_camtool", function()
	if IsValid(LYGShop.CamToolFrame) then LYGShop.CamToolFrame:Close() end

	local frame = vgui.Create("DFrame")
	frame:SetSize(600, 500)
	frame:Center()
	frame:SetTitle("Calibrage Caméra DModelPanel")
	frame:MakePopup()
	LYGShop.CamToolFrame = frame

	-- Model input
	local mdlPanel = vgui.Create("DModelPanel", frame)

	local modelInput = vgui.Create("DTextEntry", frame)
	modelInput:SetPos(10, 5)
	modelInput:SetSize(300, 20)
	modelInput:SetText("models/props_c17/oildrum001.mdl")

	local pos = Vector(50, 50, 50)
	local ang = Angle(30, 45, 0)
	local fov = 45

	local function CenterCamOnModel()
		local ent = mdlPanel.Entity
		if not IsValid(ent) then return end
		local mn, mx = ent:GetRenderBounds()
		local size = (mx - mn):Length()
		local center = (mn + mx) / 2

		local camDist = size * 1.2
		pos = Vector(center.x, center.y + camDist, center.z)
		ang = Angle(20, 180, 0)
		fov = 45

		mdlPanel:SetCamPos(pos)
		mdlPanel:SetLookAng(ang)
		mdlPanel:SetFOV(fov)
	end

	modelInput.OnEnter = function(self)
		local mdl = self:GetValue()
		if mdl and mdl ~= "" then
			mdlPanel:SetModel(mdl)
			timer.Simple(0, CenterCamOnModel)
		end
	end

	mdlPanel:SetSize(300, 400)
	mdlPanel:SetPos(10, 30)
	mdlPanel:SetModel(modelInput:GetValue())
	mdlPanel:SetCamPos(pos)
	mdlPanel:SetLookAng(ang)
	mdlPanel:SetFOV(fov)
	mdlPanel:SetAnimated(false)
	function mdlPanel:LayoutEntity(ent) end

	timer.Simple(0, CenterCamOnModel)

	local function UpdateCam()
		mdlPanel:SetCamPos(pos)
		mdlPanel:SetLookAng(ang)
		mdlPanel:SetFOV(fov)
	end

	local fovSlider = vgui.Create("DNumSlider", frame)
	fovSlider:SetPos(320, 40)
	fovSlider:SetSize(260, 30)
	fovSlider:SetText("FOV")
	fovSlider:SetMin(10)
	fovSlider:SetMax(120)
	fovSlider:SetDecimals(0)
	fovSlider:SetValue(fov)
	fovSlider.OnValueChanged = function(_, val)
		fov = val
		UpdateCam()
	end

	local posLabels = {"X", "Y", "Z"}
	for i = 1, 3 do
		local slider = vgui.Create("DNumSlider", frame)
		slider:SetPos(320, 80 + (i-1)*40)
		slider:SetSize(260, 30)
		slider:SetText("Pos " .. posLabels[i])
		slider:SetMin(-200)
		slider:SetMax(200)
		slider:SetDecimals(1)
		slider:SetValue(pos[i])
		slider.OnValueChanged = function(_, val)
			pos[i] = val
			UpdateCam()
		end
	end

	local angLabels = {"Pitch", "Yaw", "Roll"}
	for i = 1, 3 do
		local slider = vgui.Create("DNumSlider", frame)
		slider:SetPos(320, 220 + (i-1)*40)
		slider:SetSize(260, 30)
		slider:SetText("Ang " .. angLabels[i])
		slider:SetMin(-180)
		slider:SetMax(180)
		slider:SetDecimals(1)
		slider:SetValue(ang[i])
		slider.OnValueChanged = function(_, val)
			ang[i] = val
			UpdateCam()
		end
	end

	local copyBtn = vgui.Create("DButton", frame)
	copyBtn:SetPos(320, 370)
	copyBtn:SetSize(260, 40)
	copyBtn:SetText("Copier dans la console")
	copyBtn.DoClick = function()
		print(string.format("pos = Vector(%.1f, %.1f, %.1f), ang = Angle(%.1f, %.1f, %.1f), fov = %d",
			pos.x, pos.y, pos.z, ang.p, ang.y, ang.r, fov))
		SetClipboardText(string.format("pos = Vector(%.1f, %.1f, %.1f), ang = Angle(%.1f, %.1f, %.1f), fov = %d",
			pos.x, pos.y, pos.z, ang.p, ang.y, ang.r, fov))
		chat.AddText(Color(0,255,0), "[LYGShop] Valeurs copiées dans le presse-papier et la console !")
	end
end)
