--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_shop/lua/lyg_shop/client/modules/animation/cl_core.lua
	trace: addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:7: in function 'ClientFile'
	addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:68: in main chunk
]]

LYGShop = LYGShop or {}
LYGShop.frameDance = LYGShop.frameDance or {}
LYGShop.frameDance.WeelDance = LYGShop.frameDance.WeelDance or {}

local function GetDanceSlots()
	local slots = {}
	for i = 1, 6 do
		slots[i] = { id = nil, name = "Vide", anim = nil }
	end
	for id, slot in pairs(LYGShop.dances or {}) do
		local s = tonumber(slot)
		if s and s >= 1 and s <= 6 then
			local item = LYGShop.config.items and LYGShop.config.items[id]
			local name = item and (item.name or "Dance") or "Dance"
			local anim = item and item.preview and item.preview.anim or nil
			slots[s] = { id = id, name = anim and name or "Vide", anim = anim }
		end
	end
	return slots
end

do
	local circle = {}
	for i = 0, 360 do
		circle[i] = { math.cos(math.rad(i)), math.sin(math.rad(i)) }
	end
	function surface.DrawArc2(cx, cy, radius, startAng, endAng)
		local verts = {}
		for deg = math.floor(startAng), math.floor(endAng) do
			local idx = deg % 360
			local c = circle[idx]
			verts[#verts + 1] = { x = cx + c[1] * radius, y = cy + c[2] * radius }
		end
		if #verts > 2 then
			draw.NoTexture()
			surface.DrawPoly(verts)
		end
	end
end

function LYGShop.frameDance.WeelDance:Open()
	if IsValid(self.Panel) then 
		self:Close()
		return 
	end
	
	self.lock = false
	
	local dances = GetDanceSlots()
	local scrW, scrH = ScrW(), ScrH()
	local size = math.min(scrW, scrH) * 0.6
	local x, y = (scrW - size) / 2, (scrH - size) / 2
	
	self.Panel = vgui.Create("DPanel")
	self.Panel:SetPos(scrW / 2, scrH / 2)
	self.Panel:SetSize(0, 0)
	self.Panel:MakePopup()
	self.Panel:SetCursor("hand")
	
	self.Panel.AutoCloseTimer = CurTime() + 15
	
	self.Panel.AnimationStartTime = CurTime()
	self.Panel.AnimationDuration = 0.3 
	self.Panel.TargetX = x
	self.Panel.TargetY = y
	self.Panel.TargetSize = size
	self.Panel.AnimationScale = 0
	self.Panel.Dances = dances
	self.Panel.OuterR = size * 0.45
	self.Panel.InnerR = size * 0.15
	local previewR = self.Panel.InnerR * 0.9
	local mpSize = previewR * 2
	self.Panel.ModelPreview = vgui.Create("DModelPanel", self.Panel)
	self.Panel.ModelPreview:SetSize(mpSize, mpSize)
	self.Panel.ModelPreview:SetPos((size - mpSize) / 2, (size - mpSize) / 2)
	self.Panel.ModelPreview:SetModel(LocalPlayer():GetModel() or "models/player/wiltos.mdl")
	self.Panel.ModelPreview:SetAnimated(true)
	self.Panel.ModelPreview:SetCamPos(Vector(90, -90, 90))
	self.Panel.ModelPreview:SetLookAt(Vector(0, 0, 45))
	self.Panel.ModelPreview:SetFOV(45)
	self.Panel.ModelPreview:SetMouseInputEnabled(false)
	self.Panel.ModelPreview:SetKeyboardInputEnabled(false)
	self.Panel.ModelPreview:SetVisible(false)
	
	function self.Panel.ModelPreview:LayoutEntity(ent)
		if self.CurrentAnim then
			local seq = ent:LookupSequence(self.CurrentAnim)
			if seq and seq >= 0 then
				ent:ResetSequence(seq)
				local dur = ent:SequenceDuration(seq)
				if dur and dur > 0 then
					ent:SetCycle((CurTime() % dur) / dur)
				end
			end
		end
	end
	
	function self.Panel:Think()
		if self.AutoCloseTimer and CurTime() >= self.AutoCloseTimer then
			LYGShop.frameDance.WeelDance:Close()
			return
		end
		
		if self.AnimationStartTime then
			local elapsed = CurTime() - self.AnimationStartTime
			local progress = math.min(elapsed / self.AnimationDuration, 1)
			
			local easeProgress = 1 - math.pow(1 - progress, 3)
			
			self.AnimationScale = easeProgress
			
			local currentSize = self.TargetSize * easeProgress
			local currentX = self.TargetX + (self.TargetSize - currentSize) / 2
			local currentY = self.TargetY + (self.TargetSize - currentSize) / 2
			
			self:SetPos(currentX, currentY)
			self:SetSize(currentSize, currentSize)
			
			if progress >= 0.7 and not self.ModelPreview:IsVisible() then
				self.ModelPreview:SetVisible(true)
			end
			
			if progress >= 1 then
				self.AnimationStartTime = nil
			end
		end
	end

	function self.Panel:Paint(w, h)
		if self.AnimationScale and self.AnimationScale < 0.1 then
			return
		end
		
		local cx, cy = w / 2, h / 2
		local num = 6
		local rim = self.OuterR * 0.02
		local alpha_bg = 180
		local alpha_fg = 120
		local alpha_hover = 126
		local alpha_text = 220
		
		local animScale = self.AnimationScale or 1
		local outerR = self.OuterR * animScale
		local innerR = self.InnerR * animScale
		surface.SetDrawColor(Color(44, 44, 44, alpha_bg * animScale))
		surface.DrawArc2(cx, cy, outerR - rim, 0, 360)
		surface.SetDrawColor(Color(48, 48, 48, alpha_fg * animScale))
		surface.DrawArc2(cx, cy, innerR + rim, 0, 360)
		local mx, my = self:ScreenToLocal(gui.MouseX(), gui.MouseY())
		local dx, dy = mx - cx, my - cy
		local dist = math.sqrt(dx * dx + dy * dy)
		local hoverIndex, hoverStart, hoverEnd
		if dist >= innerR and dist <= outerR and animScale >= 0.9 then
			local ang = math.deg(math.atan2(dy, dx))
			if ang < 0 then ang = ang + 360 end
			local segAngle = 360 / num
			hoverIndex = math.floor(ang / segAngle) + 1
			hoverStart = (hoverIndex - 1) * segAngle
			hoverEnd = hoverIndex * segAngle
		end
		for i = 1, num do
			local segAngle = 360 / num
			local startAng = (i - 1) * segAngle
			local endAng = i * segAngle
			local verts = {}
			for deg = math.floor(startAng), math.floor(endAng) do
				local rad = math.rad(deg)
				verts[#verts + 1] = { x = cx + math.cos(rad) * outerR, y = cy + math.sin(rad) * outerR }
			end
			for deg = math.floor(endAng), math.floor(startAng), -1 do
				local rad = math.rad(deg)
				verts[#verts + 1] = { x = cx + math.cos(rad) * innerR, y = cy + math.sin(rad) * innerR }
			end
			if i % 2 == 0 then
				surface.SetDrawColor(Color(43, 43, 43, alpha_fg * animScale))
			else
				surface.SetDrawColor(Color(56, 56, 56, alpha_fg * animScale))
			end
			if #verts > 2 then
				draw.NoTexture()
				surface.DrawPoly(verts)
			end
		end
		if hoverIndex then
			local d = self.Dances[hoverIndex]
			self.ModelPreview.CurrentAnim = d and d.anim or nil
			surface.SetDrawColor(Color(97, 97, 97, alpha_hover * animScale))
			local verts = {}
			for deg = math.floor(hoverStart), math.floor(hoverEnd) do
				local rad = math.rad(deg)
				verts[#verts + 1] = { x = cx + math.cos(rad) * outerR, y = cy + math.sin(rad) * outerR }
			end
			for deg = math.floor(hoverEnd), math.floor(hoverStart), -1 do
				local rad = math.rad(deg)
				verts[#verts + 1] = { x = cx + math.cos(rad) * (innerR + 1), y = cy + math.sin(rad) * (innerR + 1) }
			end
			if #verts > 2 then
				draw.NoTexture()
				surface.DrawPoly(verts)
			end
			surface.DrawArc2(cx, cy, innerR + rim * 1.5, hoverStart, hoverEnd)
		else
			self.ModelPreview.CurrentAnim = nil
		end
		if animScale >= 0.6 then
			for i = 1, 6 do
				local dance = self.Dances[i]
				local segAngle = 360 / 6
				local midAng = math.rad((i - 0.5) * segAngle)
				local labelR = (outerR + innerR) / 2
				local lx = cx + math.cos(midAng) * labelR
				local ly = cy + math.sin(midAng) * labelR
				local textAlpha = math.min(alpha_text, alpha_text * ((animScale - 0.6) / 0.4))
				draw.SimpleText(dance and dance.name or "Vide", EPLIB.Fonts.Get(7, "Gotham Bold", true) or "DermaDefault", lx, ly, Color(255, 255, 255, textAlpha), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER, 1, Color(0, 0, 0, textAlpha))
			end
		end
		
		surface.SetDrawColor(Color(44, 44, 44, alpha_bg * animScale))
		surface.DrawArc2(cx, cy, innerR, 0, 360)
		local preR = innerR * 0.9
		surface.SetDrawColor(Color(61, 61, 61, alpha_fg * animScale))
		surface.DrawArc2(cx, cy, preR + rim, 0, 360)
	end
	function self.Panel:OnMousePressed(mc)
		if mc ~= MOUSE_LEFT then return end
		if self.AnimationStartTime then return end
		
		local cx, cy = self:GetWide() / 2, self:GetTall() / 2
		local mx, my = self:ScreenToLocal(gui.MouseX(), gui.MouseY())
		local dx, dy = mx - cx, my - cy
		local dist = math.sqrt(dx * dx + dy * dy)
		local animScale = self.AnimationScale or 1
		local outerR = self.OuterR * animScale
		local innerR = self.InnerR * animScale
		if dist < innerR or dist > outerR then return end
		local ang = math.deg(math.atan2(dy, dx))
		if ang < 0 then ang = ang + 360 end
		local segAngle = 360 / 6
		local idx = math.floor(ang / segAngle) + 1
		local chosen = self.Dances[idx]
		if chosen and chosen.anim then
			if LYGShop.frameDance.WeelDance.lock then return end
			LYGShop.frameDance.WeelDance.lock = true
			RunConsoleCommand("LYGSHOP_dance", chosen.id)
			RunConsoleCommand("simple_thirdperson_enable_toggle")
			timer.Simple(5, function()
				RunConsoleCommand("simple_thirdperson_enable_toggle")
				if LYGShop.frameDance.WeelDance then
					LYGShop.frameDance.WeelDance.lock = false
				end
			end)
			LocalPlayer():EmitSound("buttons/button14.wav", 75, 100)
		else
			LocalPlayer():EmitSound("buttons/button14.wav", 75, 100)
		end
		LYGShop.frameDance.WeelDance:Close()
	end
end 

function LYGShop.frameDance.WeelDance:Close()
	if IsValid(self.Panel) then
		if not self.Panel.IsClosing then
			self.Panel.IsClosing = true
			self.Panel.CloseStartTime = CurTime()
			self.Panel.CloseDuration = 0.2 
			self.Panel.CloseStartX = self.Panel.x
			self.Panel.CloseStartY = self.Panel.y
			self.Panel.CloseStartW = self.Panel:GetWide()
			self.Panel.CloseStartH = self.Panel:GetTall()
			
			self.Panel.Think = function(pnl)
				local elapsed = CurTime() - pnl.CloseStartTime
				local progress = math.min(elapsed / pnl.CloseDuration, 1)
				
				local easeProgress = math.pow(progress, 2)
				local reverseProgress = 1 - easeProgress
				
				local currentW = pnl.CloseStartW * reverseProgress
				local currentH = pnl.CloseStartH * reverseProgress
				local scrW, scrH = ScrW(), ScrH()
				local currentX = scrW / 2 - currentW / 2
				local currentY = scrH / 2 - currentH / 2
				
				pnl:SetPos(currentX, currentY)
				pnl:SetSize(currentW, currentH)
				pnl.AnimationScale = reverseProgress
				
				if progress >= 0.3 and pnl.ModelPreview:IsVisible() then
					pnl.ModelPreview:SetVisible(false)
				end
				
				if progress >= 1 then
					pnl:Remove()
					LYGShop.frameDance.WeelDance.Panel = nil
				end
			end
		end
	end
end

local lastOpen = 0
hook.Add("PlayerButtonDown", "DanceWheelOpen", function(ply, button)
	if ply == LocalPlayer() and input.GetKeyName(button) == EP.config["dance"] then
		if CurTime() - lastOpen < 2 then return end
		lastOpen = CurTime()
		if LYGShop and LYGShop.frameDance and LYGShop.frameDance.WeelDance then
			LYGShop.frameDance.WeelDance:Open()
		end
	end
end)

