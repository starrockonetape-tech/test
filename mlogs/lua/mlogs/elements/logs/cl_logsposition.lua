--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/logs/cl_logsposition.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:49: in main chunk
]]

local PANEL = {}
AccessorFunc(PANEL, "m_sFont", "Font")
AccessorFunc(PANEL, "m_sPosName", "PositionName")
local mLogsMat = CreateMaterial("mlogs_viewmat", "UnlitGeneric", {})
local mMdl, mMdl2 = Model("models/gman_high.mdl")

function PANEL:Init()
	self:SetFont("mLogs_help")
	self:SetPositionName("Unknown")
	self:SetMouseInputEnabled(true)
	self.close = self:Add("mLogs_button")
	self.close:SetText("X")

	self.close.DoClick = function()
		self:Remove()
	end

	self:CreateRT()
	self.vw, self.vh = 512, 512
	self.speed = 5
	self.mdls = {}
end

function PANEL:CreateRT()
	self.rt = GetRenderTarget("mlogs_positionview", 512, 512)
end

function PANEL:RenderRT(rt)
	render.PushRenderTarget(rt, 0, 0, self.vw, self.vh)
	render.ClearDepth()
	render.Clear(0, 0, 0, 0)
	cam.Start2D()

	render.RenderView({
		origin = self.origin,
		angles = self.ang,
		x = 0,
		y = 0,
		w = self.vw,
		h = self.vh,
		fov = 70,
		dopostprocess = false,
		drawhud = false,
		drawmonitors = false,
		drawviewmodel = false
	})

	cam.End2D()
	render.PopRenderTarget()
end

function PANEL:DrawRT(x, y, rt)
	mLogsMat:SetTexture("$basetexture", self.rt)
	surface.SetDrawColor(255, 255, 255, 100)
	surface.SetMaterial(mLogsMat)
	surface.DrawTexturedRect(x, y, self.vw, self.vh)
end

function PANEL:OnRemove()
	for k, v in pairs(self.mdls) do
		if (IsValid(v)) then
			v:Remove()
		end
	end
end

function PANEL:SetPositionData(data)
	data = mLogs.decompress(data)
	if (not data[1]) then return end
	local pos = data[1].pos - Vector(100, 100, -100)
	self.original = pos
	self.origin = pos
	self.ang = (data[1].pos - self.origin):Angle()

	for k, v in pairs(data) do
		local ply = ClientsideModel(util.IsValidModel(v.mdl) and v.mdl or mMdl)
		if (not IsValid(ply)) then return end
		ply:SetPos(v.pos)
		ply:SetAngles(v.ang)
		ply:SetSequence(v.seq)
		ply:SetCycle(v.cyc)
		ply.mLogs_3DLabel = v.nme
		ply:SetPoseParameter("aim_yaw", v.aim_yaw)
		ply:SetPoseParameter("aim_pitch", v.aim_pitch)
		ply:SetPoseParameter("move_yaw", v.move_yaw)
		table.insert(self.mdls, ply)
	end

	self.data = data
end

function PANEL:GetPositionData(data)
	return self.data or {}
end

function PANEL:Paint(w, h)
	draw.RoundedBox(0, 0, 0, w, h, mLogs.config.colors.border)
	draw.RoundedBox(0, 1, 1, w - 2, h - 2, mLogs.config.colors.bg)
	draw.SimpleText(mLogs.getLang("x_position", self:GetPositionName()), "mLogs_large", 4, h * 0.05, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
	draw.RoundedBox(0, 0, h * 0.1, w, 1, mLogs.config.colors.border)
	self:RenderRT(self.rt)
	self:DrawRT(1, h * 0.1 + 1, self.rt)
	draw.RoundedBox(0, 1, h * 0.95, w - 2, h * 0.05, Color(0, 0, 0, 200))
	draw.SimpleText(mLogs.getLang("position_instructions"), "mLogs_clearText", 4, h * 0.975, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
end

function PANEL:PerformLayout(w, h)
	self.close:SetSize(h * 0.1, h * 0.1)
	self.close:SetPos(w - self.close:GetWide(), 0)
end

function PANEL:Think()
	if (input.IsKeyDown(KEY_LSHIFT)) then
		self.speed = 10
	else
		self.speed = 5
	end

	local originDiff = Vector(0, 0, 0)

	if (input.IsKeyDown(KEY_W)) then
		originDiff = originDiff + self.ang:Forward() * self.speed
	end

	if (input.IsKeyDown(KEY_D)) then
		originDiff = originDiff + self.ang:Right() * self.speed
	end

	if (input.IsKeyDown(KEY_S)) then
		originDiff = originDiff - self.ang:Forward() * self.speed
	end

	if (input.IsKeyDown(KEY_A)) then
		originDiff = originDiff - self.ang:Right() * self.speed
	end

	if (input.IsKeyDown(KEY_SPACE)) then
		originDiff = originDiff + self.ang:Up() * self.speed
	end

	if (input.IsKeyDown(KEY_LCONTROL)) then
		originDiff = originDiff - self.ang:Up() * self.speed
	end

	local newOrigin = self.origin + originDiff
	if (self.original:DistToSqr(newOrigin) > 500000) then return end
	self.origin = newOrigin

	if (input.IsKeyDown(KEY_UP)) then
		self.ang.pitch = self.ang.pitch - 100 * FrameTime()

		if (self.ang.pitch >= 90 or self.ang.pitch <= -90) then
			self.ang.pitch = self.ang.pitch > 0 and 90 or -90
		end
	end

	if (input.IsKeyDown(KEY_DOWN)) then
		self.ang.pitch = self.ang.pitch + 100 * FrameTime()

		if (self.ang.pitch >= 90 or self.ang.pitch <= -90) then
			self.ang.pitch = self.ang.pitch > 0 and 90 or -90
		end
	end

	if (input.IsKeyDown(KEY_LEFT)) then
		self.ang.yaw = self.ang.yaw + 100 * FrameTime()

		if (self.ang.yaw >= 360 or self.ang.yaw <= -360) then
			self.ang.yaw = 0
		end
	end

	if (input.IsKeyDown(KEY_RIGHT)) then
		self.ang.yaw = self.ang.yaw - 100 * FrameTime()

		if (self.ang.yaw >= 360 or self.ang.yaw <= -360) then
			self.ang.yaw = 0
		end
	end

	local mousex = math.Clamp(gui.MouseX(), 1, ScrW() - 1)
	local mousey = math.Clamp(gui.MouseY(), 1, ScrH() - 1)
	local x, y = self:GetPos()
	local w, h = self:GetSize()
	local localx = mousex - x
	local localy = mousey - y

	if ((localx >= 0 and localx <= w) and (localy >= h * 0.1 and localy <= h)) then
		self:SetCursor("hand")

		if (input.IsMouseDown(MOUSE_LEFT)) then
			local fracX, fracY = (localx / (w * 0.5)) - 1, (localy / (h * 0.5)) - 1
			local newPitch = self.ang.pitch + (math.Clamp(fracY, -0.1, 0.1) * 5)

			if (newPitch > 90) then
				newPitch = 90
			end

			if (newPitch < -90) then
				newPitch = -90
			end

			local newYaw = self.ang.yaw - (math.Clamp(fracX, -0.1, 0.1) * 5)

			if (newYaw > 360) then
				newYaw = 0
			end

			if (newYaw < -360) then
				newYaw = 0
			end

			if (fracX > 0.3) then
				input.SetCursorPos(ScrW() * 0.5 + (0.1 * w), mousey)
			elseif (fracX < -0.3) then
				input.SetCursorPos(ScrW() * 0.5 - (0.1 * w), mousey)
			end

			if (fracY > 0.3) then
				input.SetCursorPos(mousex, ScrH() * 0.5 + (0.1 * h))
			elseif (fracY < -0.3) then
				input.SetCursorPos(mousex, ScrH() * 0.5 - (0.1 * h))
			end

			self.ang = Angle(newPitch, newYaw, self.ang.roll)
			self:SetCursor("blank")
		end

		return
	end

	if (self.Dragging) then
		local x = mousex - self.Dragging[1]
		local y = mousey - self.Dragging[2]
		x = math.Clamp(x, 0, ScrW() - self:GetWide())
		y = math.Clamp(y, 0, ScrH() - self:GetTall())
		self:SetPos(x, y)
	end

	if (self.Hovered and mousey < (self.y + 24)) then
		self:SetCursor("sizeall")

		return
	end

	self:SetCursor("arrow")
end

function PANEL:OnMousePressed()
	if (gui.MouseY() < (self.y + 24)) then
		self.Dragging = {gui.MouseX() - self.x, gui.MouseY() - self.y}

		self:MouseCapture(true)

		return
	end
end

function PANEL:OnMouseReleased()
	self.Dragging = nil
	self:MouseCapture(false)
end

vgui.Register("mLogs_positionView", PANEL, "EditablePanel")

hook.Add("PostDrawTranslucentRenderables", "mLogs_LogsPosition", function()
	if (not ValidPanel(mLogs.positionView) or not mLogs.positionView.mdls) then return end

	for k, v in pairs(mLogs.positionView.mdls or {}) do
		if (IsValid(v) and v.mLogs_3DLabel) then
			surface.SetFont("mLogs_positionView")
			local sizeW = select(1, surface.GetTextSize(v.mLogs_3DLabel))
			local pos = (v:GetPos() + Vector(sizeW * 0.06, 0, 85))

			for _, yaw in pairs({0, 180}) do
				local a = Angle(0, 0, 0)
				a = (pos - mLogs.positionView.origin):GetNormal():Angle()
				a:RotateAroundAxis(a:Forward(), 90)
				a:RotateAroundAxis(a:Right(), 90)
				cam.Start3D2D(pos, a, 0.1)
				draw.DrawText(v.mLogs_3DLabel or "", "mLogs_positionView", 0, 0, Color(200, 50, 50))
				cam.End3D2D()
			end
		end
	end
end)