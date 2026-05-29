--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/ui/cl_horizontalscroller.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:87: in main chunk
]]

local PANEL = {}
AccessorFunc(PANEL, "m_iOverlap", "Overlap")
AccessorFunc(PANEL, "m_bShowDropTargets", "ShowDropTargets", FORCE_BOOL)

function PANEL:Init()
	self.Panels = {}
	self.OffsetX = 0
	self.FrameTime = 0
	self.pnlCanvas = vgui.Create("DDragBase", self)
	self.pnlCanvas:SetDropPos("6")
	self.pnlCanvas:SetUseLiveDrag(false)

	self.pnlCanvas.OnModified = function()
		self:OnDragModified()
	end

	self.pnlCanvas.UpdateDropTarget = function(Canvas, drop, pnl)
		if (not self:GetShowDropTargets()) then return end
		DDragBase.UpdateDropTarget(Canvas, drop, pnl)
	end

	self.pnlCanvas.OnChildAdded = function(Canvas, child)
		local dn = Canvas:GetDnD()

		if (dn) then
			child:Droppable(dn)

			child.OnDrop = function()
				local x, y = Canvas:LocalCursorPos()
				local closest, id = self.pnlCanvas:GetClosestChild(x, Canvas:GetTall() / 2), 0

				for k, v in pairs(self.Panels) do
					if (v == closest) then
						id = k
						break
					end
				end

				table.RemoveByValue(self.Panels, child)
				table.insert(self.Panels, id, child)
				self:InvalidateLayout()

				return child
			end
		end
	end

	self:SetOverlap(0)
	self.btnLeft = vgui.Create("DButton", self)
	self.btnLeft:SetText("")

	self.btnLeft.Paint = function(panel, w, h)
		surface.SetDrawColor(Color(0, 0, 0, 200))
		surface.SetMaterial(mLogs.getPNG("vgui/gradient-l"))
		surface.DrawTexturedRect(0, 0, w, h)
		draw.SimpleText("<", "DermaDefault", w * 0.5, h * 0.5, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end

	self.btnRight = vgui.Create("DButton", self)
	self.btnRight:SetText("")

	self.btnRight.Paint = function(panel, w, h)
		surface.SetDrawColor(Color(0, 0, 0, 200))
		surface.SetMaterial(mLogs.getPNG("vgui/gradient-r"))
		surface.DrawTexturedRect(0, 0, w, h)
		draw.SimpleText(">", "DermaDefault", w * 0.5, h * 0.5, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end
end

function PANEL:OnDragModified()
end

function PANEL:SetUseLiveDrag(bool)
	self.pnlCanvas:SetUseLiveDrag(bool)
end

function PANEL:MakeDroppable(name)
	self.pnlCanvas:MakeDroppable(name)
end

function PANEL:AddPanel(pnl)
	table.insert(self.Panels, pnl)
	pnl:SetParent(self.pnlCanvas)
	self:InvalidateLayout(true)
end

function PANEL:Clear()
	self.pnlCanvas:Clear()
	self.Panels = {}
end

function PANEL:OnMouseWheeled(dlta)
	self.OffsetX = self.OffsetX + dlta * -30
	self:InvalidateLayout(true)

	return true
end

function PANEL:Think()
	local FrameRate = VGUIFrameTime() - self.FrameTime
	self.FrameTime = VGUIFrameTime()

	if (self.btnRight:IsDown()) then
		self.OffsetX = self.OffsetX + (500 * FrameRate)
		self:InvalidateLayout(true)
	end

	if (self.btnLeft:IsDown()) then
		self.OffsetX = self.OffsetX - (500 * FrameRate)
		self:InvalidateLayout(true)
	end

	if (dragndrop.IsDragging()) then
		local x, y = self:LocalCursorPos()

		if (x < 30) then
			self.OffsetX = self.OffsetX - (350 * FrameRate)
		elseif (x > self:GetWide() - 30) then
			self.OffsetX = self.OffsetX + (350 * FrameRate)
		end

		self:InvalidateLayout(true)
	end
end

function PANEL:PerformLayout(w, h)
	self.pnlCanvas:SetTall(h)
	local x = 0

	for k, v in pairs(self.Panels) do
		if (not IsValid(v)) then continue end
		v:SetPos(x, 0)
		v:SetTall(h)
		v:ApplySchemeSettings()
		x = x + v:GetWide() - self.m_iOverlap
	end

	self.pnlCanvas:SetWide(x + self.m_iOverlap)

	if (w < self.pnlCanvas:GetWide()) then
		self.OffsetX = math.Clamp(self.OffsetX, 0, self.pnlCanvas:GetWide() - self:GetWide())
	else
		self.OffsetX = 0
	end

	self.pnlCanvas.x = self.OffsetX * -1
	self.btnLeft:SetSize(24, h)
	self.btnRight:SetSize(24, h)
	self.btnRight:SetPos(w - 24, 0)
	self.btnLeft:SetVisible(self.pnlCanvas.x < 0)
	self.btnRight:SetVisible(self.pnlCanvas.x + self.pnlCanvas:GetWide() > self:GetWide())
end

function PANEL:Paint(w, h)
end

vgui.Register("mLogs_horizontalScroller", PANEL, "DPanel")