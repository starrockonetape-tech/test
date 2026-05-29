--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_other/lua/other/cl_tab.lua
	trace: addons/lyg_other/lua/autorun/lyg_other.lua:23: in function 'recursiveLoad'
	addons/lyg_other/lua/autorun/lyg_other.lua:34: in main chunk
]]

local COLORS = {
	fondateur      = Color(255, 0, 0),
	developpeur    = Color(255, 230, 0),
	helpeur        = Color(0, 111, 255),
	moderateur     = Color(0, 201, 20),
	admin          = Color(224, 0, 233),
	superadmin     = Color(255, 187, 0),
	user           = Color(255, 255, 255),
	VIP            = Color(201, 104, 31),
	VIPplus        = Color(145, 145, 145),
	VIPPremium     = Color(255, 208, 0),
	VIPPlatinium   = Color(255, 213, 0),
	VIPDiamant     = Color(0, 195, 255),
	ping_good      = Color(0, 255, 0),
	ping_warn      = Color(255, 255, 0),
	ping_mid       = Color(255, 165, 0),
	ping_bad       = Color(255, 0, 0),
	bg_main        = Color(70, 70, 70, 162),
	bg_panel       = Color(50, 50, 50, 200),
	bg_header_even = Color(70, 70, 70, 80),
	orange         = Color(255, 153, 0),
	badge_bg1      = Color(56, 56, 56),
	badge_bg2      = Color(48, 48, 48, 84),
	footer_box     = Color(50, 50, 50, 200),
	white          = Color(255, 255, 255),
	white_alpha    = Color(255, 255, 255, 197),
	gray           = Color(200, 200, 200),
	blue           = Color(0, 174, 255),
	-- Backgrounds
	bg_dark        = Color(13, 13, 13, 157),
	bg_dark_solid  = Color(30, 30, 30, 200),
	bg_row_odd     = Color(50, 50, 50, 100),
	bg_row_hover   = Color(60, 60, 60, 180),
	bg_row_offline = Color(35, 35, 35, 120),
	bg_row_offline_hover = Color(50, 50, 50, 150),
	bg_friend_row  = Color(40, 40, 40, 150),
	bg_progress    = Color(40, 40, 40, 200),
	bg_avatar      = Color(60, 60, 60),
	-- Textes
	text_hint      = Color(214, 214, 214, 159),
	text_gray      = Color(150, 150, 150),
	text_offline   = Color(180, 180, 180),
	text_offline_id = Color(120, 120, 120),
	text_placeholder = Color(100, 100, 100),
	-- Boutons
	btn_add        = Color(25, 211, 118, 150),
	btn_add_hover  = Color(59, 247, 153, 200),
	btn_remove     = Color(255, 87, 87, 231),
	btn_remove_hover = Color(253, 68, 68, 200),
	-- Statuts
	status_online  = Color(0, 200, 100),
	status_warning = Color(255, 180, 0),
	status_danger  = Color(200, 50, 50),
	-- Overlay
	overlay_white  = Color(255, 255, 255, 4)
}

local mainPanel

local ranklist_custom = {
	["76561198364642919"] = {
		color = COLORS.fondateur,
		text  = "Fondateur",
		img   = "fondateur"
	},
	["76561198115550675"] = {
		color = COLORS.fondateur,
		text  = "Fondateur",
		img   = "fondateur"
	}
}

local ranklist = {
	["helpeur test"] = { color = COLORS.helpeur, text = "Helpeur Test", img  = "helpeur" },
	["helpeur"]      = { color = COLORS.helpeur, text = "Helpeur", img = "helpeur" },
	["moderateur"]   = { color = COLORS.moderateur,  text = "Modérateur", img = "moderateur" },
	["admin"]        = { color = COLORS.admin, text = "Administrateur", img = "administrateur" },
	["adming"]       = { color = COLORS.admin, text = "Administrateur Général", img = "administrateur" },
	["superadmin"]   = { color = COLORS.superadmin, text = "Responsable", img = "responsable" },
	["user"]         = { color = COLORS.user, text = "Joueur", img = "people-sharp" },
	["VIP"]          = { color = COLORS.VIP, text = "VIP" },
	["VIP+"]         = { color = COLORS.VIPplus, text = "VIP+", img = "vipplus" },
	["VIPPremium"]   = { color = COLORS.VIPPremium, text = "VIP Premium", img = "vippremium" },
	["VIPPlatinium"] = { color = COLORS.VIPPlatinium, text = "VIP Platinium", img = "vipplat" },
	["VIPDiamant"]   = { color = COLORS.VIPDiamant, text = "VIP Diamant", img = "vipdiams" }
}

local discordConfig = {
	[1] = {
		name = "Discord communautaire",
		url = "https://discord.gg/lyg",
		icon = "logodiscordnew.png",
		color = Color(88, 101, 242)
	},
	[2] = {
		name = "Discord LePtitDarkRP",
		url = "https://discord.gg/jkzucBmDtS",
		icon = "logolyg1.png",
		color = Color(255, 153, 0)
	}
}

local friendsList = EPLIB.Datas.Get("lyg_scoreboard", "friends") or {}

local function SaveFriends()
	EPLIB.Datas.Set("lyg_scoreboard", "friends", friendsList)
end

local function AddFriend(steamid64, name)
	local sid = tostring(steamid64)
	if not sid or friendsList[sid] then return false end
	friendsList[sid] = {
		name = tostring(name or "Inconnu"),
		steamid = sid
	}
	SaveFriends()
	return true
end

local function RemoveFriend(steamid64)
	local sid = tostring(steamid64)
	if not sid then return false end
	if friendsList[sid] then
		friendsList[sid] = nil
	elseif friendsList[tonumber(sid)] then
		friendsList[tonumber(sid)] = nil
	else
		return false
	end
	SaveFriends()
	return true
end

local function IsFriend(steamid64)
	local sid = tostring(steamid64)
	return friendsList[sid] ~= nil or friendsList[tonumber(sid)] ~= nil
end

local function GetFriendsOnline()
	local online = {}
	for _, ply in ipairs(player.GetAll()) do
		if IsFriend(ply:SteamID64()) then
			table.insert(online, ply)
		end
	end
	return online
end

local function GetFriendsOffline()
	local offline = {}
	local onlineSteamIDs = {}
	for _, ply in ipairs(player.GetAll()) do
		onlineSteamIDs[tostring(ply:SteamID64())] = true
	end
	for steamid64, data in pairs(friendsList) do
		local sidStr = tostring(steamid64)
		if not onlineSteamIDs[sidStr] then
			local friendName = "Inconnu"
			if type(data) == "table" and data.name then
				friendName = data.name
			end
			table.insert(offline, { steamid = sidStr, name = friendName })
		end
	end
	return offline
end

local function pingstatus(ping)
	if ping < 100 then
		return Material("materials/icons/fullping.png", "noclamp smooth")
	elseif ping < 150 then
		return Material("materials/icons/3bar.png", "noclamp smooth")
	elseif ping < 200 then
		return Material("materials/icons/2bar.png", "noclamp smooth")
	else
		return Material("materials/icons/1bar.png", "noclamp smooth")
	end
end

local function pingstatuscolor(ping)
	if ping < 100 then
		return COLORS.ping_good
	elseif ping < 150 then
		return COLORS.ping_warn
	elseif ping < 200 then
		return COLORS.ping_mid
	else
		return COLORS.ping_bad
	end
end

local function Countgm()
	local count = 0
	for _, ply in ipairs(player.GetAll()) do
		if ply:isCP() then count = count + 1 end
	end
	return count
end




local badgeConfig = {
	bug_finder = { 
		mat = Material("lyg/badge/bug_finder_badge_48.png"),
		name = "Chercheur de bug",
		desc = "A aidé à trouver et signaler des bugs importants sur le serveur." 
	},
	discord_link = { 
		mat = Material("lyg/badge/discord_badge_32.png"), 
		name = "Link Discord",
		desc = "Communauté Discord LYG." 
	},
	discord_nitro = { 
		mat = Material("lyg/badge/nitro_badge_32.png"), 
		name = "Boost lyg",
		desc = "Boost le discord LiveYourGame." 
	},
	heart = { 
		mat = Material("notifications_lyg/hint.png"),
		name = "Cœur de la Communauté",
		desc = "Toujours positif, aide les nouveaux et répand la bonne humeur." 
	},
	event_winner = {
		mat = Material("lyg/badge/trophy_badge_32.png"),
		name = "Vainqueur d'Événement",
		desc = "A remporté un événement spécial organisé sur le serveur."
	},
	old_timer = {
		mat = Material("notifications_lyg/hint.png"),
		name = "Ancien",
		desc = "Joueur fidèle présent depuis plus de 5 an."
	},
	helper = {
		mat = Material("notifications_lyg/hint.png"),
		name = "Aideur",
		desc = "A aidé de nombreux joueurs sur le serveur."
	},
	top_donator = {
		mat = Material("notifications_lyg/hint.png"),
		name = "Top Donateur",
		desc = "A soutenu le serveur financièrement."
	},
	noel_2025 = {
		mat = Material("epf4/icons/gift/giftopen.png"),
		name = "Noël 2025",
		desc = "A ouvert toutes les cases du calendrier."
	}
}

local playerBadges = {}
local lastBadgeFetch = 0
local badgeFetchInterval = 300

local function FetchPlayerBadges()
	local t = os.time()
	if t - lastBadgeFetch < badgeFetchInterval then return end
	lastBadgeFetch = t
	print("Fetching player badges...")

	EPLIB.Api.Get("https://liveyourgame.link/api/badge/badge.php",
		function(body)
			local data = util.JSONToTable(body)
			-- PrintTable(data)

			if not data then return end
			playerBadges = {}

			for steamid, badges in pairs(data) do
				local sid = tostring(steamid)
				if sid:StartWith("s") then
					sid = sid:sub(2)
				end

				playerBadges[sid] = {}
				for badge, has in pairs(badges) do
					if has == true or has == "true" or has == 1 then
						table.insert(playerBadges[sid], tostring(badge))
					end
				end
			end
		end,
		function(err)
			print("Failed to fetch badge data: " .. err)
		end
	)
end

FetchPlayerBadges()

local function CustomScoreboard()
			-- PrintTable(playerBadges)

	if IsValid(tab) then tab:Remove() end

	tab = vgui.Create("DFrame")
	tab:SetSize(ScrW(), ScrH())
	tab:Center()
	tab:SetTitle("")
	tab:SetDraggable(false)
	tab:ShowCloseButton(false)
	tab:MakePopup()
	tab:SetKeyboardInputEnabled(true)
	tab:SetMouseInputEnabled(true)

	function tab:Paint(w, h)
		Derma_DrawBackgroundBlur(self, self.m_fCreateTime)
		draw.RoundedBox(0, 0, 0, w, h, COLORS.overlay_white)
	end

	tab.m_fCreateTime = SysTime()

	mainPanel = vgui.Create("DPanel", tab)
	mainPanel:SetSize(ss(1712), ss(928))
	mainPanel:Center()
	mainPanel:SetVisible(true)
	function mainPanel:Paint(w, h)
		draw.RoundedBox(6, 0, 0, w, h, COLORS.bg_dark)

		draw.RoundedBox(6, ss(10), ss(10), ss(50), ss(50), COLORS.bg_dark)
		surface.SetDrawColor(color_white)
        LYGLIB.DrawMaterial("skull_800.png", ss(15), ss(15), ss(40), ss(40))
		draw.SimpleText("LiveYourGame", EPLIB.Fonts.Get(9.5, "Gotham Bold", true), ss(75), ss(24), COLORS.orange, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		draw.SimpleText("LePtitDarkRP", EPLIB.Fonts.Get(7.5, "Gotham Bold", true), ss(75), ss(47), COLORS.white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

		surface.SetDrawColor(COLORS.bg_dark)
		surface.DrawLine(ss(10), ss(70), w - ss(10), ss(70))

		draw.SimpleText("Liste des joueurs", EPLIB.Fonts.Get(10, "Gotham Bold", true), ss(15), ss(95), COLORS.white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		draw.SimpleText("Vous pouvez voir tous les joueurs du serveur", EPLIB.Fonts.Get(6.5, "Gotham Bold", true), ss(15), ss(118), COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

	end

	local closeBtn = vgui.Create("DButton", mainPanel)
	closeBtn:SetSize(ss(150), ss(40))
	closeBtn:SetPos(ss(1712) - ss(60), ss(15))
	closeBtn:SetText("")
	closeBtn:SetCursor("hand")
	local closeHovered = false
	closeBtn.Paint = function(self, w, h)

		surface.SetDrawColor(color_white)
		if LYGLIB.GetMaterial("close.png") then
			LYGLIB.DrawMaterial("close.png", ss(10), h / 2 - ss(10), ss(20), ss(20))
		end
		-- draw.SimpleText("Retour en jeu", EPLIB.Fonts.Get(6, "Gotham Bold", true), ss(38), h / 2, COLORS.white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
	end
	closeBtn.OnCursorEntered = function() closeHovered = true end
	closeBtn.OnCursorExited = function() closeHovered = false end
	closeBtn.DoClick = function()
		if IsValid(tab) then
			tab:Remove()
		end
		gui.EnableScreenClicker(false)
		inputFocused = false
	end

	local searchBar = vgui.Create("DTextEntry", mainPanel)
	searchBar:SetSize(ss(300), ss(30))
	searchBar:SetPos(ss(750), ss(100))
	searchBar:SetPlaceholderText("Rechercher un joueur...")
	searchBar:SetFont(EPLIB.Fonts.Get(5.5, "Gotham Bold", true))
	searchBar:SetTextColor(COLORS.white)
	searchBar.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, COLORS.bg_dark)
		self:DrawTextEntryText(COLORS.white, COLORS.orange, COLORS.white)
		if self:GetText() == "" then
			draw.SimpleText(self:GetPlaceholderText(), EPLIB.Fonts.Get(6, "Gotham Bold", true), ss(10), h / 2, COLORS.text_gray, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end
	end

	local playerCountPanel = vgui.Create("DPanel", mainPanel)
	playerCountPanel:SetSize(ss(100), ss(30))
	playerCountPanel:SetPos(ss(1055), ss(100))
	playerCountPanel.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, COLORS.bg_dark)
		draw.SimpleText(LYGLIB.GetPlayerCount() .. " / 180", EPLIB.Fonts.Get(6, "Gotham Bold", true), w / 2, h / 2, COLORS.white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end
	
	playerPanel = vgui.Create("DScrollPanel", mainPanel)
	playerPanel:SetSize(ss(1149), ss(755))
	playerPanel:SetPos(ss(21), ss(148))
	local sbar = playerPanel:GetVBar()
	sbar:SetHideButtons(true)
	sbar:SetWide(ss(8))
	sbar.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, COLORS.bg_dark)
	end
	sbar.btnGrip.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, COLORS.orange)
	end

	playerPanel.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, ss(1134), ss(752), COLORS.bg_dark)
	end

	local function RefreshPlayerList(searchText)
		playerPanel:Clear()
		searchText = searchText and searchText:lower() or ""

		local rowIndex = 0
		for _, ply in ipairs(player.GetAll()) do
			local nick = ply:Nick():lower()
			local steamid = ply:SteamID64()
			
			if searchText == "" or nick:find(searchText, 1, true) or tostring(steamid):find(searchText, 1, true) then
				rowIndex = rowIndex + 1
				local i = rowIndex
				local usergroup = ply:GetUserGroup()

				local playerRow = vgui.Create("DPanel", playerPanel)
				playerRow:SetSize(ss(10), ss(60))
				playerRow:Dock(TOP)
				playerRow:DockMargin(ss(5), ss(5), ss(12), ss(0))

				playerRow.Paint = function(self, w, h)
					local bgColor = (i % 2 == 0) and COLORS.bg_header_even or COLORS.bg_row_odd
					draw.RoundedBox(6, 0, 0, w, h, bgColor)

					draw.SimpleText("NOM", EPLIB.Fonts.Get(5.5, "Gotham Bold", true), ss(70), ss(12), COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
					draw.SimpleText(ply:Nick(), EPLIB.Fonts.Get(6, "Gotham Bold", true), ss(70), ss(30), COLORS.white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
				
					draw.SimpleText("GRADE", EPLIB.Fonts.Get(5.5, "Gotham Bold", true), ss(300), ss(12), COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
					surface.SetDrawColor(color_white)
					local rankData = ranklist_custom[steamid] or ranklist[usergroup]
					if rankData and rankData.img and LYGLIB.GetMaterial(rankData.img..".png") then
						LYGLIB.DrawMaterial(rankData.img..".png", ss(300), ss(30), ss(16), ss(16))
					end
					if rankData then
						draw.SimpleText(rankData.text, EPLIB.Fonts.Get(6, "Gotham Bold", true), ss(320), ss(30), rankData.color, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
					end
				
					draw.SimpleText("STEAMID", EPLIB.Fonts.Get(5.5, "Gotham Bold", true), ss(520), ss(12), COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
					draw.SimpleText(steamid, EPLIB.Fonts.Get(6, "Gotham Bold", true), ss(520), ss(30), COLORS.white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
					
					draw.SimpleText("BADGES", EPLIB.Fonts.Get(5.5, "Gotham Bold", true), ss(800), ss(12), COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
					local badges = playerBadges[steamid] or {}
					for j, badgeKey in ipairs(badges) do
						local badge = badgeConfig[badgeKey]
						if badge and badge.mat then
							draw.RoundedBox(4, ss(800 + (j - 1) * 22) - 2, ss(30) - 2, ss(16) + 4, ss(16) + 4, COLORS.badge_bg1)
							surface.SetDrawColor(color_white)
							surface.SetMaterial(badge.mat)
							surface.DrawTexturedRect(ss(800 + (j - 1) * 22), ss(30), ss(16), ss(16))
						end
					end

					draw.SimpleText("PING", EPLIB.Fonts.Get(5.5, "Gotham Bold", true), ss(1000), ss(12), COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
					surface.SetDrawColor(color_white)
					surface.SetMaterial(pingstatus(ply:Ping()))
					surface.DrawTexturedRect(ss(1000), ss(34), ss(16), ss(16))
					draw.SimpleText(tostring(ply:Ping()) .. " ms", EPLIB.Fonts.Get(6, "Gotham Bold", true), ss(1020), ss(30), pingstatuscolor(ply:Ping()), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)	
				end

				local avatar = vgui.Create("AvatarImage", playerRow)
				avatar:SetSize(ss(45), ss(45))
				avatar:SetPos(ss(10), ss(7))
				avatar:SetPlayer(ply, 64)

				local steamidBtn = vgui.Create("DButton", playerRow)
				steamidBtn:SetSize(ss(250), ss(25))
				steamidBtn:SetPos(ss(520), ss(25))
				steamidBtn:SetText("")
				steamidBtn:SetCursor("hand")
				local steamidHovered = false
				steamidBtn.Paint = function(self, w, h)

				end
				steamidBtn.OnCursorEntered = function() steamidHovered = true end
				steamidBtn.OnCursorExited = function() steamidHovered = false end
				steamidBtn.DoClick = function()
					SetClipboardText(tostring(steamid))
					surface.PlaySound("buttons/button15.wav")
					LYGUI.sendNotification("SteamID64 copié !", LYGUIColor(orange))
				end
			end
		end

		if rowIndex == 0 then
			local noResults = vgui.Create("DPanel", playerPanel)
			noResults:SetSize(ss(1100), ss(60))
			noResults:Dock(TOP)
			noResults:DockMargin(ss(5), ss(20), ss(12), ss(0))
			noResults.Paint = function(self, w, h)
				draw.SimpleText("Aucun joueur trouvé", EPLIB.Fonts.Get(8, "Gotham Bold", true), w / 2, h / 2, COLORS.text_gray, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
			end
		end
	end

	RefreshPlayerList()

	searchBar.OnChange = function(self)
		RefreshPlayerList(self:GetText())
	end

	local friendsPanel = vgui.Create("DPanel", mainPanel)
	friendsPanel:SetSize(ss(500), ss(480))
	friendsPanel:SetPos(ss(1190), ss(80))
	friendsPanel.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, ss(60), w, h - ss(60), COLORS.bg_dark)
		draw.SimpleText("Mes Amis", EPLIB.Fonts.Get(10, "Gotham Bold", true), ss(2), ss(15), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		draw.SimpleText("Gérez votre liste d'amis", EPLIB.Fonts.Get(6.5, "Gotham Bold", true), ss(2), ss(35), COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
	end

	local friendSearchBar = vgui.Create("DTextEntry", friendsPanel)
	friendSearchBar:SetSize(ss(350), ss(30))
	friendSearchBar:SetPos(ss(15), ss(75))
	friendSearchBar:SetPlaceholderText("Rechercher un ami...")
	friendSearchBar:SetFont(EPLIB.Fonts.Get(5.5, "Gotham Bold", true))
	friendSearchBar:SetTextColor(COLORS.white)
	friendSearchBar.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, COLORS.bg_dark_solid)
		self:DrawTextEntryText(COLORS.white, COLORS.orange, COLORS.white)
		if self:GetText() == "" then
			draw.SimpleText(self:GetPlaceholderText(), EPLIB.Fonts.Get(5.5, "Gotham Bold", true), ss(10), h / 2, COLORS.text_gray, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end
	end

	local addFriendBtn = vgui.Create("DButton", friendsPanel)
	addFriendBtn:SetSize(ss(115), ss(30))
	addFriendBtn:SetPos(ss(370), ss(75))
	addFriendBtn:SetText("")
	addFriendBtn:SetCursor("hand")
	local addHovered = false
	addFriendBtn.Paint = function(self, w, h)
		local bgColor = addHovered and COLORS.btn_add_hover or COLORS.btn_add
		draw.RoundedBox(6, 0, 0, w, h, bgColor)
		draw.SimpleText("+ Ajouter", EPLIB.Fonts.Get(5.5, "Gotham Bold", true), w / 2, h / 2, COLORS.white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end
	addFriendBtn.OnCursorEntered = function() addHovered = true end
	addFriendBtn.OnCursorExited = function() addHovered = false end

	local friendsScroll = vgui.Create("DScrollPanel", friendsPanel)
	friendsScroll:SetSize(ss(470), ss(350))
	friendsScroll:SetPos(ss(15), ss(115))
	local fsbar = friendsScroll:GetVBar()
	fsbar:SetHideButtons(true)
	fsbar:SetWide(ss(6))
	fsbar.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, COLORS.bg_dark)
	end
	fsbar.btnGrip.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, COLORS.orange)
	end

	local function RefreshFriendsList(searchText)
		friendsScroll:Clear()
		searchText = searchText and searchText:lower() or ""

		local onlineHeader = vgui.Create("DPanel", friendsScroll)
		onlineHeader:SetSize(ss(450), ss(25))
		onlineHeader:Dock(TOP)
		onlineHeader:DockMargin(0, 0, 0, ss(5))
		onlineHeader.Paint = function(self, w, h)
			draw.SimpleText("EN LIGNE", EPLIB.Fonts.Get(5, "Gotham Bold", true), ss(5), h / 2, COLORS.status_online, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end

		local onlineFriends = GetFriendsOnline()
		local foundOnline = false
		for _, ply in ipairs(onlineFriends) do
			if not IsValid(ply) then continue end
			local nick = ply:Nick():lower()
			if searchText == "" or nick:find(searchText, 1, true) then
				foundOnline = true
				local steamid64 = ply:SteamID64()
				local cachedNick = ply:Nick()

				local friendRow = vgui.Create("DPanel", friendsScroll)
				friendRow:SetSize(ss(450), ss(50))
				friendRow:Dock(TOP)
				friendRow:DockMargin(0, 0, ss(10), ss(5))

				local rowHovered = false
				friendRow.Paint = function(self, w, h)
					local bgColor = rowHovered and COLORS.bg_row_hover or COLORS.bg_friend_row
					draw.RoundedBox(6, 0, 0, w, h, bgColor)

					local displayNick = IsValid(ply) and ply:Nick() or cachedNick
					draw.SimpleText(displayNick, EPLIB.Fonts.Get(6, "Gotham Bold", true), ss(55), ss(15), COLORS.white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
					draw.SimpleText(tostring(steamid64), EPLIB.Fonts.Get(5, "Gotham Bold", true), ss(55), ss(35), COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
				end

				friendRow.OnCursorEntered = function() rowHovered = true end
				friendRow.OnCursorExited = function() rowHovered = false end

				local avatar = vgui.Create("AvatarImage", friendRow)
				avatar:SetSize(ss(40), ss(40))
				avatar:SetPos(ss(5), ss(5))
				avatar:SetPlayer(ply, 64)

				local removeBtn = vgui.Create("DButton", friendRow)
				removeBtn:SetSize(ss(30), ss(30))
				removeBtn:SetPos(ss(410), ss(10))
				removeBtn:SetText("")
				removeBtn:SetCursor("hand")
				
				local removeHovered = false
				removeBtn.Paint = function(self, w, h)
					local bgColor = removeHovered and COLORS.btn_remove_hover or COLORS.btn_remove
					draw.RoundedBox(6, 0, 0, w, h, bgColor)
					surface.SetDrawColor(color_white)
					if LYGLIB.GetMaterial("close.png") then
						LYGLIB.DrawMaterial("close.png", w / 2 - ss(10), h / 2 - ss(10), ss(20), ss(20))
					end
				end
				removeBtn.OnCursorEntered = function() removeHovered = true end
				removeBtn.OnCursorExited = function() removeHovered = false end
				removeBtn.DoClick = function()
					RemoveFriend(steamid64)
					RefreshFriendsList(friendSearchBar:GetText())
				end
			end
		end

		if not foundOnline then
			local noOnline = vgui.Create("DPanel", friendsScroll)
			noOnline:SetSize(ss(450), ss(30))
			noOnline:Dock(TOP)
			noOnline:DockMargin(0, 0, 0, ss(5))
			noOnline.Paint = function(self, w, h)
				draw.SimpleText("Aucun ami en ligne", EPLIB.Fonts.Get(5, "Gotham Bold", true), w / 2, h / 2, COLORS.text_gray, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
			end
		end

		local offlineHeader = vgui.Create("DPanel", friendsScroll)
		offlineHeader:SetSize(ss(450), ss(25))
		offlineHeader:Dock(TOP)
		offlineHeader:DockMargin(0, ss(10), 0, ss(5))
		offlineHeader.Paint = function(self, w, h)
			draw.SimpleText("HORS LIGNE", EPLIB.Fonts.Get(5, "Gotham Bold", true), ss(5), h / 2, COLORS.text_gray, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end

		local offlineFriends = GetFriendsOffline()
		local foundOffline = false
		for _, friendData in ipairs(offlineFriends) do
			local friendName = friendData.name
			local friendSteamid = friendData.steamid
			foundOffline = true

			local friendRow = vgui.Create("DPanel", friendsScroll)
			friendRow:SetSize(ss(450), ss(50))
			friendRow:Dock(TOP)
			friendRow:DockMargin(0, 0, ss(10), ss(5))

			local rowHovered = false
			friendRow.Paint = function(self, w, h)
				local bgColor = rowHovered and COLORS.bg_row_offline_hover or COLORS.bg_row_offline
				draw.RoundedBox(6, 0, 0, w, h, bgColor)

				draw.SimpleText(friendName, EPLIB.Fonts.Get(6, "Gotham Bold", true), ss(55), ss(15), COLORS.text_offline, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
				draw.SimpleText(tostring(friendSteamid), EPLIB.Fonts.Get(5, "Gotham Bold", true), ss(55), ss(35), COLORS.text_offline_id, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			end

			friendRow.OnCursorEntered = function() rowHovered = true end
			friendRow.OnCursorExited = function() rowHovered = false end

			local avatarBg = vgui.Create("DPanel", friendRow)
			avatarBg:SetSize(ss(40), ss(40))
			avatarBg:SetPos(ss(5), ss(5))
			avatarBg.Paint = function(self, w, h)
				draw.RoundedBox(6, 0, 0, w, h, COLORS.bg_avatar)
				draw.SimpleText("?", EPLIB.Fonts.Get(10, "Gotham Bold", true), w / 2, h / 2, COLORS.text_placeholder, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
			end

			local removeBtn = vgui.Create("DButton", friendRow)
			removeBtn:SetSize(ss(30), ss(30))
			removeBtn:SetPos(ss(410), ss(10))
			removeBtn:SetText("")
			removeBtn:SetCursor("hand")
			local removeHovered = false
				removeBtn.Paint = function(self, w, h)
					local bgColor = removeHovered and COLORS.btn_remove_hover or COLORS.btn_remove
					draw.RoundedBox(6, 0, 0, w, h, bgColor)
					surface.SetDrawColor(color_white)
					if LYGLIB.GetMaterial("close.png") then
						LYGLIB.DrawMaterial("close.png", w / 2 - ss(10), h / 2 - ss(10), ss(20), ss(20))
					end
				end
			removeBtn.OnCursorEntered = function() removeHovered = true end
			removeBtn.OnCursorExited = function() removeHovered = false end
			removeBtn.DoClick = function()
				RemoveFriend(friendSteamid)
				RefreshFriendsList(friendSearchBar:GetText())
			end
		end

		if not foundOffline then
			local noOffline = vgui.Create("DPanel", friendsScroll)
			noOffline:SetSize(ss(450), ss(30))
			noOffline:Dock(TOP)
			noOffline:DockMargin(0, 0, 0, ss(5))
			noOffline.Paint = function(self, w, h)
				draw.SimpleText("Aucun ami hors ligne", EPLIB.Fonts.Get(5, "Gotham Bold", true), w / 2, h / 2, COLORS.text_gray, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
			end
		end
	end

	RefreshFriendsList()

	friendSearchBar.OnChange = function(self)
		RefreshFriendsList(self:GetText())
	end

	addFriendBtn.DoClick = function()
		local menu = DermaMenu()
		menu:SetSkin("Default")

		for _, ply in ipairs(player.GetAll()) do
			if ply ~= LocalPlayer() and not IsFriend(ply:SteamID64()) then
				local playerName = ply:Nick()
				local playerSteamid = ply:SteamID64()
				menu:AddOption(playerName, function()
					AddFriend(playerSteamid, playerName)
					RefreshFriendsList(friendSearchBar:GetText())
				end):SetIcon("icon16/user_add.png")
			end
		end

		if #menu:GetCanvas():GetChildren() == 0 then
			menu:AddOption("Aucun joueur disponible"):SetIcon("icon16/cross.png")
		end

		menu:Open()
	end

	local discordPanel = vgui.Create("DPanel", mainPanel)
	discordPanel:SetSize(ss(500), ss(200))
	discordPanel:SetPos(ss(1190), ss(570))
	discordPanel.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, ss(60), w, h - ss(60), COLORS.bg_dark)
		draw.SimpleText("Nos Discord", EPLIB.Fonts.Get(8, "Gotham Bold", true), ss(2), ss(15), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		draw.SimpleText("Rejoignez notre communauté", EPLIB.Fonts.Get(5, "Gotham Bold", true), ss(2), ss(35), COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
	end

	for i, discord in ipairs(discordConfig) do
		local discordBtn = vgui.Create("DButton", discordPanel)
		discordBtn:SetSize(ss(470), ss(50))
		discordBtn:SetPos(ss(15), ss(75) + (i - 1) * ss(60))
		discordBtn:SetText("")
		discordBtn:SetCursor("hand")

		local hovered = false
		discordBtn.Paint = function(self, w, h)
			local bgColor = hovered and Color(discord.color.r, discord.color.g, discord.color.b, 200) or Color(discord.color.r, discord.color.g, discord.color.b, 120)
			draw.RoundedBox(6, 0, 0, w, h, bgColor)

			if LYGLIB.GetMaterial(discord.icon) then
				-- LYGLIB.DrawMaterial(discord.icon, ss(8), h / 2 - ss(16), ss(32), ss(32))
				surface.SetDrawColor(color_white)
        		
				EPLIB.UI.drawRoundedMaterial(ss(8), h / 2 - ss(16), ss(32), ss(32), 6, LYGLIB.GetMaterial(discord.icon), color_white, ss(32), ss(32))
			
			end

			draw.SimpleText(discord.name, EPLIB.Fonts.Get(6.5, "Gotham Bold", true), ss(55), h / 2, COLORS.white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			surface.SetDrawColor(color_white)
			LYGLIB.DrawMaterial("people-sharp.png", w - ss(100), h / 2 - ss(8), ss(16), ss(16))
			draw.SimpleText(discord.member or "+8000", EPLIB.Fonts.Get(5.5, "Gotham Bold", true), w - ss(80), h / 2, COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end

		discordBtn.OnCursorEntered = function()
			hovered = true
		end

		discordBtn.OnCursorExited = function()
			hovered = false
		end

		discordBtn.DoClick = function()
			gui.OpenURL(discord.url)
		end
	end

	local gendarmePanel = vgui.Create("DPanel", mainPanel)
	gendarmePanel:SetSize(ss(500), ss(120))
	gendarmePanel:SetPos(ss(1190), ss(780))
	gendarmePanel.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, COLORS.bg_dark)
		
		surface.SetDrawColor(color_white)
		if LYGLIB.GetMaterial("shield.png") then
			LYGLIB.DrawMaterial("shield.png", ss(20), h / 2 - ss(25), ss(50), ss(50))
		end
		
		draw.SimpleText("Gendarmes en service", EPLIB.Fonts.Get(8, "Gotham Bold", true), ss(85), ss(25), COLORS.white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		draw.SimpleText("Forces de l'ordre actives", EPLIB.Fonts.Get(5, "Gotham Bold", true), ss(85), ss(50), COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		
		local gendarmeCount = Countgm()
		local maxGendarmes = 4
		local percentage = math.Clamp(gendarmeCount / maxGendarmes, 0, 1)
		
		draw.RoundedBox(4, ss(85), ss(70), ss(300), ss(20), COLORS.bg_progress)
		
		local barColor = gendarmeCount >= 4 and COLORS.status_online or (gendarmeCount >= 2 and COLORS.status_warning or COLORS.status_danger)
		draw.RoundedBox(4, ss(85), ss(70), ss(300) * percentage, ss(20), barColor)
		
		draw.RoundedBox(6, w - ss(100), h / 2 - ss(30), ss(80), ss(60), COLORS.bg_dark_solid)
		draw.SimpleText(tostring(gendarmeCount), EPLIB.Fonts.Get(14, "Gotham Bold", true), w - ss(60), h / 2 - ss(5), barColor, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		draw.SimpleText("en ligne", EPLIB.Fonts.Get(4.5, "Gotham Bold", true), w - ss(60), h / 2 + ss(18), COLORS.text_gray, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end

end
-- CustomScoreboard()

local inputFocused = false

hook.Add("ScoreboardShow", "ShowCustomScoreboard", function()
	CustomScoreboard()

	FetchPlayerBadges()
	inputFocused = false 
	return true 
end)

hook.Add("ScoreboardHide", "HideCustomScoreboard", function()
	if inputFocused then
		return true 
	end
	
	if IsValid(tab) then
		tab:SetVisible(false)
	end
	gui.EnableScreenClicker(false)
end)

hook.Add("VGUIMousePressed", "DetectTextEntryClick", function(pnl, mouseCode)
	if IsValid(pnl) and (pnl:GetClassName() == "DTextEntry" or pnl:GetClassName() == "TextEntry") then
		inputFocused = true
	end
end)
