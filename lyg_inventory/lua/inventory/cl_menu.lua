--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_inventory/lua/inventory/cl_menu.lua
	trace: addons/lyg_inventory/lua/autorun/lyg_inventory.lua:5: in main chunk
]]

local infoFromClass = {}
hook.Add("InitPostEntity", "LYGInv", function()
	for k, v in pairs(weapons.GetList()) do
		infoFromClass[v.ClassName] = {
			["model"] = v.WorldModel,
			["name"] = v.PrintName
		}
	end

	for k, v in pairs(scripted_ents.GetList()) do
		infoFromClass[v.t.ClassName] = {
			["model"] = v.t.Model,
			["name"] = v.t.Name
		}
	end

	infoFromClass["heavy kevlar armor"].model = "models/combine_vests/obseletevest.mdl"
	infoFromClass["light kevlar armor"].model = "models/combine_vests/bluevest.mdl"
	infoFromClass["medium kevlar armor"].model = "models/combine_vests/bogvest.mdl"
end)

local customItems = {
	["spawned_shipment"] = function(custom)
		return util.JSONToTable(custom).Class
	end,
	["spawned_weapon"] = function(custom)
		return custom
	end
}

local orange = Color(255, 145, 0)
local grey = Color(17, 17, 17, 70)
local whiteArmor = Color(225, 225, 225, 70)
local greyItem = Color(70, 70, 70, 127)
local orangeBar = Color(255, 145, 0)

local blurMat = Material("pp/blurscreen")

local sW, sH, unitX, unitY, barW, btwByRow, btnW
local function doProportion()
	sW, sH = ScrW(), ScrH()
	unitX = sW / 24
	unitY = sH / 36
	barW = unitX / 14

	btwByRow = 8

	btnW = math.floor((13 * unitX - (btwByRow - 1 + 2 + 1) * barW) / btwByRow)

	surface.CreateFont("LYGInv:Title", {
		font = "Gotham Bold",
		size = unitY,
		weight = 1000,
		antialias = true,
	})

	surface.CreateFont("LYGInv:Search", {
		font = "Gotham Bold",
		size = unitY * .85,
		weight = 500,
		antialias = true
	})

	surface.CreateFont("LYGInv:SearchPlaceholder", {
		font = "Gotham Bold",
		size = unitY * .85,
		weight = 500,
		antialias = true,
		italic = true
	})

	surface.CreateFont("LYGInv:ItemAmount", {
		font = "Gotham Bold",
		size = btnW * .1,
		weight = 300,
		antialias = true
	})
end
doProportion()
hook.Add("OnScreenSizeChanged", "LYGInv", doProportion)

local function dropItem(item)
	net.Start("LYGInv::DropItem")
	net.WriteString(item.class)
	net.WriteUInt(item.idx, 8)
	net.SendToServer()
end

local function equipItem(item)
	net.Start("LYGInv::EquipItem")
	net.WriteString(item.class)
	net.WriteUInt(item.idx, 8)
	net.SendToServer()
end

local function showInv(items)
	local frame = vgui.Create("DFrame")
	frame:SetSize(sW, sH)
	frame:SetTitle("")
	frame:SetDraggable(false)
	frame:Center()
	frame:ShowCloseButton(false)
	frame:MakePopup()
	frame:SetKeyboardInputEnabled(true)

	-- function frame:OnKeyCodeReleased(key)
	-- 	print(key)
	-- 	if key ~= KEY_ESCAPE then return end

	-- 	self:Remove()
	-- 	gui.HideGameUI()
	-- end

	function frame:Paint(w, h)
		surface.SetMaterial(blurMat)
		surface.SetDrawColor(255, 255, 255)

		for i = 0.33, 1, 0.33 do
			blurMat:SetFloat("$blur", 9 * i)
			blurMat:Recompute()

			render.UpdateScreenEffectTexture()

			surface.DrawTexturedRect(0, 0, w, h)
		end


		-- Search box
		surface.SetDrawColor(grey)
		surface.DrawRect(unitX, unitX + 1.5 * unitY, 5 * unitX, 2 * unitY)
		draw.RoundedBox(6, unitX + 2 * barW, unitX + 1.5 * unitY + barW, 5 * unitX - 3 * barW, 2 * unitY - 2 * barW, grey)
		surface.SetDrawColor(orangeBar)
		surface.DrawRect(unitX, unitX + 1.5 * unitY, barW, 2 * unitY)
	end

	local scroll = vgui.Create("DScrollPanel", frame)
	scroll:SetPos(unitX, unitX + 4 * unitY)
	scroll:SetSize(13 * unitX, sH - 2 * unitX - 4 * unitY)
	scroll:GetVBar():SetWide(0)

	function scroll:Paint(w, h)
		surface.SetDrawColor(grey)
		surface.DrawRect(0, 0, w, h)
		surface.SetDrawColor(orangeBar)
		surface.DrawRect(0, 0, barW, h)
	end

	local itemBtns = {}
	local currentIdx = 1

	for class, data in pairs(items) do
		local amount = data.amount
		local custom = data.custom

		local item = scroll:Add("DModelPanel")
		local realClass = ("||"):Explode(class)[1]

		if customItems[realClass] then
			realClass = customItems[realClass](custom)
		end

		item.class = class
		item.name = infoFromClass[realClass] and infoFromClass[realClass].name or realClass
		item.model = (infoFromClass[realClass] and infoFromClass[realClass].model) and infoFromClass[realClass].model or "models/foodnhouseholditems/paperbag4.mdl"
		item.amount = amount

		item:SetSize(btnW, btnW)
		item.LayoutEntity = function() end

		item:SetModel(item.model)
		item:SetAnimated(false)
		local min, max = item.Entity:GetRenderBounds()
		item:SetCamPos( Vector( 0.55, 0.55, 0.55 ) * min:Distance( max ) )
		item:SetLookAt( ( min + max ) / 2 )

		surface.SetFont("LYGInv:ItemAmount")
		local aW, aH = surface.GetTextSize("x" .. item.amount)

		local oldPaint = item.Paint
		item.Paint = function(self, w, h)
			draw.RoundedBox(6, 0, 0, w, h, Color(85,85,85,56))

			oldPaint(self, w, h)

			surface.SetTextColor(color_white)

			surface.SetFont("LYGInv:ItemAmount")
			draw.RoundedBox(8, w - aW - 2 * barW, barW, aW + barW, aH + barW, grey)
			surface.SetTextPos((w - aW - 2 * barW) + barW / 2, (aH + barW) / 2)
			surface.DrawText("x" .. self.amount)
		end

		function item:DoDoubleClick()
			equipItem(self)
		end

		function item:DoRightClick()
			local menu = DermaMenu(true, frame)

			local head = menu:AddOption(self.name)
			head:SetEnabled(false)
			head:SetIcon("icon16/package.png")

			menu:AddSpacer()
			menu:AddOption("Équiper", function()
				equipItem(self)
			end):SetIcon("icon16/bullet_add.png")

			menu:AddOption("Drop", function()
				dropItem(self)
			end):SetIcon("icon16/bullet_go.png")

			menu:Open()
		end

		function item:DoMiddleClick()
			dropItem(self)
		end

		item:Droppable("LYGInv")

		item.idx = currentIdx
		itemBtns[currentIdx] = item

		currentIdx = currentIdx + 1
	end

	local function recomputeScroll()
		local row = 1
		local col = 1

		for k, v in pairs(itemBtns) do
			if not IsValid(v) or not v:IsVisible() then continue end
			v:SetPos((col - 1) * (btnW + barW) + 2 * barW, (row - 1) * (btnW + barW) + barW)

			col = col + 1
			if col > btwByRow then
				col = 1
				row = row + 1
			end
		end
	end
	recomputeScroll()

	local searchBox = vgui.Create("DTextEntry", frame)
	searchBox:SetPos(unitX + 2 * barW, unitX + 1.5 * unitY + barW)
	searchBox:SetSize(5 * unitX - 4 * barW, 2 * unitY - 2 * barW)
	searchBox:SetFont("LYGInv:SearchPlaceholder")
	searchBox:SetTextColor(Color(255, 255, 255))
	searchBox:SetPaintBackground(false)
	searchBox:SetPlaceholderText("Recherche…")
	searchBox:SetDrawLanguageID(false)
	searchBox:SetPlaceholderColor(Color(255, 255, 255, 125))
	searchBox:SetUpdateOnType(true)

	function searchBox:OnValueChange(value)
		for k, v in pairs(itemBtns) do
			if v.name:lower():find(value:lower()) ~= nil then
				if not v:IsVisible() then
					v:SetVisible(true)
				end
			else
				if v:IsVisible() then
					v:SetVisible(false)
				end
			end
		end

		recomputeScroll()
	end

	local model = vgui.Create("DModelPanel", frame)
	model:SetPos(15 * unitX, unitX)
	model:SetSize(8 * unitX, sH - 2 * unitX)

	model.LayoutEntity = function() end
	model:SetModel(LocalPlayer():GetModel())
	model.Entity:SetAngles(Angle(0, 30, 0))
	model:SetFOV(55)

	local kevlar = vgui.Create("DModelPanel", frame)
	kevlar:SetPos(21 * unitX, unitX + 4 * unitY + barW)
	kevlar:SetSize(btnW, btnW)
	kevlar.LayoutEntity = function() end

	kevlar:SetModel("models/combine_vests/elitevest.mdl")
	kevlar:SetAnimated(false)
	local min, max = kevlar.Entity:GetRenderBounds()
	kevlar:SetCamPos( Vector( 0.65, 0.65, 0.65 ) * min:Distance( max ) )
	kevlar:SetLookAt( ( min + max ) / 2.5 )

	local oldPaint = kevlar.Paint
	kevlar.Paint = function(self, w, h)
		local ply = LocalPlayer()
		local armor = ply:Armor()

		if armor == 0 then return end

		draw.RoundedBox(6, 0, 0, w, h, greyItem)

		draw.RoundedBox(4, barW, h - 2 * barW, w - 2 * barW, barW, grey)
		draw.RoundedBox(4, barW, h - 2 * barW, (w - 2 * barW) * armor / 250, barW, whiteArmor)

		oldPaint(self, w, h)
	end

	model:Receiver("LYGInv", function(receiver, droppedPanels, isDropped, menuIndex, mouseX, mouseY)
		if not isDropped then return end
		local item = droppedPanels[1]

		equipItem(item)
	end, {})

	local closeBtn = vgui.Create("DButton", frame)
	closeBtn:SetPos(sW - 1.5 * unitX, unitX)
	closeBtn:SetText("X")
	closeBtn:SetTextColor(color_white)
	closeBtn:SetFont("LYGInv:Title")
	closeBtn:SetSize(unitX / 1.75, unitX / 1.75)

	function closeBtn:DoClick()
		frame:Remove()
	end

	function closeBtn:Paint(w, h)
		draw.RoundedBox(4, 0, 0, w, h, orange)
	end

	net.Receive("LYGInv::EquipItem", function()
		local idx = net.ReadUInt(8)
		if idx == 0 then return end

		local item = itemBtns[idx]
		if not IsValid(item) then return end

		item.amount = net.ReadUInt(12)

		if item.amount == 0 then
			item:Remove()
			itemBtns[idx] = nil
			recomputeScroll()
		end
	end)
end

net.Receive("LYGInv::FetchInv", function()
	local items = {}

	local count = net.ReadUInt(8)

	for i = 1, count do
		items[net.ReadString()] = {
			amount = net.ReadUInt(12),
			custom = net.ReadString()
		}
	end

	showInv(items)
end)

concommand.Add("LYGInv", function()
	net.Start("LYGInv::FetchInv")
	net.SendToServer()
end)


------------------ End of the code snippet ------------------

net.Receive("LYGUB:Wos", function(ply,len)
    local ply = net.ReadEntity()
    local anim = net.ReadString()
    local startpoint = net.ReadFloat()
    local loop = net.ReadBool()

    if IsValid(ply) then
       ply:AddVCDSequenceToGestureSlot(GESTURE_SLOT_CUSTOM, ply:LookupSequence(anim), startpoint, not loop)  
    end
end)
