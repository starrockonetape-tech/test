--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/main/cl_mainframe.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:60: in main chunk
]]

local PANEL = {}

function PANEL:AddSidebarItem(title, icon, frame, check)
	table.insert(self.sidebarItems, {
		title = title,
		icon = icon,
		frame = frame,
		check = check
	})

	self.sidebar:AddItem(title, icon, frame, check)
end

function PANEL:Init()
	if not IsValid(LocalPlayer()) then return end
	self.sidebarItems = {}
	self:SetDraggable(false)
	self:ShowCloseButton(false)
	self:SetTitle("")
	self.header = self:Add("mLogs_mainHeader")
	self.header:SetClosePanel(self)
	self.openTime = SysTime()
	self:SwitchPanel("mLogs_logs")
end

function PANEL:SwitchPanel(frm)
	if (frm == self.currentFrame) then return end

	if (ValidPanel(self.content)) then
		self.content:Remove()
	end

	self.content = self:Add(frm)
	self:InvalidateLayout(true)

	if (self.content.OnShowPanel) then
		self.content:OnShowPanel()
	end

	self.currentFrame = frm
end

function PANEL:GetContent()
	return self.content
end

function PANEL:GetCurrentFrame()
	return self.currentFrame
end

function PANEL:SendUpdate()
	self.content:SendUpdate()
end

function PANEL:Paint(w, h)
	if (mLogs.config.blur.bg) then
		mLogs.drawBlur(self, w, h)

		return
	end
end

function PANEL:PerformLayout(w, h)
	self.header:SetSize(w, h * 0.08)

	if (ValidPanel(self.content)) then
		self.content:SetPos(0, h * 0.08)
		self.content:SetSize(w, h * 0.92)
	end
end

vgui.Register("mLogs_mainFrame", PANEL, "DFrame")