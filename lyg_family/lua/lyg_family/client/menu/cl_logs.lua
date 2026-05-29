--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_family/lua/lyg_family/client/menu/cl_logs.lua
	trace: addons/lyg_family/lua/autorun/loader_lyg_family.lua:9: in function 'ClientFile'
	addons/lyg_family/lua/autorun/loader_lyg_family.lua:40: in main chunk
]]

local COLORS = {
	bg = Color(36,36,40),
	header = Color(51,51,51),
	text = Color(240,240,240),
	sub = Color(180,180,180),
	deposit = Color(46, 204, 113),
	withdraw = Color(231, 76, 60),
	accent = EPLIB.Colors.Get("orange"),
	primary = EPLIB.Colors.Get("orange"),
    secondary = Color(207, 119, 47),
    background = Color(45, 45, 45),
    card_bg = Color(36, 36, 40),
    text_primary = Color(240, 240, 240),
    text_secondary = Color(180, 180, 180),
    success = Color(46, 204, 113),
    warning = Color(206, 162, 80),
    danger = Color(231, 76, 60),
    info = Color(52, 152, 219),
    input_bg = Color(50, 50, 55),
    button_bg = Color(70, 70, 75),
    button_hover = Color(80, 80, 85)
}

local fmlogs = {}

local function loadLogs(familyId, onLoaded)
	LYGFM.getAllLogsByFamilyId(familyId, function(logs, err)
		if not logs then
			fmlogs = {}
			MsgN("[LYGFM] Failed to load logs: " .. tostring(err))
		else
			fmlogs = logs
		end
		if onLoaded then onLoaded() end
	end)
end


function LYGFM.CreateLogs(contentArea)
	loadLogs(LYGFM.getFamilyId(LocalPlayer()), function()
		for k, v in pairs(contentArea:GetChildren()) do v:Remove() end
    	local yPos = ss(20)

		local panel = vgui.Create("DPanel", contentArea)
		panel:SetSize(contentArea:GetWide(), contentArea:GetTall())
		panel.Paint = function(s,w,h) draw.RoundedBox(0,0,0,w,h,COLORS.bg) end

		local headerCard = vgui.Create("DPanel", panel)
		headerCard:SetPos(ss(20), yPos)
		headerCard:SetSize(panel:GetWide() - ss(40), ss(120))
		headerCard.Paint = function(s, w, h)
			draw.RoundedBox(ss(6), 0, 0, w, h, Color(51, 51, 51, 197))
			
			local gradient = Material("vgui/gradient-u")
			EPLIB.UI.drawRoundedMaterial(0, 0, w, h, ss(6), gradient, Color(158, 158, 158, 12), w, h/2)
		end

		local bankIcon = vgui.Create("DPanel", headerCard)
		bankIcon:SetPos(ss(30), ss(30))
		bankIcon:SetSize(ss(60), ss(60))
		bankIcon.Paint = function(s, w, h)
			draw.RoundedBox(ss(6), 0, 0, w, h, COLORS.primary)
			surface.SetDrawColor(255, 255, 255, 200)
			LYGLIB.DrawMaterial("book.png", ss(10), ss(10), ss(40), ss(40))
		end

		local bankTitle = vgui.Create("DLabel", headerCard)
		bankTitle:SetPos(ss(110), ss(25))
		bankTitle:SetSize(ss(400), ss(35))
		bankTitle:SetText("Logs des transactions ")
		bankTitle:SetFont(EPLIB.Fonts.Get(10, "Gotham Bold", true))
		bankTitle:SetTextColor(COLORS.text_primary)

		local bankDesc = vgui.Create("DLabel", headerCard)
		bankDesc:SetPos(ss(110), ss(65))
		bankDesc:SetSize(ss(400), ss(25))
		bankDesc:SetText("Consultez l'historique des transactions de votre famille.")
		bankDesc:SetFont(EPLIB.Fonts.Get(5.5, "Gotham Bold", true))
		bankDesc:SetTextColor(Color(255, 255, 255, 200))

		yPos = yPos + ss(140)

		local filterPanel = vgui.Create("DPanel", panel)
		filterPanel:SetPos(ss(20), ss(150))
		filterPanel:SetSize(panel:GetWide()-ss(40), ss(36))
		filterPanel.Paint = function() end

		local currentFilter = "all"
		local searchBox = vgui.Create("DTextEntry", filterPanel)
		searchBox:SetPos(ss(8), 0)
		searchBox:SetSize(ss(300), ss(28))
		searchBox:SetPlaceholderText("Rechercher par joueur")
		searchBox:SetFont(EPLIB.Fonts.Get(5, "Gotham Bold", true))
		searchBox.Paint = function(s,w,h) draw.RoundedBox(ss(6),0,0,w,h,Color(50,50,55)) s:DrawTextEntryText(COLORS.text, COLORS.accent, COLORS.text) end


		local listPanel = vgui.Create("DScrollPanel", panel)
		listPanel:SetPos(ss(20), ss(190))
		listPanel:SetSize(panel:GetWide()-ss(40), panel:GetTall()-ss(160))

		local function buildList()
			listPanel:Clear()
			local query = (searchBox:GetText() or ""):lower()
			for i, log in ipairs(fmlogs) do
				if currentFilter ~= "all" then
					if currentFilter == "withdraw" and tostring(log.type) ~= "1" then continue end
					if currentFilter == "deposit" and tostring(log.type) ~= "2" then continue end
				end
				if query ~= "" then
					local combined = (log.last_name):lower()
					if not string.find(combined, query, 1, true) then continue end
				end

				local item = vgui.Create("DPanel", listPanel)
				item:SetSize(listPanel:GetWide()-ss(8), ss(48))
				item:Dock(TOP)
				item:DockMargin(0,0,0,ss(8))
				item.Paint = function(s,w,h)
					draw.RoundedBox(ss(6),0,0,w,h, Color(30,30,33))
					draw.SimpleText(log.date, EPLIB.Fonts.Get(5, "Gotham Bold", true), ss(12), ss(8), COLORS.sub, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
					draw.SimpleText(log.last_name, EPLIB.Fonts.Get(6, "Gotham Bold", true), ss(12), ss(24), COLORS.text, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
					local amountColor = (tostring(log.type)=="2") and COLORS.deposit or COLORS.withdraw
					draw.SimpleText((tostring(log.type)=="2" and "+" or "-") .. string.Comma(log.money) .. "€", EPLIB.Fonts.Get(6, "Gotham Bold", true), w-ss(12), h/2, amountColor, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
				end
			end
		end
		local function makeFilterButton(x, text, filt)
			local btn = vgui.Create("DButton", filterPanel)
			btn:SetPos(x,0)
			btn:SetSize(ss(90), ss(28))
			btn:SetText(text)
			btn:SetFont(EPLIB.Fonts.Get(5, "Gotham Bold", true))
			btn:SetTextColor(COLORS.text)
			btn.Paint = function(s,w,h)
				local bg = (currentFilter==filt) and COLORS.accent or Color(60,60,60)
				draw.RoundedBox(ss(6),0,0,w,h,bg)
			end
			btn.DoClick = function()
				currentFilter = filt
				buildList()
			end
			return btn
		end

		makeFilterButton(ss(320), "Tous", "all")
		makeFilterButton(ss(420), "Dépôts", "deposit")
		makeFilterButton(ss(520), "Retraits", "withdraw")


		searchBox.OnEnter = function()
			buildList()
		end

		buildList()
	end)
end