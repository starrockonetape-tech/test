--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/logs/cl_logsview.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:56: in main chunk
]]

local PANEL = {}
local BaseClass = baseclass.Get("mLogs_listView")

function PANEL:AddColumnFont(name)
	self:AddColumn(name):SetFont("mLogs_logHeader")
end

function PANEL:Init()
	self:SetSortable(false)
	self:AddColumnFont(mLogs.getLang("time"))
	self:AddColumnFont(mLogs.getLang("category"))
	self:AddColumnFont(mLogs.getLang("log"))
	self.loading = self:Add("DPanel")

	self.loading.Paint = function(s, w, h)
		if ((CurTime() - s.ShowTime) > 0.2) then
			draw.RoundedBox(0, 0, 0, w, h, Color(0, 0, 0, 100))
			draw.SimpleText(mLogs.getLang("loading"), "mLogs_large", w * 0.5, h * 0.5, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end
	end

	self.loading.OldVisible = self.loading.SetVisible

	self.loading.SetVisible = function(s, bool)
		if (bool) then
			s.ShowTime = CurTime()
		end

		s.OldVisible(s, bool)
	end

	self:ShowLoading(false)

	self.logSelection = {
		c = "",
		t = ""
	}

	surface.SetFont(mLogs.getLogFont())
	local fH = select(2, surface.GetTextSize("|")) + 8
	self:SetDataHeight(fH > 17 and fH or 17)
	mLogs.addLogRequestListener(self)
end

function PANEL:OnRowRightClick(idx, row)
	local logData = row.logData.l
	local Menu = DermaMenu()
	Menu:AddOption(mLogs.getLang("logs"), function() end):SetIcon("icon16/layout.png")
	Menu:AddSpacer()
	Menu:AddSpacer()

	Menu:AddOption(mLogs.getLang("copy_x", mLogs.getLang("time")), function()
		mLogs.copy(row:GetColumnText(1))
	end):SetIcon("icon16/clock.png")

	Menu:AddOption(mLogs.getLang("copy_x", mLogs.getLang("category")), function()
		mLogs.copy(row:GetColumnText(2))
	end):SetIcon("icon16/folder.png")

	Menu:AddOption(mLogs.getLang("copy_x", mLogs.getLang("log")), function()
		mLogs.copy(mLogs.logger.translateTableToString(logData.formatted))
	end):SetIcon("icon16/page.png")

	local playerAmount = 0
	local data = table.Copy(logData.raw.data)

	for k, v in pairs(data) do
		if (type(v) == "table" and v.type == "player") then
			if (playerAmount == 0) then
				Menu:AddSpacer()
				Menu:AddSpacer()
				Menu:AddOption(mLogs.getLang("players"), function() end):SetIcon("icon16/user_suit.png")
				Menu:AddSpacer()
			end

			playerAmount = playerAmount + 1
			local sid64 = util.SteamIDTo64(v.sid)
			Menu:AddSpacer()
			Menu:AddOption(v.name, function() end):SetIcon("icon16/user.png")
			Menu:AddSpacer()

			Menu:AddOption(mLogs.getLang("profile"), function()
				gui.OpenURL("https://steamcommunity.com/profiles/" .. sid64)
			end):SetIcon("icon16/vcard.png")

			Menu:AddOption(mLogs.getLang("copy_x", "Name"), function()
				mLogs.copy(v.name)
			end):SetIcon("icon16/tag_blue.png")

			Menu:AddOption(mLogs.getLang("copy_x", "SteamID"), function()
				mLogs.copy(v.sid)
			end):SetIcon("icon16/wrench.png")

			Menu:AddOption(mLogs.getLang("copy_x", "SteamID64"), function()
				mLogs.copy(sid64)
			end):SetIcon("icon16/wrench_orange.png")

			if (ulx and IsValid(LocalPlayer())) then
				if (LocalPlayer():query("ulx goto")) then
					Menu:AddOption("ULX Go to", function()
						RunConsoleCommand("ulx", "goto", v.sid)
					end):SetIcon("icon16/arrow_right.png")
				end

				if (LocalPlayer():query("ulx bring")) then
					Menu:AddOption("ULX Bring", function()
						RunConsoleCommand("ulx", "bring", v.sid)
					end):SetIcon("icon16/arrow_left.png")
				end

				if (LocalPlayer():query("ulx spectate")) then
					Menu:AddOption("ULX Spectate", function()
						RunConsoleCommand("ulx", "spectate", v.sid)
					end):SetIcon("icon16/eye.png")
				end
			end

			data[k] = nil
		end
	end

	local hasPosition = false

	for k, v in pairs(data) do
		if (type(v) == "table" and v.type == "position") then
			if (not hasPosition) then
				Menu:AddSpacer()
				Menu:AddSpacer()
				Menu:AddOption(mLogs.getLang("positions"), function() end):SetIcon("icon16/map.png")
				Menu:AddSpacer()
			end

			Menu:AddSpacer()

			Menu:AddOption(mLogs.getLang("x_position", mLogs.upper(k)), function()
				if (ValidPanel(mLogs.positionView)) then
					mLogs.positionView:Remove()

					return
				end

				mLogs.positionView = vgui.Create("mLogs_positionView")
				mLogs.positionView:SetSize(514, 571)
				mLogs.positionView:SetPositionName(mLogs.upper(k))
				mLogs.positionView:SetPositionData(v.pos)
				mLogs.positionView:Center()
				mLogs.positionView:MakePopup()
			end):SetIcon("icon16/map_go.png")
		end
	end

	Menu:Open()
end

function PANEL:OnRowSelected(idx, row)
	if (not ValidPanel(mLogs.logInfo)) then
		mLogs.createLogInfoPanel()
	end

	if (not row.logData) then return end
	mLogs.logInfo:SetVisible(true)
	row.logData.l.str = row.logData.l and row.logData.l.formatted and mLogs.logger.translateTableToString(row.logData.l.formatted)
	mLogs.logInfo:SetLog(row.logData.l, row.logData.h)

	if (ValidPanel(self.lastRow)) then
		self.lastRow:SetSelected(false)
	end

	self.lastRow = row
end

function PANEL:ShowLoading(bool)
	self.loading:SetVisible(bool)
end

function PANEL:GetLoading()
	return self.loading:IsVisible()
end

function PANEL:CompareLogSelection(category, log)
	return self.logSelection.c ~= category or self.logSelection.t ~= log
end

function PANEL:FetchLogs(category, tag, query)
	self.logSelection = {
		c = category,
		t = tag
	}

	self:Clear()
	self:ShowLoading(true)

	mLogs.InteractInterface("logs_request", function()
		net.WriteString(category)
		net.WriteString(tag)
		net.WriteTable(query or {})
	end)
end

function PANEL:OnRemove()
	mLogs.removeLogRequestListener(self)
end

function PANEL:OnReceiveLogs(pageData, logData)
	if (not self:GetLoading()) then return end
	if (not self:CompareLogSelection(category, log)) then return end

	if (self.OnPageData) then
		self.OnPageData(pageData)
	end

	self:Clear()

	if (next(logData)) then
		for k, v in pairs(logData) do
			local hookData = mLogs.getHookFromTag(v.category, v.tag)
			if not hookData then continue end
			local formatted = mLogs.parseDefinition(v.category or "", v.tag or "", v.data)

			local logInfo = {
				raw = v,
				formatted = formatted,
				time = os.date("%H:%M:%S - %d/%m/%Y", v.time)
			}

			local line = self:AddLine(logInfo.time, hookData.name, formatted)

			if (ValidPanel(line)) then
				line.logData = {
					h = hookData,
					l = logInfo
				}
			end
		end
	else
		self:AddLine("", "", mLogs.getLang("no_logs_found"))
	end

	self:ShowLoading(false)
end

function PANEL:Paint(w, h)
end

function PANEL:PerformLayout(w, h)
	BaseClass.PerformLayout(self, w, h)

	if ((not self.LastW or self.LastW - w ~= 0) and self.Columns and #self.Columns > 0) then
		self.Columns[1]:SetWide(w * 0.15)
		self.Columns[2]:SetWide(w * 0.15)
		self.Columns[3]:SetWide(w * 0.6)
	end

	self:FixColumnsLayout()
	self.LastW = w
	self.loading:SetSize(w, h)
end

vgui.Register("mLogs_logsView", PANEL, "mLogs_listView")