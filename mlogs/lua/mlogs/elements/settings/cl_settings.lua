--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/settings/cl_settings.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:72: in main chunk
]]

local BaseClass = baseclass.Get("mLogs_contentBase")
local PANEL = {}

function PANEL:Init()
	self:SetTitle(mLogs.getLang("server"))
	self.sidebar = self:Add("mLogs_sidebar")

	for k, v in pairs(mLogs.settings.categories) do
		self:AddCategory(v)
	end

	self.settings = self.scroll:Add("DIconLayout")
	self.settings:SetSpaceY(12)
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
	mLogs.addSettingRequestListener(self)
	self:SelectSub("client", "ui")
end

function PANEL:ShowLoading(bool)
	self.loading:SetVisible(bool)
end

function PANEL:OnRemove()
	mLogs.removeSettingRequestListener(self)
end

function PANEL:SelectSub(c_tag, s_tag)
	if (self.sh and self.sh[1] == c_tag and self.sh[2] == s_tag) then return end
	local sub = mLogs.settings.getSubcategory(c_tag, s_tag)
	if (not sub) then return end

	for k, v in pairs(self.sidebar:GetItems()) do
		if (v.pnl and ValidPanel(v.pnl)) then
			local pnl = v.pnl

			if (pnl:GetCategory() and pnl:GetCategory().tag == c_tag) then
				pnl:SetInternalSub(s_tag)
			else
				pnl:ClearInternalSub()
			end
		end
	end

	self.sh = {c_tag, s_tag, sub}

	self:ShowSettings(c_tag, s_tag, sub)
end

function PANEL:SetSettings(c_tag, s_tag, sub)
	self:ShowLoading(false)

	for k, v in pairs(sub.options) do
		self:AddOption(v)
	end

	if (sub.skipSave) then return end
	self:AddSaveButton()
end

function PANEL:ShowSettings(c_tag, s_tag, sub)
	self.settings:Clear()
	self:SetTitle(sub.name)

	if (c_tag == "client") then
		self:SetSettings(c_tag, s_tag, sub)

		return
	end

	self:ShowLoading(true)

	mLogs.InteractInterface("settings_request", function()
		net.WriteString(s_tag)
	end)
end

function PANEL:OnReceiveSettings(s_tag, settings)
	local c_tag = "server"
	if (c_tag ~= self.sh[1] or s_tag ~= self.sh[2]) then return end

	for o_tag, value in pairs(settings) do
		mLogs.settings.setServerOptionValue(c_tag, s_tag, o_tag, value)
	end

	self:SetSettings(c_tag, s_tag, self.sh[3])
end

function PANEL:AddSaveButton()
	local saveBtn = self.settings:Add("mLogs_button")
	saveBtn:SetHoverColor(mLogs.config.colors.accent)
	saveBtn:SetBGColor(Color(mLogs.config.colors.accent.r + 20, mLogs.config.colors.accent.g + 20, mLogs.config.colors.accent.b + 20, mLogs.config.colors.accent.a))
	saveBtn:SetText(mLogs.getLang("save"))
	saveBtn.forceHeight = -24

	saveBtn.DoClick = function()
		self:Save()
	end
end

function PANEL:Save()
	local options = {}
	local invalid = {}

	for k, v in pairs(self.settings:GetChildren()) do
		if (v.GetOption and v:GetOption() and v:GetOption().set and mLogs.settings.getType(v:GetOption().type)) then
			local d = v:GetOption()
			local r = v:GetData()
			local t = mLogs.settings.getType(d.type)

			if ((not d.ignoreCheck) or (d.customCheck and d.customCheck(r)) or (t.validation and t.validation(r))) then
				options[d.tag] = r
			else
				table.insert(invalid, d)
			end
		end
	end

	if (next(invalid)) then
		local f = ""

		for k, v in pairs(invalid) do
			f = f .. v.title .. ", "
		end

		f = string.sub(f, 1, -3)
		mLogs.alert(mLogs.getLang("invalid_fields"), mLogs.getLang("fix_fields", f))

		return
	end

	if (self.sh[1] == "server") then
		mLogs.InteractInterface("settings_save", function()
			net.WriteString(self.sh[2])
			net.WriteTable(options)
		end)
	else
		mLogs.settings.localSave(self.sh[2], options, function()
			mLogs.alert(mLogs.getLang("success"), mLogs.getLang("save_success"))
		end)
	end
end

function PANEL:AddOption(option)
	if (not option.type) then return end
	local pan = self.settings:Add("mLogs_settingsOption_" .. option.type)

	if (ValidPanel(pan)) then
		pan:SetOption(option, self.sh)
	end
end

function PANEL:AddCategory(data)
	if (not IsValid(LocalPlayer())) then return end
	if (data.tag and data.tag == "server" and not mLogs.permissions.isRoot(LocalPlayer())) then return end
	local pnl = self.sidebar:Add("mLogs_settingsCategory")
	pnl:SetCategory(data)

	pnl.OnSelectSub = function(c_data, s_data)
		self:SelectSub(c_data.tag, s_data.tag)
	end

	self.sidebar:AddItem(pnl, nil, 42, 1)
end

function PANEL:Paint(w, h)
	BaseClass.Paint(self, w, h)
end

function PANEL:PerformLayout(w, h)
	BaseClass.PerformLayout(self, w, h)
	self.sidebar:SetSize(w * 0.2, h)
	self.loading:SetPos(w * 0.2, h * 0.1)
	self.loading:SetSize(w * 0.8, h * 0.9)
	self.yPos = self.yPos + self.ySpacing
	self.settings:SetPos(w * 0.2 + w * 0.5 - w * self.pM * 0.5, self.yPos)
	self.settings:SetSize(w * self.pM - w * 0.2, h * 0.82)
	self.yPos = self.yPos + h * 0.82
	local items = self.settings:GetChildren()

	if (#items > 0) then
		for k, v in pairs(items) do
			v:SetSize(self.settings:GetWide(), v.fH or v.sH and (h * v.sH) or (64 + (v.forceHeight or 0)))
		end
	end

	self.settings:SetSize(w, select(2, self.settings:ChildrenSize()))
	self.settings:Layout()
end

vgui.Register("mLogs_settings", PANEL, "mLogs_contentBase")