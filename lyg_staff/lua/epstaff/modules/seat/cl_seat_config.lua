--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_staff/lua/epstaff/modules/seat/cl_seat_config.lua
	trace: addons/lyg_staff/lua/autorun/load_ep_staff.lua:7: in function 'ClientFile'
	addons/lyg_staff/lua/autorun/load_ep_staff.lua:53: in main chunk
]]

local ACCENT       = EPLIB.Colors.Get("orange") or Color(235, 145, 50)
local BG_FRAME     = Color(22, 22, 26, 248)
local BG_HDR       = Color(30, 30, 35, 255)
local BG_SEAT      = Color(36, 36, 42, 235)
local BG_SEAT_HDR  = Color(44, 44, 52, 255)
local BG_SPOT      = Color(26, 26, 32, 220)
local BG_BTN       = Color(52, 52, 60, 220)
local BG_BTN_HOV   = Color(70, 70, 80, 240)
local BG_GREEN     = Color(30, 58, 30, 220)
local BG_GREEN_HOV = Color(42, 80, 42, 240)
local BG_RED       = Color(62, 26, 26, 220)
local BG_RED_HOV   = Color(88, 34, 34, 240)
local TEXT_PRIMARY = Color(235, 240, 245)
local TEXT_DIM     = Color(150, 155, 165)
local TEXT_ACCENT  = Color(235, 145, 50)

local function ssx(n) return (ss and ss(n)) or n end
local function getFont(sz)
	if EPLIB and EPLIB.Fonts and EPLIB.Fonts.Get then
		return EPLIB.Fonts.Get(sz or 6, "Gotham Bold", true)
	end
	return "DermaDefault"
end

local cfgData   = nil
local mainFrame = nil

local function fmtPos(p)
	if not istable(p) then return "0 / 0 / 0" end
	return string.format("%.0f / %.0f / %.0f", p.x or 0, p.y or 0, p.z or 0)
end

local function fmtAng(a)
	if not istable(a) then return "P:0  Y:0" end
	return string.format("P:%.0f  Y:%.0f", a.p or 0, a.y or 0)
end

local function capturePos()
	local pos = LocalPlayer():GetPos()
	local ang = LocalPlayer():EyeAngles()
	return
		{ x = math.Round(pos.x, 1), y = math.Round(pos.y, 1), z = math.Round(pos.z, 1) },
		{ p = math.Round(ang.p, 1), y = math.Round(ang.y, 1), r = 0 }
end

local function OpenConfigPanel()
	if IsValid(mainFrame) then mainFrame:Remove() end
	if not cfgData then return end

	local W      = ssx(620)
	local CARD_W = W - ssx(16)

	local HDR_H      = ssx(38)
	local SEC_H      = ssx(22)
	local SPOT_H     = ssx(30)
	local ADD_XTRA_H = ssx(30)
	local CARD_PAD_B = ssx(8)

	local function SeatCardH(seat)
		return HDR_H + SEC_H + SPOT_H * 2 + (#(seat.extra_spots or {}) * SPOT_H) + ADD_XTRA_H + CARD_PAD_B
	end

	local TOP_H      = ssx(44)
	local BOT_H      = ssx(52)
	local ADD_ROW_H  = ssx(36)
	local MAX_SCROLL = ssx(500)

	local contentH = ADD_ROW_H + ssx(6)
	for _, s in ipairs(cfgData) do contentH = contentH + SeatCardH(s) + ssx(6) end
	local scrollH = math.min(contentH, MAX_SCROLL)
	local frameH  = TOP_H + ssx(4) + scrollH + BOT_H

	mainFrame = vgui.Create("DFrame")
	mainFrame:SetSize(W, frameH)
	mainFrame:Center()
	mainFrame:SetTitle("")
	mainFrame:ShowCloseButton(false)
	mainFrame:SetDraggable(true)
	mainFrame:MakePopup()

	mainFrame.Paint = function(self, w, h)
		draw.RoundedBox(8, 0, 0, w, h, BG_FRAME)
		draw.RoundedBoxEx(8, 0, 0, w, TOP_H, BG_HDR, true, true, false, false)
		surface.SetDrawColor(ACCENT)
		surface.DrawRect(0, TOP_H, w, ssx(2))
		draw.SimpleText("Configuration des Salles de Seat", getFont(6), ssx(14), TOP_H / 2, TEXT_PRIMARY, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
	end

	local closeBtn = vgui.Create("DButton", mainFrame)
	closeBtn:SetSize(ssx(28), ssx(28))
	closeBtn:SetPos(W - ssx(34), ssx(8))
	closeBtn:SetText("")
	closeBtn:SetCursor("hand")
	closeBtn.Paint = function(self, w, h)
		draw.RoundedBox(5, 0, 0, w, h, self:IsHovered() and BG_RED_HOV or BG_BTN)
		draw.SimpleText("X", getFont(6), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end
	closeBtn.DoClick = function() mainFrame:Remove() end

	local scroll = vgui.Create("DScrollPanel", mainFrame)
	scroll:SetPos(ssx(8), TOP_H + ssx(4))
	scroll:SetSize(W - ssx(16), scrollH)

	local sbar = scroll:GetVBar()
	sbar:SetWide(ssx(4))
	sbar.Paint         = function(_, w, h) draw.RoundedBox(2, 0, 0, w, h, Color(0, 0, 0, 40)) end
	sbar.btnUp.Paint   = function() end
	sbar.btnDown.Paint = function() end
	sbar.btnGrip.Paint = function(_, w, h) draw.RoundedBox(2, 0, 0, w, h, ACCENT) end

	local addSeatRow = scroll:Add("DPanel")
	addSeatRow:Dock(TOP)
	addSeatRow:SetTall(ADD_ROW_H)
	addSeatRow:DockMargin(0, 0, 0, ssx(6))
	addSeatRow.Paint = nil

	local addSeatBtn = vgui.Create("DButton", addSeatRow)
	addSeatBtn:SetPos(0, ssx(5))
	addSeatBtn:SetSize(ssx(210), ssx(26))
	addSeatBtn:SetText("")
	addSeatBtn:SetCursor("hand")
	addSeatBtn.Paint = function(self, w, h)
		draw.RoundedBox(5, 0, 0, w, h, self:IsHovered() and BG_GREEN_HOV or BG_GREEN)
		draw.SimpleText("+ Ajouter une salle", getFont(5), w / 2, h / 2, TEXT_PRIMARY, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end
	addSeatBtn.DoClick = function()
		table.insert(cfgData, {
			name        = "Salle " .. (#cfgData + 1),
			admin_spot  = { pos = {x=0,y=0,z=0}, ang = {p=0,y=0,r=0} },
			player_spot = { pos = {x=0,y=0,z=0}, ang = {p=0,y=0,r=0} },
			extra_spots = {},
		})
		OpenConfigPanel()
	end

	local CAP_W = ssx(86)
	local DEL_W = ssx(24)
	local ROW_W = CARD_W - ssx(16)
	local ROW_H = SPOT_H - ssx(4)

	local function SpotRow(parent, yPos, label, spot, onDelete)
		local capX = ROW_W - CAP_W - (onDelete and (DEL_W + ssx(4)) or 0) - ssx(4)

		local row = vgui.Create("DPanel", parent)
		row:SetPos(ssx(8), yPos)
		row:SetSize(ROW_W, ROW_H)
		row.Paint = function(self, w, h)
			draw.RoundedBox(4, 0, 0, w, h, BG_SPOT)
			draw.SimpleText(label,            getFont(4.5), ssx(8),   h / 2, TEXT_ACCENT,  TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText(fmtPos(spot.pos), getFont(4),   ssx(72),  h / 2, TEXT_PRIMARY, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText(fmtAng(spot.ang), getFont(4),   ssx(248), h / 2, TEXT_DIM,     TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end

		local capBtn = vgui.Create("DButton", row)
		capBtn:SetPos(capX, ssx(3))
		capBtn:SetSize(CAP_W, ROW_H - ssx(6))
		capBtn:SetText("")
		capBtn:SetCursor("hand")
		capBtn.Paint = function(self, w, h)
			draw.RoundedBox(4, 0, 0, w, h, self:IsHovered() and BG_BTN_HOV or BG_BTN)
			draw.SimpleText("Capturer", getFont(4), w / 2, h / 2, TEXT_PRIMARY, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end
		capBtn.DoClick = function()
			spot.pos, spot.ang = capturePos()
		end

		if onDelete then
			local delBtn = vgui.Create("DButton", row)
			delBtn:SetPos(ROW_W - DEL_W, ssx(3))
			delBtn:SetSize(DEL_W - ssx(2), ROW_H - ssx(6))
			delBtn:SetText("")
			delBtn:SetCursor("hand")
			delBtn.Paint = function(self, w, h)
				draw.RoundedBox(4, 0, 0, w, h, self:IsHovered() and BG_RED_HOV or BG_RED)
				draw.SimpleText("X", getFont(5), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
			end
			delBtn.DoClick = onDelete
		end
	end

	for seatIdx, seat in ipairs(cfgData) do
		local cardH    = SeatCardH(seat)
		local cardPane = scroll:Add("DPanel")
		cardPane:Dock(TOP)
		cardPane:SetTall(cardH)
		cardPane:DockMargin(0, 0, 0, ssx(6))
		cardPane.Paint = function(self, w, h)
			draw.RoundedBox(6, 0, 0, w, h, BG_SEAT)
			surface.SetDrawColor(ACCENT)
			surface.DrawRect(0, 0, ssx(3), h)
		end

		local hdr = vgui.Create("DPanel", cardPane)
		hdr:SetPos(0, 0)
		hdr:SetSize(CARD_W, HDR_H)
		hdr.Paint = function(self, w, h)
			draw.RoundedBoxEx(6, 0, 0, w, h, BG_SEAT_HDR, true, true, false, false)
		end

		local nameEntry = vgui.Create("DTextEntry", hdr)
		nameEntry:SetPos(ssx(10), ssx(9))
		nameEntry:SetSize(ssx(260), ssx(20))
		nameEntry:SetText(seat.name)
		nameEntry:SetFont(getFont(5))
		nameEntry:SetTextColor(TEXT_PRIMARY)
		nameEntry.OnChange = function(self) seat.name = self:GetValue() end

		local delSeatBtn = vgui.Create("DButton", hdr)
		delSeatBtn:SetSize(ssx(72), ssx(22))
		delSeatBtn:SetPos(CARD_W - ssx(78), ssx(8))
		delSeatBtn:SetText("")
		delSeatBtn:SetCursor("hand")
		delSeatBtn.Paint = function(self, w, h)
			draw.RoundedBox(5, 0, 0, w, h, self:IsHovered() and BG_RED_HOV or BG_RED)
			draw.SimpleText("Supprimer", getFont(3.5), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end
		delSeatBtn.DoClick = function()
			table.remove(cfgData, seatIdx)
			OpenConfigPanel()
		end

		local body = vgui.Create("DPanel", cardPane)
		body:SetPos(0, HDR_H)
		body:SetSize(CARD_W, cardH - HDR_H)
		body.Paint = nil

		local secLbl = vgui.Create("DLabel", body)
		secLbl:SetPos(ssx(10), ssx(4))
		secLbl:SetSize(ssx(300), ssx(16))
		secLbl:SetText("Spots de teleportation")
		secLbl:SetFont(getFont(4))
		secLbl:SetTextColor(TEXT_DIM)

		local y = SEC_H
		SpotRow(body, y, "Admin",  seat.admin_spot,  nil)
		y = y + SPOT_H
		SpotRow(body, y, "Joueur", seat.player_spot, nil)
		y = y + SPOT_H

		for eIdx, extra in ipairs(seat.extra_spots or {}) do
			local capturedIdx   = eIdx
			local capturedExtra = extra
			SpotRow(body, y, "Extra " .. eIdx, capturedExtra, function()
				table.remove(seat.extra_spots, capturedIdx)
				OpenConfigPanel()
			end)
			y = y + SPOT_H
		end

		local addExtraBtn = vgui.Create("DButton", body)
		addExtraBtn:SetPos(ssx(8), y + ssx(2))
		addExtraBtn:SetSize(ssx(200), ssx(24))
		addExtraBtn:SetText("")
		addExtraBtn:SetCursor("hand")
		addExtraBtn.Paint = function(self, w, h)
			draw.RoundedBox(4, 0, 0, w, h, self:IsHovered() and BG_GREEN_HOV or BG_GREEN)
			draw.SimpleText("+ Ajouter un spot extra", getFont(4), w / 2, h / 2, TEXT_PRIMARY, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end
		addExtraBtn.DoClick = function()
			table.insert(seat.extra_spots, { pos = {x=0,y=0,z=0}, ang = {p=0,y=0,r=0} })
			OpenConfigPanel()
		end
	end

	local bottomY = TOP_H + ssx(4) + scrollH + ssx(10)

	local saveBtn = vgui.Create("DButton", mainFrame)
	saveBtn:SetSize(ssx(140), ssx(32))
	saveBtn:SetPos(W - ssx(148), bottomY)
	saveBtn:SetText("")
	saveBtn:SetCursor("hand")
	saveBtn.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, self:IsHovered() and Color(46, 140, 46, 240) or Color(35, 110, 35, 220))
		draw.SimpleText("Sauvegarder", getFont(5), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end
	saveBtn.DoClick = function()
		net.Start("EPStaff:SeatCfgSave")
		net.WriteString(util.TableToJSON(cfgData, false))
		net.SendToServer()
		mainFrame:Remove()
	end

	local cancelBtn = vgui.Create("DButton", mainFrame)
	cancelBtn:SetSize(ssx(100), ssx(32))
	cancelBtn:SetPos(W - ssx(258), bottomY)
	cancelBtn:SetText("")
	cancelBtn:SetCursor("hand")
	cancelBtn.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, self:IsHovered() and BG_BTN_HOV or BG_BTN)
		draw.SimpleText("Annuler", getFont(5), w / 2, h / 2, TEXT_DIM, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end
	cancelBtn.DoClick = function() mainFrame:Remove() end
end

net.Receive("EPStaff:SeatCfgSync", function()
	cfgData = util.JSONToTable(net.ReadString()) or {}
	OpenConfigPanel()
end)

concommand.Add("epstaff_seat_config", function()
	if LocalPlayer():GetNWInt("StaffRank", 0) < 9 then
		LocalPlayer():ChatPrint("[LYG] Permission insuffisante.")
		return
	end
	net.Start("EPStaff:SeatCfgGet")
	net.SendToServer()
end)
