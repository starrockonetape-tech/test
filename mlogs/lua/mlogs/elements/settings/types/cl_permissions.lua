--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/settings/types/cl_permissions.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:64: in main chunk
]]

local PANEL = {}

function PANEL:Init()
	self.selection = self:Add("DComboBox")

	self.cs = {"a", "b"}

	self.selection.OnSelect = function(s, _i, _v, data)
		if (not data) then return end
		if (self.currentChoice == _i) then return end

		if (data[1] and data[1] == "action") then
			self:DoAction(data[2].tag)
			self.selection:ChooseOptionID(self.currentChoice)

			return
		end

		self.currentChoice = _i
		self:SelectOption(data)
	end

	self.removeEntry = self:Add("mLogs_button")
	self.removeEntry:SetText("Remove Entry")
	self.removeEntry:SetFont("mLogs_smaller")
	self.removeEntry:SetBGColor(Color(240, 52, 52))
	self.removeEntry:SetHoverColor(Color(220, 32, 32))
	self.removeEntry:SetDisabled(true)

	self.removeEntry.DoClick = function()
		self:RemoveEntry(self.cs[1], self.cs[2])
	end

	self.saveButton = self:Add("mLogs_button")
	self.saveButton:SetText("Save Permissions")
	self.saveButton:SetFont("mLogs_smaller")
	self.saveButton:SetBGColor(Color(46, 204, 113))
	self.saveButton:SetHoverColor(Color(26, 184, 93))
	self.saveButton.oVisible = self.saveButton.SetVisible

	self.saveButton.SetVisible = function(s, bool)
		self.removeEntry:SetVisible(not bool)
		s.oVisible(s, bool)
	end

	self.saveButton:SetVisible(false)

	self.saveButton.DoClick = function()
		mLogs.InteractInterface("permissions_save", function()
			net.WriteString(self.cs[1])
			net.WriteString(self.cs[2])
			net.WriteTable(self.aPermissions:GetPermissions())
		end)

		self.saveButton:SetDisabled(true)

		timer.Simple(2, function()
			if not ValidPanel(self.saveButton) then return end
			self.saveButton:SetDisabled(false)
		end)
	end

	self.direction = ">"
	self.aPermissions = self:Add("mLogs_settingsOption_permissions_list")
	self.aPermissions:SetTitle("Disabled Permissions")

	self.aPermissions.OnPermissionSelect = function(s, key)
		self.sPermissions:AddPermission(key)
		self.saveButton:SetVisible(true)
	end

	self.sPermissions = self:Add("mLogs_settingsOption_permissions_list")
	self.sPermissions:SetTitle("Enabled Permissions")

	self.sPermissions.OnPermissionSelect = function(s, key)
		self.aPermissions:AddPermission(key)
		self.saveButton:SetVisible(true)
	end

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

	self.loading:SetVisible(false)
	mLogs.permissions.generateConversions()
	mLogs.addPermissionsRequestListener(self)
	self:GetTargets()
end

function PANEL:GetTargets()
	self:Clear()
	self.selection:Clear()
	self.loading:SetVisible(true)
	mLogs.InteractInterface("permissions_targets", function() end)
end

function PANEL:OnReceiveTargets(targets)
	self:Clear()
	self.selection:Clear()
	self.loading:SetVisible(false)

	self.selection:AddChoice("** Add SteamID **", {
		"action", {
			tag = "SteamID"
		}
	})

	self.selection:AddChoice("** Add Group **", {
		"action", {
			tag = "Group"
		}
	})

	local target

	for type, data in pairs(mLogs.permissions.targets) do
		for tag, info in pairs(data.children) do
			local idx = self.selection:AddChoice(string.format(data.format, info.name), {type, info})

			if (self.selectTarget and self.selectTarget == tag) then
				self.selectTarget = nil
				target = idx
			end
		end
	end

	timer.Simple(0.1, function()
		if not ValidPanel(self) then return end
		self.selection:ChooseOptionID(target or 3)
	end)
end

function PANEL:OnRemove()
	mLogs.removePermissionsRequestListener(self)
end

function PANEL:Clear()
	self.aPermissions:Clear()
	self.sPermissions:Clear()
	self.saveButton:SetVisible(false)
	self.removeEntry:SetDisabled(true)
end

function PANEL:DoAction(action)
	mLogs.stringRequest("Add " .. action, "Enter a " .. action, "", function(txt)
		mLogs.InteractInterface("permissions_add", function()
			net.WriteString(string.lower(action))
			net.WriteString(txt)
		end)

		self.selectTarget = txt
	end, function() end)
end

function PANEL:RemoveEntry(_type, target)
	mLogs.query(mLogs.getLang("are_you_sure"), "Are you sure you want to remove " .. target .. " from permissions?", "Yes", function()
		mLogs.InteractInterface("permissions_remove", function()
			net.WriteString(_type)
			net.WriteString(target)
		end)
	end, "No", function() end)
end

function PANEL:SelectOption(data)
	local type, extra = unpack(data)

	self.cs = {type, extra.tag, extra}

	self:Clear()

	mLogs.InteractInterface("permissions_get", function()
		net.WriteString(type)
		net.WriteString(extra.tag)
	end)
end

function PANEL:OnReceivePerms(_type, tag, perms)
	if (self.cs[1] ~= _type or self.cs[2] ~= tag) then return end
	local disabled = {}
	local oPerms = table.GetKeys(perms)
	local others = table.GetKeys(mLogs.permissions.conversions)
	table.sort(oPerms, function(a, b) return a > b end)
	table.sort(others, function(a, b) return a > b end)

	for k, v in pairs(oPerms) do
		self.aPermissions:AddPermission(v)
		disabled[v] = true
	end

	for k, v in pairs(others) do
		if (disabled[v]) then continue end
		self.sPermissions:AddPermission(v)
	end

	if (self.cs[3] and not self.cs[3].perm) then
		self.removeEntry:SetDisabled(false)
	end
end

function PANEL:Paint(w, h)
	local mF = mLogs.mainFrame
	if (not ValidPanel(mF)) then return end
	local mouseX = select(1, gui.MousePos())
	local panelX = select(1, mF:GetPos()) + mF:GetWide() * 0.2
	local panelHalfX = w * 0.5
	local panelXTotal = panelX + panelHalfX

	if (mouseX >= panelX and mouseX <= panelXTotal) then
		self.direction = ">"
	elseif (mouseX >= panelXTotal and mouseX <= panelX + w) then
		self.direction = "<"
	end

	draw.SimpleText(self.direction, "DermaDefault", w * 0.5, h * 0.5, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
end

function PANEL:SetOption(option, cat)
end

function PANEL:PerformLayout(w, h)
	self.selection:SetSize(w * 0.78, h * 0.05)
	self.removeEntry:SetPos(w * 0.78 + 4, 0)
	self.removeEntry:SetSize(w * 0.22 - 4, h * 0.05)
	self.saveButton:SetPos(w * 0.78 + 4, 0)
	self.saveButton:SetSize(w * 0.22 - 4, h * 0.05)
	self.aPermissions:SetPos(0, h * 0.07)
	self.aPermissions:SetSize(w * 0.45, h * 0.93)
	self.aPermissions:SetPos(0, h * 0.07)
	self.aPermissions:SetSize(w * 0.47, h * 0.93)
	self.sPermissions:SetPos(w * 0.53, h * 0.07)
	self.sPermissions:SetSize(w * 0.47, h * 0.93)
	self.loading:SetSize(w, h)
	self.sH = 0.85
end

vgui.Register("mLogs_settingsOption_permissions", PANEL, "DPanel")