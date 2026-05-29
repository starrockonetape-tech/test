--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_staff/lua/epstaff/modules/camview/cl_camview.lua
	trace: addons/lyg_staff/lua/autorun/load_ep_staff.lua:7: in function 'ClientFile'
	addons/lyg_staff/lua/autorun/load_ep_staff.lua:48: in main chunk
]]

local RT_W, RT_H   = 640, 360
local AUTO_CLOSE_S = 600

local CAM_SLOTS = {}

local function ssx(n) return (ss and ss(n)) or n end
local function getFont(sz)
	if EPLIB and EPLIB.Fonts and EPLIB.Fonts.Get then
		return EPLIB.Fonts.Get(sz or 6, "Gotham Bold", true)
	end
	return "DermaDefault"
end

local ORANGE    = Color(255, 153, 0)
local BG_DARK   = Color(20, 20, 24, 225)
local BG_TITLE  = Color(22, 22, 28, 255)
local BG_BTN    = Color(52, 52, 60, 200)
local BG_RED    = Color(88, 34, 34, 220)
local BG_INFO   = Color(10, 10, 14, 230)
local HP_COLOR  = Color(46, 204, 113)
local ARM_COLOR = Color(52, 152, 219)
local TXT_WHITE = Color(235, 240, 245)
local TXT_DIM   = Color(140, 145, 155)

EPStaff.Cameras = EPStaff.Cameras or {}
local cameras   = EPStaff.Cameras

local function ensureSlot(idx)
	if CAM_SLOTS[idx] then return CAM_SLOTS[idx] end
	local rt = GetRenderTarget("EPStaff_CamRT_" .. idx, RT_W, RT_H)
	if not rt then return nil end
	local mat = CreateMaterial("EPStaff_CamMat_" .. idx, "UnlitGeneric", { ["$nolod"] = "1" })
	mat:SetTexture("$basetexture", rt)
	CAM_SLOTS[idx] = { rt = rt, mat = mat }
	return CAM_SLOTS[idx]
end

local function renderAllCameras()
	local toClose = nil
	for sid, cam in pairs(cameras) do
		if not IsValid(cam.target) then
			local recovered = player.GetBySteamID64(sid)
			if IsValid(recovered) then
				cam.target = recovered
			else
				toClose = toClose or {}
				toClose[#toClose + 1] = sid
			end
		else
			render.PushRenderTarget(cam.rt)
				render.Clear(0, 0, 0, 255, true, true)
				render.RenderView({
					origin     = cam.target:GetShootPos(),
					angles     = cam.target:EyeAngles(),
					fov        = 90,
					drawviewer = false,
					w          = RT_W,
					h          = RT_H,
					x          = 0,
					y          = 0,
				})
			render.PopRenderTarget()
		end
	end
	if toClose then
		for _, sid in ipairs(toClose) do
			local cam = cameras[sid]
			if cam and IsValid(cam.frame) then cam.frame:Remove() end
		end
	end
end

local function updateHook()
	if next(cameras) then
		hook.Add("PreRender", "EPStaff:CamView:Render", renderAllCameras)
	else
		hook.Remove("PreRender", "EPStaff:CamView:Render")
	end
end

local function getNextSlot()
	local used = {}
	for _, cam in pairs(cameras) do used[cam.idx] = true end
	local i = 1
	while used[i] do i = i + 1 end
	return i
end

local function calcPos(slot)
	local FW  = ssx(360)
	local FH  = ssx(30) + math.floor(FW * RT_H / RT_W) + ssx(26)
	return ScrW() - FW - ssx(20), ssx(80) + (slot - 1) * (FH + ssx(8))
end

local function BuildCamFrame(ply, sid64, slot)
	local TITLE_H   = ssx(30)
	local FW        = ssx(360)
	local CONTENT_H = math.floor(FW * RT_H / RT_W)
	local INFO_H    = ssx(26)
	local FH        = TITLE_H + CONTENT_H + INFO_H

	local slotData = ensureSlot(slot)
	if not slotData then return nil end

	local frame = vgui.Create("DFrame")
	frame:SetSize(FW, FH)
	frame:SetPos(calcPos(slot))
	frame:SetTitle("")
	frame:ShowCloseButton(false)
	frame:SetDraggable(true)

	local ephudKey = "CamView_" .. slot
	if EPHUD then
		if IsValid(EPHUD.Components[ephudKey]) then
			EPHUD.Components[ephudKey]:Remove()
		end
		EPHUD:ApplyModifications(ephudKey, frame)
		EPHUD.Components[ephudKey] = frame
	end

	frame.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, BG_DARK)
		surface.DrawRect(0, TITLE_H - ssx(2), w, ssx(2))
		draw.SimpleText("CAM", getFont(4.5), ssx(8), TITLE_H / 2, ORANGE, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		local cam = cameras[sid64]
		if cam and IsValid(cam.target) then
			draw.SimpleText(cam.target:Nick(), getFont(5), ssx(48), TITLE_H / 2, TXT_WHITE, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end
	end

	local drag = { active = false, ox = 0, oy = 0 }
	frame.Think = function(self)
		if not self:IsHovered() then drag.active = false; return end
		if not input.IsMouseDown(MOUSE_LEFT) then drag.active = false; return end
		local mx, my = gui.MouseX(), gui.MouseY()
		if not drag.active then
			local sx, sy = self:LocalToScreen(0, 0)
			if my <= sy + TITLE_H then
				drag.active = true
				drag.ox     = mx - sx
				drag.oy     = my - sy
			end
			return
		end
		self:SetPos(
			math.Clamp(mx - drag.ox, 0, ScrW() - self:GetWide()),
			math.Clamp(my - drag.oy, 0, ScrH() - self:GetTall())
		)
	end

	local closeBtn = vgui.Create("DButton", frame)
	closeBtn:SetSize(ssx(24), ssx(24))
	closeBtn:SetPos(FW - ssx(28), ssx(3))
	closeBtn:SetText("")
	closeBtn:SetCursor("hand")
	closeBtn.Paint = function(self, w, h)
		draw.RoundedBox(4, 0, 0, w, h, self:IsHovered() and BG_RED or BG_BTN)
		draw.SimpleText("X", getFont(5), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end
	closeBtn.DoClick = function()
		if IsValid(frame) then frame:Remove() end
	end

	local view = vgui.Create("DPanel", frame)
	view:SetPos(0, TITLE_H)
	view:SetSize(FW, CONTENT_H)
	view.Paint = function(self, w, h)
		surface.SetMaterial(slotData.mat)
		surface.SetDrawColor(255, 255, 255, 255)
		surface.DrawTexturedRect(0, 0, w, h)
	end

	local info = vgui.Create("DPanel", frame)
	info:SetPos(0, TITLE_H + CONTENT_H)
	info:SetSize(FW, INFO_H)
	info.Paint = function(self, w, h)
		draw.RoundedBoxEx(6, 0, 0, w, h, BG_INFO, false, false, true, true)
		local cam = cameras[sid64]
		if not cam or not IsValid(cam.target) then return end
		local tgt   = cam.target
		local hp    = math.Clamp(tgt:Health() / math.max(tgt:GetMaxHealth(), 1), 0, 1)
		local armor = math.Clamp(tgt:Armor()  / math.max(tgt:GetMaxArmor(),  1), 0, 1)
		local half  = w / 2
		local barH  = ssx(5)
		local barY  = h - ssx(8)
		local pad   = ssx(8)

		draw.SimpleText("HP "  .. tgt:Health(), getFont(3.5), pad,        ssx(4), HP_COLOR,  TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
		draw.SimpleText("ARM " .. tgt:Armor(),  getFont(3.5), half + pad, ssx(4), ARM_COLOR, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

		draw.RoundedBox(3, pad,        barY, half - pad * 2, barH, Color(30, 30, 30, 200))
		draw.RoundedBox(3, pad,        barY, (half - pad * 2) * hp,    barH, HP_COLOR)

		draw.RoundedBox(3, half + pad, barY, half - pad * 2, barH, Color(30, 30, 30, 200))
		draw.RoundedBox(3, half + pad, barY, (half - pad * 2) * armor, barH, ARM_COLOR)
	end

	frame.OnRemove = function()
		local cam = cameras[sid64]
		if cam then
			if cam.timerName then timer.Remove(cam.timerName) end
			if EPHUD and EPHUD.Components[ephudKey] == frame then
				EPHUD.Components[ephudKey] = nil
			end
			cameras[sid64] = nil
			updateHook()
			net.Start("EPStaff:CamClosed")
			net.WriteString(sid64)
			net.SendToServer()
		end
	end

	return frame
end

function EPStaff.OpenCamView(ply)
	if not IsValid(ply) then return end
	local sid64 = ply:SteamID64()

	if cameras[sid64] then
		if IsValid(cameras[sid64].frame) then cameras[sid64].frame:Remove() end
		return
	end

	local slot  = getNextSlot()
	local frame = BuildCamFrame(ply, sid64, slot)
	if not frame then
		print("[EPStaff] CamView: impossible de creer le render target pour " .. ply:Nick())
		return
	end

	local timerName = "EPStaff:CamAutoClose:" .. sid64
	cameras[sid64]  = {
		frame     = frame,
		rt        = CAM_SLOTS[slot].rt,
		mat       = CAM_SLOTS[slot].mat,
		target    = ply,
		idx       = slot,
		timerName = timerName,
	}

	if not EPStaff.Prefs or EPStaff.Prefs.cam_auto_close ~= false then
		timer.Create(timerName, AUTO_CLOSE_S, 1, function()
			local cam = cameras[sid64]
			if cam and IsValid(cam.frame) then cam.frame:Remove() end
		end)
	end

	updateHook()

	net.Start("EPStaff:CamOpened")
	net.WriteString(sid64)
	net.SendToServer()
end

concommand.Add("epstaff_closecam", function()
	for _, cam in pairs(cameras) do
		if IsValid(cam.frame) then cam.frame:Remove() end
	end
end)
