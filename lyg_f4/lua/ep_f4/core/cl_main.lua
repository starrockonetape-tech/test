--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_f4/lua/ep_f4/core/cl_main.lua
	trace: addons/lyg_f4/lua/autorun/load_ep_f4___.lua:7: in function 'ClientFile'
	addons/lyg_f4/lua/autorun/load_ep_f4___.lua:31: in function 'v'
	lua/includes/modules/hook.lua:102: in function 'Run'
	addons/lyg_load/lua/lyg_load/client/cl_load.lua:464: in function 'func'
	lua/includes/extensions/net.lua:34: in function <lua/includes/extensions/net.lua:19>
]]

EPF4 = EPF4 or {}
hook.Add("PlayerBindPress", "EPF4:Bind", function(ply, bind, pressed)
	if bind == "gm_showspare2" and pressed then
		DarkRP.openF4Menu()
		return true
	end
end)


local grey = Color(45, 45, 45, 210)
local grey0 = Color(58, 58, 58)
local grey02 = Color(49, 49, 49)
local greya0 = Color(90, 90, 90)

function OpenF4Menu(customOpenPanel)
	if IsValid(EPF4.frame) then 
		EPF4.frame:Remove()
	end
	EPF4.frame = vgui.Create("LYG:Panel")
	EPF4.frame:SetTitle("")
    EPF4.frame:SetFrameSize(1140, 660)

	EPF4.frame:Center()
	EPF4.frame:MakePopup()
	EPF4.frame:ShowCloseButton(false)
	EPF4.frame.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, Color(50, 50, 50, 225))
		draw.RoundedBox(6, 0, 0, ss(1526), ss(44), Color(46, 46, 46, 140))
		--page title
		draw.RoundedBox(6, ss(8), ss(6), ss(181), ss(30), Color(31, 31, 31))
		draw.SimpleText("LePtitDarkRP", EPLIB.Fonts.Get(7, "Gotham Bold", true), ss(95), ss(21), color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

		-- coins
		draw.RoundedBox(6, ss(1240), ss(6), ss(94), ss(30), Color(31, 31, 31))
		draw.SimpleText(coins, EPLIB.Fonts.Get(5.5, "Gotham Bold", true), ss(1250), ss(19.5), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

		
	end

	local navBar = vgui.Create("DPanel", EPF4.frame)
	navBar:SetSize(ss(200), EPF4.frame:GetTall())
	navBar:Dock(LEFT)
	navBar:DockMargin(ss(15), ss(35), 0, ss(20))

	navBar.Paint = function(self, w, h)
		draw.RoundedBox(ss(6), 0, 0, w, h, EPLIB.Colors.Get("orange"))
		draw.RoundedBox(ss(4), 0, ss(2), w, h-ss(4), grey0)

		draw.RoundedBox(ss(4), ss(20), h-ss(60), w-ss(40), ss(40), grey02)
		draw.SimpleText(EPF4.playernumber.." Joueur", EPLIB.Fonts.Get(7.5), ss(100), h-ss(40), color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end
	local contentArea = vgui.Create("DPanel", EPF4.frame)
	contentArea:SetPos(ss(225), ss(8))
	contentArea:SetSize(EPF4.frame:GetWide() - ss(255), EPF4.frame:GetTall() - ss(20))
	contentArea.Paint = function(self, w, h)
	end
	local function DisplayContent(panelCreator)
		contentArea:Clear()
		if type(panelCreator) == "function" then
			panelCreator(contentArea)
		else
			print("[Erreur] F4")
		end
	end


	local function AddNavButton(name, onClick)
		local button = vgui.Create("DButton", navBar)
		button:Dock(TOP)
		button:SetHeight(ss(40))
		button:DockMargin(ss(15),ss(15),ss(15),0)
		button:SetText("")
		button.Paint = function(self, w, h)
			draw.RoundedBox(ss(6), 0, 0, w-ss(5), h, EPLIB.Colors.Get("orange"))
			draw.RoundedBox(ss(2), ss(2.5), 0, w-ss(8), h, grey02)
			draw.RoundedBox(ss(6), ss(10), 0, w-ss(10), h, grey02)
			draw.SimpleText(name, EPLIB.Fonts.Get(7, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end
		button.DoClick = onClick
	end

	if EPF4.Config.Calendar == true then
		local buttonCalendar = vgui.Create("DButton", navBar)
		buttonCalendar:Dock(BOTTOM)
		buttonCalendar:SetHeight(ss(40))
		buttonCalendar:DockMargin(ss(15),ss(10),ss(15),ss(70))
		buttonCalendar:SetText("")
		buttonCalendar.Paint = function(self, w, h)
			EPLIB.UI.drawRoundedMaterial(ss(1), ss(1), w-ss(2), h-ss(2), ss(4), EPLIB.Materials.Get("GiftPatern"), color_white, ss(300), ss(300))
			draw.SimpleText("Calendrier", EPLIB.Fonts.Get(7, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end
		buttonCalendar.DoClick = function()
			net.Start("EPF4:OpenedCases")
			net.SendToServer()
		end

		net.Receive("EPF4:OpenedCases", function()
			local dataLength = net.ReadUInt(32)
			local compressedData = net.ReadData(dataLength)
			local jsonData = util.Decompress(compressedData)

			if not jsonData then
				print("[EPF4] Erreur : données reçues invalides ou non décompressables.")
				return
			end

			local openedCases = util.JSONToTable(jsonData)

			if not istable(openedCases) then
				print("[EPF4] Erreur : données reçues ne sont pas une table.")
				return
			end

			-- print("[EPF4] Cases ouvertes reçues :")
			-- PrintTable(openedCases)
			DisplayContent(EPF4.FrameCalendar(openedCases))
		end)
	end

	local buttonShop = vgui.Create("DButton", navBar)
	buttonShop:Dock(BOTTOM)
	buttonShop:SetHeight(ss(40))
	if EPF4.Config.Calendar == true then
		buttonShop:DockMargin(ss(15),ss(15),ss(15),0)
	else 
		buttonShop:DockMargin(ss(15),ss(10),ss(15),ss(70))
	end
	buttonShop:SetText("")
	buttonShop.Paint = function(self, w, h)
		draw.RoundedBox(ss(6), 0, 0, w, h, EPLIB.Colors.Get("green"))
		draw.RoundedBox(ss(2), ss(2), 0, w-ss(4), h, grey02)
		draw.SimpleText("♦ Boutique ♦", EPLIB.Fonts.Get(7, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end
	buttonShop.DoClick = function()
		-- gui.OpenURL("https://lyg.fr")
		-- net.Start("EPF4:OpenIGShop")
		-- net.SendToServer()
		RunConsoleCommand("say", "!lygshop")
		EPF4.frame:Remove()
	end
	if customOpenPanel == "shop" then
		net.Start("EPF4:OpenIGShop")
		net.SendToServer()
	end

	net.Receive("EPF4:OpenIGShop", function()
		local coins = net.ReadUInt(32)
		DisplayContent(EPF4.EPF4.frameIgJob(coins))
	end)

------------------------------------------------------------

	AddNavButton("Métiers", function()
		DisplayContent(EPF4.FrameJob(contentArea))
	end)

	AddNavButton("Favoris", function()
		DisplayContent(EPF4.FrameJobFav(contentArea))
	end)

	AddNavButton("Achats", function()
		DisplayContent(EPF4.FrameItems(contentArea))
	end)

	AddNavButton("Commandes", function()
		DisplayContent(EPF4.FrameCmd(contentArea))
	end)

	DisplayContent(EPF4.FrameJob(contentArea))
end

EPF4.playernumber = "0"
local updateInterval = 60

local lastUpdateTime = 0

local function UpdatePlayerData()
	local currentTime = os.time()
	if currentTime - lastUpdateTime >= updateInterval then
		lastUpdateTime = currentTime
		EPLIB.Api.Get("https://glist.fr/api/apiLYG.php?id=1",

			function(body)
				local data = util.JSONToTable(body)
				if data and data[1] and data[1].players then
					EPF4.playernumber = data[1].players
				else
					EPF4.playernumber = "0"
				end
			end,
			function(error)
				print("Failed to fetch data: " .. error)
				EPF4.playernumber = "0"
			end
		)
	end
end

function DarkRP.openF4Menu()
	OpenF4Menu()
	UpdatePlayerData()
end