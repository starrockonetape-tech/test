--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_shop/lua/lyg_shop/client/ui/pages/cl_dance.lua
	trace: addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:7: in function 'ClientFile'
	addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:53: in main chunk
]]

local function SendDanceChange(danceID, newSlot)
	if not danceID then return end
	local ns = math.Clamp(tonumber(newSlot) or 0, 0, 7)
	-- print("[LYGShop] Send equip", danceID, "-> slot", ns)
	net.Start("LYGShop:EquipDance")
		net.WriteString(danceID)
		net.WriteUInt(ns, 3)
	net.SendToServer()
end

local function PlaceCardInInventory(card, invLayout)
	card.currentSlot = 0
	card:SetParent(invLayout.canvas)
	local i = invLayout.nextIndex
	local row = math.floor((i - 1) / invLayout.cardsPerRow)
	local col = (i - 1) % invLayout.cardsPerRow
	local x = invLayout.xStart + col * (invLayout.cardW + invLayout.padding)
	local y = invLayout.yStart + row * (invLayout.cardH + invLayout.padding)
	card:SetSize(invLayout.cardW, invLayout.cardH)
	card:SetPos(x, y)
	card.origParent = invLayout.canvas
	card.origX, card.origY = x, y
	card.origW, card.origH = invLayout.cardW, invLayout.cardH
	if IsValid(card.mdlPanel) then
		card.mdlPanel:SetSize(invLayout.cardW, invLayout.cardH - ss(20))
	end
	invLayout.nextIndex = invLayout.nextIndex + 1
	-- print("[LYGShop] To inventory:", card.danceID)
end

local function PurgeSlot(slot, except)
	if not IsValid(slot) then return end
	for _, ch in ipairs(slot:GetChildren()) do
		if IsValid(ch) and ch ~= except then ch:Remove() end
	end
end

local function CenterCardInSlot(card, slot, slotSizeW, slotSizeH)
	card:SetParent(slot)
	card:SetZPos(1)
	card:MoveToFront()
	card:SetSize(slotSizeW, slotSizeH)
	if IsValid(card.mdlPanel) then
		card.mdlPanel:SetSize(slotSizeW, slotSizeH - ss(20))
		card.mdlPanel:SetZPos(1)
	end
	local cx = (slot:GetWide() - card:GetWide()) / 2
	local cy = (slot:GetTall() - card:GetTall()) / 2
	card:SetPos(cx, cy)
end

local function PlaceCardInSlot(card, danceSlots, slotIndex, slotSizeW, slotSizeH)
	local slot = danceSlots[slotIndex]
	if not IsValid(slot) then return end
	local existing = slot:GetChildren()[1]
	local oldSlotIdx = card.currentSlot or 0
	if oldSlotIdx > 0 and IsValid(danceSlots[oldSlotIdx]) then
		PurgeSlot(danceSlots[oldSlotIdx], card)
	end
	if IsValid(existing) and existing ~= card then
		PurgeSlot(slot, card)
		PlaceCardInInventory(existing, existing.invLayout)
		SendDanceChange(existing.danceID, 0)
	else
		PurgeSlot(slot, card)
	end
	CenterCardInSlot(card, slot, slotSizeW, slotSizeH)
	card.currentSlot = slotIndex
	-- print("[LYGShop] To slot:", card.danceID, "->", slotIndex)
end

local function WireDropReceivers(canvas, danceSlots, slotSizeW, slotSizeH)
	canvas:Receiver("DanceDrop", function(self, panels, dropped)
		if not dropped then return end
		local card = panels[1]
		if not IsValid(card) then return end
		local was = card.currentSlot or 0
		if was > 0 and IsValid(danceSlots[was]) then
			PurgeSlot(danceSlots[was], card)
		end
		PlaceCardInInventory(card, card.invLayout)
		if was ~= 0 then
			SendDanceChange(card.danceID, 0)
		end
	end)
	for idx, slot in ipairs(danceSlots) do
		slot:Receiver("DanceDrop", function(self, panels, dropped)
			if not dropped then return end
			local card = panels[1]
			if not IsValid(card) then return end
			local oldSlot = card.currentSlot or 0
			if oldSlot == idx then
				PurgeSlot(self, card)
				CenterCardInSlot(card, self, slotSizeW, slotSizeH)
				return
			end
			if oldSlot > 0 and IsValid(danceSlots[oldSlot]) then
				PurgeSlot(danceSlots[oldSlot], card)
			end
			local existing = self:GetChildren()[1]
			if IsValid(existing) and existing ~= card then
				PurgeSlot(self, card)
				PlaceCardInInventory(existing, existing.invLayout)
				SendDanceChange(existing.danceID, 0)
			else
				PurgeSlot(self, card)
			end
			PlaceCardInSlot(card, danceSlots, idx, slotSizeW, slotSizeH)
			SendDanceChange(card.danceID, idx)
		end)
	end
end

local function BuildShowDanceMenu(danceSlots, slotSizeW, slotSizeH)
	return function(card)
		local menu = DermaMenu()
		menu.Paint = function(self, w, h)
			draw.RoundedBox(4, 0, 0, w, h, Color(36, 36, 36, 245))
		end
		if (card.currentSlot or 0) > 0 then
			local unequip = menu:AddOption("", function()
				PlaceCardInInventory(card, card.invLayout)
				SendDanceChange(card.danceID, 0)
			end)
			unequip:SetFont(EPLIB.Fonts.Get(4, "Gotham Bold", true))
			unequip:SetTextColor(color_white)
			unequip.Paint = function(self, w, h)
				local col = self:IsHovered() and Color(255, 94, 94) or Color(245, 84, 84)
				draw.RoundedBox(4, 2, 2, w - 4, h - 4, col)
				draw.SimpleText("Désassigner", EPLIB.Fonts.Get(4, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
			end
		else
			for idx, slot in ipairs(danceSlots) do
				if not IsValid(slot:GetChildren()[1]) then
					local equip = menu:AddOption("", function()
						PlaceCardInSlot(card, danceSlots, idx, slotSizeW, slotSizeH)
						SendDanceChange(card.danceID, idx)
					end)
					equip:SetFont(EPLIB.Fonts.Get(4, "Gotham Bold", true))
					equip:SetTextColor(color_white)
					equip.Paint = function(self, w, h)
						local col = self:IsHovered() and Color(94, 255, 142) or Color(84, 245, 132)
						draw.RoundedBox(4, 2, 2, w - 4, h - 4, col)
						draw.SimpleText("Assigner slot " .. idx, EPLIB.Fonts.Get(4, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
					end
				end
			end
		end
		menu:Open()
	end
end

local function GenerateDanceCards(scrollPanel, dances, ShowDanceMenu)
	local cardW, cardH = ss(115), ss(136)
	local cardsPerRow = 10
	local padding = ss(13)
	local xStart, yStart = 5, 5
	local canvas = scrollPanel:GetCanvas()
	local invLayout = {
		canvas = canvas,
		cardW = cardW, cardH = cardH,
		cardsPerRow = cardsPerRow,
		padding = padding,
		xStart = xStart, yStart = yStart,
		nextIndex = 1,
	}
	for danceID, slot in pairs(dances or {}) do
		local item = LYGShop.config.items[danceID]
		if not item or item.type ~= "dance" then continue end
		local card = vgui.Create("DButton", canvas)
		card:SetText("")
		card:SetCursor("hand")
		card.danceID = danceID
		card.invLayout = invLayout
		card:Droppable("DanceDrop")
		card.mdlPanel = vgui.Create("DModelPanel", card)
		local playerModel = LocalPlayer():GetModel() or "models/player/wiltos.mdl"
		card.mdlPanel:SetModel(playerModel)
		card.mdlPanel:SetAnimated(true)
		card.mdlPanel:SetMouseInputEnabled(false)
		card.mdlPanel:SetKeyboardInputEnabled(false)
		card.mdlPanel:SetPaintedManually(true)
		local cam = item.cam or {pos = Vector(0, 0, 0), ang = Angle(0, 0, 0), fov = 45}
		card.mdlPanel:SetCamPos(cam.pos)
		card.mdlPanel:SetLookAng(cam.ang)
		card.mdlPanel:SetFOV(cam.fov)
		if item.preview and item.preview.anim and item.preview.anim ~= "" then
			timer.Simple(0, function()
				if IsValid(card.mdlPanel) and IsValid(card.mdlPanel.Entity) then
					card.mdlPanel.Entity:ResetSequence(item.preview.anim)
				end
			end)
		elseif item.iddance and item.iddance ~= "" then
			timer.Simple(0, function()
				if IsValid(card.mdlPanel) and IsValid(card.mdlPanel.Entity) then
					card.mdlPanel.Entity:ResetSequence(item.iddance)
				end
			end)
		end
		function card.mdlPanel:LayoutEntity(ent)
			local seq = ent:GetSequence()
			local dur = ent:SequenceDuration(seq)
			if dur and dur > 0 then
				ent:SetCycle((CurTime() % dur) / dur)
			end
		end
		local rarity = LYGShop.config.rarity[item.rarity]
		card.Paint = function(self, w, h)
			draw.RoundedBox(8, 0, 0, w, h, Color(80, 80, 80, 220))
			draw.RoundedBox(6, 0, 2, w, h - 2, rarity and rarity.color or Color(80, 80, 80))
			draw.RoundedBox(6, 0, 0, w, h - 2, Color(56, 56, 56))
			draw.SimpleText(item.name or "", EPLIB.Fonts.Get(4.5, "Gotham Bold", true), w / 2, h - ss(16), Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
			EPLIB.UI.drawRoundedMaterial(0, 0, w, h - 2, 6, Material("gui/gradient_up"), ColorAlpha(rarity and rarity.color or Color(80,80,80), 80), w, h - 2)
			if IsValid(self.mdlPanel) then
				self.mdlPanel:SetPos(0, 0)
				self.mdlPanel:SetSize(w, h - ss(20))
				self.mdlPanel:PaintManual()
			end
		end
		card.DoClick = function() end
		card.DoRightClick = function() if ShowDanceMenu then ShowDanceMenu(card) end end
		if tonumber(slot) == 0 then
			PlaceCardInInventory(card, invLayout)
		else
			card:SetSize(invLayout.cardW, invLayout.cardH)
			card:SetPos(-9999, -9999)
			card.origParent = invLayout.canvas
			card.origW, card.origH = invLayout.cardW, invLayout.cardH
			card.origX, card.origY = -9999, -9999
			card.currentSlot = tonumber(slot) or 0
		end
		-- print("[LYGShop] Card init:", danceID, "slot", slot)
	end
	return invLayout
end

function LYGShop.OpenConfigDance(frame, dances)
	frame:Clear()
	frame.Paint = function(self, w, h)
		draw.RoundedBox(6, ss(20), ss(10), ss(1305), ss(54), Color(39, 39, 39))
		draw.SimpleText("Danses", EPLIB.Fonts.Get(7, "Gotham Bold", true), ss(34), ss(27), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		draw.SimpleText("Ici vous retrouverez vos danses", EPLIB.Fonts.Get(4.5, "Gotham Bold", true), ss(34), ss(45), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		draw.RoundedBox(6, ss(20), ss(76), ss(1305), ss(725), Color(46, 46, 46))
	end

	local scrollpanel = vgui.Create("DScrollPanel", frame)
	scrollpanel:SetSize(ss(1279), ss(380))
	scrollpanel:SetPos(ss(35), ss(92))
	scrollpanel.Paint = function(self, w, h)
		draw.RoundedBox(4, 0, 0, w, h, Color(42, 42, 42))
	end
	local vbar = scrollpanel:GetVBar()
	vbar:SetWide(0)
	vbar.Paint = function() end
	vbar.btnUp.Paint = function() end
	vbar.btnDown.Paint = function() end
	vbar.btnGrip.Paint = function() end

	local slotSizeW, slotSizeH = ss(202), ss(257)
	local slotPadding = ss(13)
	local slotStartX = ss(35)
	local slotY = ss(92) + ss(380) + ss(10)

	local danceSlots = {}
	for idx = 1, 6 do
		local slotX = slotStartX + (idx - 1) * (slotSizeW + slotPadding)
		local slot = vgui.Create("DPanel", frame)
		slot:SetSize(slotSizeW, slotSizeH)
		slot:SetPos(slotX, slotY)
		slot.slotIndex = idx
		slot.Paint = function(self, w, h)
			draw.RoundedBox(6, 0, 0, w, h, Color(60, 60, 60, 220))
			if not IsValid(self:GetChildren()[1]) then
				draw.SimpleText("Slot " .. idx, EPLIB.Fonts.Get(4, "Gotham Bold", true), w / 2, h / 2, Color(200, 200, 200), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
			end
		end
		danceSlots[idx] = slot
	end

	local ShowDanceMenu = BuildShowDanceMenu(danceSlots, slotSizeW, slotSizeH)
	local invLayout = GenerateDanceCards(scrollpanel, dances, ShowDanceMenu)

	for _, child in ipairs(scrollpanel:GetCanvas():GetChildren()) do
		if IsValid(child) and child.danceID then
			child.invLayout = invLayout
		end
	end

	for _, child in ipairs(scrollpanel:GetCanvas():GetChildren()) do
		if IsValid(child) and child.danceID and (child.currentSlot or 0) > 0 then
			PlaceCardInSlot(child, danceSlots, child.currentSlot, slotSizeW, slotSizeH)
		end
	end

	WireDropReceivers(scrollpanel:GetCanvas(), danceSlots, slotSizeW, slotSizeH)
end
 
net.Receive("LYGShop:FetchDances", function()
	local dances = {}
	local count = net.ReadUInt(8)
	local bool = net.ReadBool()
	-- print("[LYGShop] FetchDances count:", count)
	for i = 1, count do
		local dance_id = net.ReadString()
		local slot = net.ReadUInt(3)
		dances[dance_id] = slot
		-- print("[LYGShop] FetchDances item:", i, dance_id, "slot", slot)
	end
	LYGShop.dances = dances
	if not IsValid(LYGShop.mainFrame) then return end
	if bool then
		LYGShop.OpenConfigDance(LYGShop.mainFrame, dances)
	else 
		return
	end
end)
