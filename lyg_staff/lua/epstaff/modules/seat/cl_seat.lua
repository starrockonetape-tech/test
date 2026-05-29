--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_staff/lua/epstaff/modules/seat/cl_seat.lua
	trace: addons/lyg_staff/lua/autorun/load_ep_staff.lua:7: in function 'ClientFile'
	addons/lyg_staff/lua/autorun/load_ep_staff.lua:51: in main chunk
]]

EPStaff.Seat         = EPStaff.Seat         or {}
EPStaff.Seat.current = EPStaff.Seat.current or nil 
EPStaff.Seat.hud     = EPStaff.Seat.hud     or nil 


local ACCENT       = EPLIB.Colors.Get("orange") or Color(235, 145, 50)
local BG_MAIN      = Color(20, 20, 24, 225)
local BG_LABEL     = Color(35, 35, 40, 220)
local BG_CARD      = Color(40, 40, 45, 220)
local BG_CARD_HOV  = Color(58, 48, 48, 245)
local BG_ADD       = Color(35, 50, 35, 220)
local BG_ADD_HOV   = Color(48, 68, 48, 245)
local TEXT_PRIMARY = Color(235, 240, 245)
local TEXT_DIM     = Color(160, 165, 175)
local COLOR_REMOVE = Color(200, 55, 55)
local COLOR_GREEN  = Color(46, 204, 113)

local function ssx(n) return (ss and ss(n)) or n end
local function getFont(sz, bold)
	if EPLIB.Fonts and EPLIB.Fonts.Get then
		return EPLIB.Fonts.Get(sz or 6, "Gotham Bold", true)
	end
	return "DermaDefault"
end

local CARD_W  = ssx(78)
local CARD_H  = ssx(90)
local PAD     = ssx(8)
local LABEL_W = ssx(72)
local ADD_W   = ssx(48)
local BAR_H   = CARD_H + PAD * 2


local function BuildSeatHUD()
	if IsValid(EPStaff.Seat.hud) then
		if EPHUD and EPHUD.Components["Seat"] == EPStaff.Seat.hud then
			EPHUD.Components["Seat"] = nil
		end
		EPStaff.Seat.hud:Remove()
		EPStaff.Seat.hud = nil
	end

	local seat = EPStaff.Seat.current
	if not seat or not seat.active then return end

	local members = {}
	for _, ply in ipairs(seat.members) do
		if IsValid(ply) then table.insert(members, ply) end
	end

	local barW = PAD + LABEL_W + PAD + (#members * (CARD_W + PAD)) + ADD_W + PAD

	local frame = vgui.Create("DFrame")
	EPStaff.Seat.hud = frame
	frame:SetSize(barW, BAR_H)
	frame:SetPos(ScrW() / 2 - barW / 2, ScrH() - BAR_H - ssx(10))
	frame:SetTitle("")
	frame:ShowCloseButton(false)
	frame:SetDraggable(false)
	frame.deactivatable = false

	if EPHUD then
		if IsValid(EPHUD.Components["Seat"]) then
			EPHUD.Components["Seat"]:Remove()
		end
		EPHUD:ApplyModifications("Seat", frame)
		EPHUD.Components["Seat"] = frame
	end

	frame.OnRemove = function()
		if EPHUD and EPHUD.Components["Seat"] == frame then
			EPHUD.Components["Seat"] = nil
		end
	end

	frame.Paint = function(self, w, h)
		draw.RoundedBox(8, 0, 0, w, h, BG_MAIN)
	end

	local labelPnl = vgui.Create("DPanel", frame)
	labelPnl:SetPos(PAD, PAD)
	labelPnl:SetSize(LABEL_W, CARD_H)
	labelPnl.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, BG_LABEL)
		draw.SimpleText("SEAT",       getFont(4,   true), w / 2, h / 2 - ssx(8),  TEXT_DIM,     TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		draw.SimpleText(seat.name,    getFont(5,   true), w / 2, h / 2 + ssx(5),  ACCENT,       TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		draw.SimpleText(#members .. " joueur(s)", getFont(3.5, false), w / 2, h - ssx(10), TEXT_DIM, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end

	local curX = PAD + LABEL_W + PAD

	for _, ply in ipairs(members) do
		local capturedPly = ply

		local card = vgui.Create("DPanel", frame)
		card:SetPos(curX, PAD)
		card:SetSize(CARD_W, CARD_H)

		local mdl = vgui.Create("DModelPanel", card)
		mdl:SetSize(CARD_W, CARD_H - ssx(20))
		mdl:SetPos(0, 0)
		mdl:SetModel(capturedPly:GetModel())
		mdl:SetFOV(55)
		mdl:SetCamPos(Vector(55, 0, 62))
		mdl:SetLookAt(Vector(0, 0, 45))
		mdl:SetAmbientLight(Color(190, 190, 190))
		function mdl:LayoutEntity(ent) end
		local mdlEnt = mdl:GetEntity()
		if IsValid(mdlEnt) then
			mdlEnt:SetSkin(capturedPly:GetSkin())
			local bgs = capturedPly:GetBodyGroups()
			if bgs then
				for _, bg in ipairs(bgs) do
					mdlEnt:SetBodygroup(bg.id, capturedPly:GetBodygroup(bg.id))
				end
			end
		end

		card.Paint = function(self, w, h)
			local hov = self:IsHovered()
			draw.RoundedBox(6, 0, 0, w, h, hov and BG_CARD_HOV or BG_CARD)
			draw.SimpleText(capturedPly:Nick(), getFont(3.5, false), w / 2, h - ssx(9), TEXT_PRIMARY, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
			if hov then
				draw.RoundedBox(6, 0, 0, w, CARD_H - ssx(20), Color(0, 0, 0, 55))
			end
		end
		local xBtn = vgui.Create("DButton", card)
		xBtn:SetSize(ssx(18), ssx(18))
		xBtn:SetPos(CARD_W - ssx(20), ssx(3))
		xBtn:SetText("")
		xBtn:SetCursor("hand")
		xBtn.Paint = function(self, w, h)
			if not card:IsHovered() and not self:IsHovered() then return end
			draw.RoundedBox(4, 0, 0, w, h, self:IsHovered() and COLOR_REMOVE or Color(160, 40, 40, 180))
			draw.SimpleText("×", getFont(6, true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end
		xBtn.DoClick = function()
			net.Start("EPStaff:SeatKick")
			net.WriteEntity(capturedPly)
			net.SendToServer()
		end
		local clickArea = vgui.Create("DButton", card)
		clickArea:SetPos(0, 0)
		clickArea:SetSize(CARD_W - ssx(20), CARD_H - ssx(20))
		clickArea:SetText("")
		clickArea:SetDrawBackground(false)
		clickArea:SetCursor("hand")
		clickArea.DoClick = function()
			local menu = DermaMenu()
			menu:AddOption("Goto", function()
				net.Start("EPStaff:Staff"); net.WriteUInt(10, 6); net.WriteEntity(capturedPly); net.SendToServer()
			end)
			menu:AddOption("TP vers moi", function()
				net.Start("EPStaff:Staff"); net.WriteUInt(1, 6); net.WriteEntity(capturedPly); net.SendToServer()
			end)
			menu:AddOption("Spectate", function()
				RunConsoleCommand("say", "/spectate " .. capturedPly:UserID())
			end)
			menu:AddSpacer()
			menu:AddOption("Retirer du seat", function()
				net.Start("EPStaff:SeatKick"); net.WriteEntity(capturedPly); net.SendToServer()
			end)
			menu:Open()
		end

		curX = curX + CARD_W + PAD
	end
	local addBtn = vgui.Create("DButton", frame)
	addBtn:SetPos(curX, PAD)
	addBtn:SetSize(ADD_W, CARD_H)
	addBtn:SetText("")
	addBtn:SetCursor("hand")
	addBtn.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, self:IsHovered() and BG_ADD_HOV or BG_ADD)
		draw.SimpleText("+", getFont(10, true), w / 2, h / 2, COLOR_GREEN, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end
	addBtn.DoClick = function()
		if IsValid(EPStaff._seatSearchPopup) then
			EPStaff._seatSearchPopup:Remove()
			return
		end

		local POP_W   = ssx(230)
		local POP_H   = ssx(260)
		local TITLE_H = ssx(26)
		local ENTRY_H = ssx(30)
		local ROW_H   = ssx(28)

		local popup = vgui.Create("DFrame")
		EPStaff._seatSearchPopup = popup
		popup:SetSize(POP_W, POP_H + TITLE_H)
		popup:Center()
		popup:SetTitle("")
		popup:SetDraggable(true)
		popup:ShowCloseButton(false)
		popup:SetDeleteOnClose(true)
		popup:MakePopup()
		popup.Paint = function(self, w, h)
			draw.RoundedBox(6, 0, 0, w, h, Color(18, 18, 22, 252))
			draw.RoundedBox(6, 0, 0, w, TITLE_H, Color(28, 28, 35, 255))
			draw.SimpleText("Ajouter un joueur", getFont(5.5), ssx(10), TITLE_H / 2, TEXT_PRIMARY, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			-- bouton fermer
			local cx = w - ssx(14)
			local cy = TITLE_H / 2
			draw.SimpleText("✕", getFont(5.5), cx, cy, TEXT_DIM, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end
		popup.OnMousePressed = function(self, mc)
			if mc == MOUSE_LEFT then
				local mx, my = self:CursorPos()
				if mx >= self:GetWide() - ssx(22) and my <= TITLE_H then
					self:Remove()
				end
			end
		end
		popup.OnRemove = function()
			EPStaff._seatSearchPopup = nil
		end

		local entry = vgui.Create("DTextEntry", popup)
		entry:SetPos(ssx(6), TITLE_H + ssx(6))
		entry:SetSize(POP_W - ssx(12), ENTRY_H)
		entry:SetPlaceholderText("Rechercher un joueur...")
		entry:SetFont(getFont(5.5))
		entry:SetTextColor(TEXT_PRIMARY)
		entry:SetCursorColor(ACCENT)
		entry.Paint = function(self, w, h)
			draw.RoundedBox(4, 0, 0, w, h, Color(35, 35, 42, 255))
			self:DrawTextEntryText(TEXT_PRIMARY, Color(ACCENT.r, ACCENT.g, ACCENT.b, 100), TEXT_PRIMARY)
		end
		entry:RequestFocus()

		local scroll = vgui.Create("DScrollPanel", popup)
		scroll:SetPos(ssx(4), TITLE_H + ENTRY_H + ssx(12))
		scroll:SetSize(POP_W - ssx(8), POP_H - ENTRY_H - ssx(18))
		local sbar = scroll:GetVBar()
		sbar:SetWide(ssx(3))
		sbar.Paint      = function(_, w, h) draw.RoundedBox(2, 0, 0, w, h, Color(30, 30, 30)) end
		sbar.btnUp.Paint   = function() end
		sbar.btnDown.Paint = function() end
		sbar.btnGrip.Paint = function(_, w, h) draw.RoundedBox(2, 0, 0, w, h, ACCENT) end

		local function buildList(filter)
			scroll:Clear()
			local count = 0
			local lfilter = filter:lower()
			for _, ply in ipairs(player.GetAll()) do
				if ply == LocalPlayer() then continue end
				local alreadyIn = false
				for _, m in ipairs(members) do
					if m == ply then alreadyIn = true; break end
				end
				if alreadyIn then continue end
				local nick = ply:Nick()
				if lfilter ~= "" and not nick:lower():find(lfilter, 1, true) then continue end
				local capturedPly  = ply
				local capturedNick = nick
				local row = vgui.Create("DButton", scroll)
				row:Dock(TOP)
				row:DockMargin(0, 0, 0, ssx(1))
				row:SetTall(ROW_H)
				row:SetText("")
				row:SetCursor("hand")
				row._hover = 0
				row.Think = function(self)
					self._hover = Lerp(FrameTime() * 10, self._hover, self:IsHovered() and 1 or 0)
				end
				row.Paint = function(self, w, h)
					draw.RoundedBox(4, 0, 0, w, h, Color(40, 40, 46, math.floor(160 + self._hover * 80)))
					draw.SimpleText(capturedNick, getFont(5.5), ssx(8), h / 2, TEXT_PRIMARY, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
				end
				row.DoClick = function()
					net.Start("EPStaff:SeatAdd")
					net.WriteEntity(capturedPly)
					net.SendToServer()
					if IsValid(popup) then popup:Remove() end
				end
				count = count + 1
			end
			if count == 0 then
				local empty = vgui.Create("DPanel", scroll)
				empty:Dock(TOP)
				empty:SetTall(ROW_H)
				empty.Paint = function(_, w, h)
					draw.SimpleText("Aucun joueur disponible", getFont(5), w / 2, h / 2, TEXT_DIM, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
				end
			end
		end

		buildList("")
		entry.OnChange = function(self) buildList(self:GetValue()) end
	end
end

net.Receive("EPStaff:SeatUpdate", function()
	local active = net.ReadBool()

	if not active then
		EPStaff.Seat.current = nil
		BuildSeatHUD()
		return
	end

	local name    = net.ReadString()
	local count   = net.ReadInt(8)
	local members = {}
	for i = 1, count do
		local ply = net.ReadEntity()
		if IsValid(ply) then
			table.insert(members, ply)
		end
	end

	local wasNil = EPStaff.Seat.current == nil

	EPStaff.Seat.current = {
		active  = true,
		name    = name,
		members = members,
	}

	BuildSeatHUD()

	if wasNil and EPStaff.Prefs and EPStaff.Prefs.seat_auto_cam and #members > 0 then
		if EPStaff.OpenCamView then EPStaff.OpenCamView(members[1]) end
	end
end)
