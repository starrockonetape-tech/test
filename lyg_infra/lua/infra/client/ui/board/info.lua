--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_infra/lua/infra/client/ui/board/info.lua
	trace: addons/lyg_infra/lua/infra_load/cl_infra_load.lua:34: in main chunk
	[C]: in function 'include'
	addons/lyg_infra/lua/autorun/__infra_load.lua:9: in main chunk
]]

local COLOR_BG         = Color(50, 50, 50, 225)
local COLOR_HEADER     = Color(46, 46, 46, 140)
local COLOR_CLOSE      = Color(247, 131, 23)
local COLOR_TOOLTIP    = Color(54, 54, 54)
local COLOR_DAYPANEL   = Color(40, 40, 40, 180)
local COLOR_ACTIVITY   = Color(92, 92, 92, 175)
local COLOR_ACTIVITY_BG= Color(59, 59, 59, 164)
local COLOR_TYPE_UNK   = Color(150, 150, 150, 200)
local COLOR_WHITE      = color_white

local function ShowWeekSchedule(weekData)
	local days = {
		{name = "Lundi",	short = "Mon"},
		{name = "Mardi",   short = "Tue"},
		{name = "Mercredi", short = "Wed"},
		{name = "Jeudi",  short = "Thu"},
		{name = "Vendredi",	short = "Fri"},
		{name = "Samedi",  short = "Sat"},
		{name = "Dimanche",	short = "Sun"},
	}

	local eventTypes = {
		["Automatique"] = { color = Color(0, 200, 255, 200), desc = "Événement automatique." },
		["Équipe LYG"] = { color = Color(0, 255, 136, 200), desc = "Organisé par les animateurs." },
		["Spécial"] = { color = Color(255, 128, 0, 200), desc = "Événement spécial unique." },
	}

	local frame = vgui.Create("DFrame")
	frame:SetSize(1100, 450)
	frame:Center()
	frame:SetTitle("")
	frame:MakePopup()
	frame:ShowCloseButton(false)
	frame.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, COLOR_BG)
		draw.RoundedBoxEx(6, 0, 0, w, 40, COLOR_HEADER, true, true, false, false)
		draw.SimpleText("Planning de la Semaine", EPLIB.Fonts.Get(8), w / 2, 20, COLOR_WHITE, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end

	local closeButton = vgui.Create("DButton", frame)
	closeButton:SetSize(30, 30)
	closeButton:SetPos(frame:GetWide() - 35, 5)
	closeButton:SetText("")
	closeButton.Paint = function(self, w, h)
		draw.RoundedBox(4, 0, 0, w, h, COLOR_CLOSE)
		draw.SimpleText("✖", EPLIB.Fonts.Get(8), 4.5, 3.5, COLOR_WHITE)
	end
	closeButton.DoClick = function()
		frame:Close()
	end

	local globalTooltip = vgui.Create("DPanel", frame)
	globalTooltip:SetSize(300, 60)
	globalTooltip:SetVisible(false)
	globalTooltip:SetZPos(9999)
	globalTooltip.text = ""
	globalTooltip.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, COLOR_TOOLTIP)
		draw.DrawText(self.text or "", EPLIB.Fonts.Get(5), 10, 10, COLOR_WHITE)
	end

	local panelWidth = (frame:GetWide() - 30) / 7
	local panelHeight = 340

	for i, day in ipairs(days) do
		local dayPanel = vgui.Create("DPanel", frame)
		dayPanel:SetSize(panelWidth - 5, panelHeight)
		dayPanel:SetPos(10 + (i - 1) * (panelWidth + 2), 60)
		dayPanel.Paint = function(self, w, h)
			draw.RoundedBox(8, 0, 0, w, h, COLOR_DAYPANEL)
			draw.SimpleText(day.name, EPLIB.Fonts.Get(8), w / 2, 15, COLOR_WHITE, TEXT_ALIGN_CENTER)
		end

		local scroll = vgui.Create("DScrollPanel", dayPanel)
		scroll:SetSize(dayPanel:GetWide(), dayPanel:GetTall() - 40)
		scroll:SetPos(0, 40)

		if weekData[day.short] then
			for _, activity in ipairs(weekData[day.short]) do
				local activityPanel = vgui.Create("DPanel", scroll)
				activityPanel:SetSize(scroll:GetWide() - 20, 75)
				activityPanel:Dock(TOP)
				activityPanel:DockMargin(10, 5, 10, 5)

				local typeData = eventTypes[activity.type] or {color = COLOR_TYPE_UNK, desc = "Type inconnu."}

				activityPanel.Paint = function(self, w, h)
					draw.RoundedBox(6, 0, 0, w, h, COLOR_ACTIVITY)
					EPLIB.UI.drawRoundedMaterial(0, 0, w, h, 6, EPLIB.Materials.Get("line_big_patern"), COLOR_ACTIVITY_BG, 300, 300)

					draw.SimpleText(activity.name, EPLIB.Fonts.Get(7), w / 2, 8, COLOR_WHITE, TEXT_ALIGN_CENTER)
					draw.SimpleText(activity.time, EPLIB.Fonts.Get(6), w / 2, 33, COLOR_WHITE, TEXT_ALIGN_CENTER)

					draw.RoundedBoxEx(6, 0, h-20, w, 20, typeData.color, false, false, true, true)
					draw.SimpleText(activity.type or "Inconnu", EPLIB.Fonts.Get(6), w / 2, h - 18, COLOR_WHITE, TEXT_ALIGN_CENTER)
				end

				local tooltipText = (activity.desc or "Aucune desc.") ..
									"\nType : " .. (activity.type or "Inconnu") ..
									" - " .. typeData.desc

				activityPanel.OnCursorEntered = function()
					globalTooltip.text = tooltipText
					globalTooltip:SetSize( math.min(300, surface.GetTextSize(tooltipText) + 20), 50 )

					local cursorX, cursorY = input.GetCursorPos()
					local frameX, frameY = frame:GetPos()
					local relX, relY = cursorX - frameX, cursorY - frameY

					globalTooltip:SetPos( relX + 10, relY - 10 )
					globalTooltip:SetVisible(true)
				end

				activityPanel.OnCursorExited = function()
					globalTooltip:SetVisible(false)
				end

				activityPanel.Think = function()
					if globalTooltip:IsVisible() and activityPanel:IsHovered() then
						local cursorX, cursorY = input.GetCursorPos()
						local frameX, frameY = frame:GetPos()
						local relX, relY = cursorX - frameX, cursorY - frameY
						globalTooltip:SetPos( relX + 10, relY - 10 )
					end
				end
			end
		end
	end
end


local function LoadWeekPlanning()

	http.Fetch("https://liveyourgame.link/api/planning/planning.php", function(body, length, headers, code)

		local json = util.JSONToTable(body)
		if not json or not json.families then
			chat.AddText(Color(255, 0, 0), "[Planning] Erreur : Données invalides.")
			return
		end

		local weekData = {
			["Mon"] = {},
			["Tue"] = {},
			["Wed"] = {},
			["Thu"] = {},
			["Fri"] = {},
			["Sat"] = {},
			["Sun"] = {},
		}

		for _, event in ipairs(json.families) do
			if weekData[event.day] then
				table.insert(weekData[event.day], {
					name = event.name,
					time = event.time,
					type = event.type,
					desc = event.desc
				})
			end
		end

		ShowWeekSchedule(weekData)

	end, function(error)
		chat.AddText(Color(255, 0, 0), "[Planning] Erreur HTTP : " .. error)
	end)
end

concommand.Add("lyg_week_planning", function()
	LoadWeekPlanning()
end)
