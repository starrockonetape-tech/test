--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_shop/lua/lyg_shop/shared/sh_config_shop.lua
	trace: addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:17: in function 'SharedFile'
	addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:30: in main chunk
]]

LYGShop = LYGShop or {}
LYGShop.config = LYGShop.config or {}
LYGShop.config.shop = LYGShop.config.shop or {}

local vipPrices = {
	[0] = 0,    -- no VIP
	[1] = 1000, -- VIP1
	[5] = 2000, -- VIP+
	[6] = 3500, -- VIP Premium
	[7] = 5000, -- VIP Platinium
	[8] = 10000 -- VIP Diamant 
}

local function getVIPPrice(ply, vipNum)
	return math.max(0, vipPrices[vipNum] - vipPrices[ply:GetNWInt("VIPRank", 0)])
end

local function buyVIP(vipNum)
	net.Start("LYGShop:BuyVIP")
	net.WriteUInt(vipNum, 4)
	net.SendToServer()
end

local function buyCar(car)
	net.Start("LYGShop:BuyCar")
	net.WriteString(car)
	net.SendToServer()
end

local function buyPack(packKey)
	if not LYGShop.config.shop.packs[packKey] then return end
	net.Start("LYGShop:BuyPack")
	net.WriteString(packKey)
	net.SendToServer()
end

local function buyBox(boxKey)
	if not LYGShop.config.shop.boxes[boxKey] then return end
	net.Start("LYGShop:BuyBox")
	net.WriteString(boxKey)
	net.SendToServer()
end

local function buyPromo()
	net.Start("LYGShop:BuyPromo")
	net.SendToServer()
end

-- RANGS
LYGShop.config.shop.ranks = {
	[1] = {
		title = "VIP",
		color = Color(199, 111, 20),
		mat = "vip",
		description = "Le pack d'entrée dans l'univers VIP !",
		frameInfo = function(self, w, h)
			draw.RoundedBox(6, ss(512), ss(10), ss(364), ss(400), Color(66,66,66))
			surface.SetDrawColor(color_white)
			LYGLIB.DrawMaterial("vip.png", ss(512), ss(10), ss(364), ss(400))

			draw.SimpleText("VIP", EPLIB.Fonts.Get(18), ss(24), ss(38), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Contient", EPLIB.Fonts.Get(8), ss(20), ss(110), Color(196,196,196), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Argent
			surface.SetDrawColor(color_white)
			LYGLIB.DrawMaterial("money1.png", ss(20), ss(140), ss(25), ss(25))
			draw.SimpleText("500.000 €", EPLIB.Fonts.Get(6), ss(50), ss(150), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Gangs
			draw.SimpleText("Accès aux gangs VIPs", EPLIB.Fonts.Get(6), ss(20), ss(190), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Braqueur VIP", EPLIB.Fonts.Get(5), ss(20), ss(220), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Cartel VIP", EPLIB.Fonts.Get(5), ss(20), ss(240), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Gangster VIP", EPLIB.Fonts.Get(5), ss(20), ss(260), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Mafieux VIP", EPLIB.Fonts.Get(5), ss(20), ss(280), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Yakuza VIP", EPLIB.Fonts.Get(5), ss(20), ss(300), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Printers
			draw.SimpleText("Accès à 1 Printer Exclusif", EPLIB.Fonts.Get(6), ss(20), ss(340), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Diamant", EPLIB.Fonts.Get(5), ss(20), ss(370), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Véhicules
			draw.SimpleText("Accès à des véhicules exclusifs", EPLIB.Fonts.Get(6), ss(20), ss(410), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("10 véhicules débloqués", EPLIB.Fonts.Get(5), ss(20), ss(440), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Armes
			draw.SimpleText("Accès à 2 armes dans le F6 (non permanentes)", EPLIB.Fonts.Get(6), ss(20), ss(480), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Flip Knife", EPLIB.Fonts.Get(5), ss(20), ss(510), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Micro Oren", EPLIB.Fonts.Get(5), ss(20), ss(530), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Props
			draw.SimpleText("Accès à un nombre de props supplémentaire", EPLIB.Fonts.Get(6), ss(20), ss(570), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- 25 Props au total soit 5 de plus", EPLIB.Fonts.Get(5), ss(20), ss(600), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end,

		price = function(ply)
			return getVIPPrice(ply, 1)
		end,
		owned = function(ply)
			return ply:GetNWInt("VIPRank", 0) >= 1
		end,
		onClick = function()
			buyVIP(1)
		end
	},
	[5] = {
		title = "VIP+",
		color = Color(198, 208, 222),
		mat = "vipplus",
		description = "Une version améliorée du pack VIP !",
		frameInfo = function(self, w, h)
			draw.RoundedBox(6, ss(512), ss(10), ss(364), ss(400), Color(66,66,66))
			surface.SetDrawColor(color_white)
			LYGLIB.DrawMaterial("vipplus.png", ss(512), ss(10), ss(364), ss(400))

			draw.SimpleText("VIP+", EPLIB.Fonts.Get(18), ss(24), ss(38), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Contient", EPLIB.Fonts.Get(8), ss(20), ss(110), Color(196,196,196), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			surface.SetDrawColor(color_white)
			LYGLIB.DrawMaterial("money1.png", ss(20), ss(140), ss(25), ss(25))
			draw.SimpleText("2.000.000 €", EPLIB.Fonts.Get(6), ss(50), ss(150), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			draw.SimpleText("Accès aux gangs VIPs", EPLIB.Fonts.Get(6), ss(20), ss(190), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Braqueur VIP", EPLIB.Fonts.Get(5), ss(20), ss(220), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Cartel VIP", EPLIB.Fonts.Get(5), ss(20), ss(240), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Gangster VIP", EPLIB.Fonts.Get(5), ss(20), ss(260), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Mafieux VIP", EPLIB.Fonts.Get(5), ss(20), ss(280), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Yakuza VIP", EPLIB.Fonts.Get(5), ss(20), ss(300), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Printers
			draw.SimpleText("Accès à 2 Printers Exclusifs", EPLIB.Fonts.Get(6), ss(20), ss(340), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Diamant", EPLIB.Fonts.Get(5), ss(20), ss(370), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Titane", EPLIB.Fonts.Get(5), ss(20), ss(390), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Whitelists (au choix)
			draw.SimpleText("2 Métiers Whitelists au choix", EPLIB.Fonts.Get(6), ss(20), ss(430), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Agent Secret VIP", EPLIB.Fonts.Get(5), ss(20), ss(460), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Bloods VIP", EPLIB.Fonts.Get(5), ss(20), ss(480), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Crips VIP", EPLIB.Fonts.Get(5), ss(20), ss(500), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Enfant Bizarre VIP", EPLIB.Fonts.Get(5), ss(20), ss(520), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Kidnappeur VIP", EPLIB.Fonts.Get(5), ss(20), ss(540), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Psychopathe VIP", EPLIB.Fonts.Get(5), ss(20), ss(560), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Tueur à Gages VIP", EPLIB.Fonts.Get(5), ss(20), ss(580), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Terroriste VIP", EPLIB.Fonts.Get(5), ss(20), ss(600), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Véhicules
			draw.SimpleText("Accès à des véhicules exclusifs", EPLIB.Fonts.Get(6), ss(20), ss(640), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("18 véhicules débloqués", EPLIB.Fonts.Get(5), ss(20), ss(670), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Armes
			draw.SimpleText("Accès à 4 armes dans le F6 (non permanentes)", EPLIB.Fonts.Get(6), ss(20), ss(710), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Flip Knife", EPLIB.Fonts.Get(5), ss(20), ss(740), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Micro Oren", EPLIB.Fonts.Get(5), ss(20), ss(760), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- M9 Bayonet Knife | Crimson Webs", EPLIB.Fonts.Get(5), ss(20), ss(780), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- WX Metasoma Evo 3 A1 en or", EPLIB.Fonts.Get(5), ss(20), ss(800), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Props
			draw.SimpleText("Accès à un nombre de props supplémentaire", EPLIB.Fonts.Get(6), ss(20), ss(840), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- 30 Props au total soit 10 de plus", EPLIB.Fonts.Get(5), ss(20), ss(870), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

		end,
		price = function(ply)
			return getVIPPrice(ply, 5)
		end,
		owned = function(ply)
			return ply:GetNWInt("VIPRank", 0) >= 5
		end,
		onClick = function()
			buyVIP(5)
		end
	},
	[6] = {
		title = "VIP Premium",
		color = Color(255, 214, 100),
		mat = "vippremium",
		description = "Le Pack enter de gamme !",
		frameInfo = function(self, w, h)
			draw.RoundedBox(6, ss(512), ss(10), ss(364), ss(400), Color(66,66,66))
			surface.SetDrawColor(color_white)
			LYGLIB.DrawMaterial("vippremium.png", ss(512), ss(10), ss(364), ss(400))

			draw.SimpleText("VIP Premium", EPLIB.Fonts.Get(18), ss(24), ss(38), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Contient", EPLIB.Fonts.Get(8), ss(20), ss(110), Color(196,196,196), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Argent
			surface.SetDrawColor(color_white)
			LYGLIB.DrawMaterial("money1.png", ss(20), ss(140), ss(25), ss(25))
			draw.SimpleText("4.000.000 €", EPLIB.Fonts.Get(6), ss(50), ss(150), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Gangs VIP
			draw.SimpleText("Accès aux gangs VIPs", EPLIB.Fonts.Get(6), ss(20), ss(190), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Braqueur VIP", EPLIB.Fonts.Get(5), ss(20), ss(220), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Cartel VIP", EPLIB.Fonts.Get(5), ss(20), ss(240), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Gangster VIP", EPLIB.Fonts.Get(5), ss(20), ss(260), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Mafieux VIP", EPLIB.Fonts.Get(5), ss(20), ss(280), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Yakuza VIP", EPLIB.Fonts.Get(5), ss(20), ss(300), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Printers
			draw.SimpleText("Accès à 3 Printers Exclusifs", EPLIB.Fonts.Get(6), ss(20), ss(340), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Diamant", EPLIB.Fonts.Get(5), ss(20), ss(370), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Titane", EPLIB.Fonts.Get(5), ss(20), ss(390), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Améthyste", EPLIB.Fonts.Get(5), ss(20), ss(410), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Whitelists (4 au choix)
			draw.SimpleText("4 Métiers Whitelists au choix", EPLIB.Fonts.Get(6), ss(20), ss(450), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Agent Secret VIP", EPLIB.Fonts.Get(5), ss(20), ss(480), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Bloods VIP", EPLIB.Fonts.Get(5), ss(20), ss(500), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Crips VIP", EPLIB.Fonts.Get(5), ss(20), ss(520), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Enfant Bizarre VIP", EPLIB.Fonts.Get(5), ss(20), ss(540), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Kidnappeur VIP", EPLIB.Fonts.Get(5), ss(20), ss(560), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Psychopathe VIP", EPLIB.Fonts.Get(5), ss(20), ss(580), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Tueur à Gages VIP", EPLIB.Fonts.Get(5), ss(20), ss(600), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Terroriste VIP", EPLIB.Fonts.Get(5), ss(20), ss(620), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Véhicules
			draw.SimpleText("Accès à des véhicules exclusifs", EPLIB.Fonts.Get(6), ss(20), ss(660), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("21 véhicules débloqués", EPLIB.Fonts.Get(5), ss(20), ss(690), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Armes
			draw.SimpleText("Accès à 7 armes dans le F6 (non permanentes)", EPLIB.Fonts.Get(6), ss(20), ss(730), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Flip Knife", EPLIB.Fonts.Get(5), ss(20), ss(760), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Micro Oren", EPLIB.Fonts.Get(5), ss(20), ss(780), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- M9 Bayonet Knife | Crimson Webs", EPLIB.Fonts.Get(5), ss(20), ss(800), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- WX Metasoma Evo 3 A1 en or", EPLIB.Fonts.Get(5), ss(20), ss(820), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Bowie Knife | Bright Water", EPLIB.Fonts.Get(5), ss(20), ss(840), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Westerner 1887 en or", EPLIB.Fonts.Get(5), ss(20), ss(860), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- M249 LMG", EPLIB.Fonts.Get(5), ss(20), ss(880), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Props
			draw.SimpleText("Accès à un nombre de props supplémentaire", EPLIB.Fonts.Get(6), ss(20), ss(920), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- 35 Props au total soit 15 de plus", EPLIB.Fonts.Get(5), ss(20), ss(950), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end,

		price = function(ply)
			return getVIPPrice(ply, 6)
		end,
		owned = function(ply)
			return ply:GetNWInt("VIPRank", 0) >= 6
		end,
		onClick = function()
			buyVIP(6)
		end
	},
	[7] = {
		title = "VIP Platinium",
		color = Color(249, 198, 70),
		mat = "vipplat",
		description = "Un pack haut de gamme !",
		frameInfo = function(self, w, h)
			draw.RoundedBox(6, ss(512), ss(10), ss(364), ss(400), Color(66,66,66))
			surface.SetDrawColor(color_white)
			LYGLIB.DrawMaterial("vipplat.png", ss(512), ss(10), ss(364), ss(400))

			draw.SimpleText("VIP Platinium", EPLIB.Fonts.Get(18), ss(24), ss(38), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Contient", EPLIB.Fonts.Get(8), ss(20), ss(110), Color(196,196,196), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Argent
			surface.SetDrawColor(color_white)
			LYGLIB.DrawMaterial("money1.png", ss(20), ss(140), ss(25), ss(25))
			draw.SimpleText("6.000.000 €", EPLIB.Fonts.Get(6), ss(50), ss(150), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Gangs VIP
			draw.SimpleText("Accès aux gangs VIPs", EPLIB.Fonts.Get(6), ss(20), ss(190), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Braqueur VIP", EPLIB.Fonts.Get(5), ss(20), ss(220), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Cartel VIP", EPLIB.Fonts.Get(5), ss(20), ss(240), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Gangster VIP", EPLIB.Fonts.Get(5), ss(20), ss(260), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Mafieux VIP", EPLIB.Fonts.Get(5), ss(20), ss(280), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Yakuza VIP", EPLIB.Fonts.Get(5), ss(20), ss(300), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Printers
			draw.SimpleText("Accès à 4 Printers Exclusifs", EPLIB.Fonts.Get(6), ss(20), ss(340), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Diamant", EPLIB.Fonts.Get(5), ss(20), ss(370), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Titane", EPLIB.Fonts.Get(5), ss(20), ss(390), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Améthyste", EPLIB.Fonts.Get(5), ss(20), ss(410), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Émeraude", EPLIB.Fonts.Get(5), ss(20), ss(430), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Whitelists (tous débloqués)
			draw.SimpleText("8 Métiers Whitelists", EPLIB.Fonts.Get(6), ss(20), ss(470), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Agent Secret VIP", EPLIB.Fonts.Get(5), ss(20), ss(500), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Bloods VIP", EPLIB.Fonts.Get(5), ss(20), ss(520), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Crips VIP", EPLIB.Fonts.Get(5), ss(20), ss(540), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Enfant Bizarre VIP", EPLIB.Fonts.Get(5), ss(20), ss(560), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Kidnappeur VIP", EPLIB.Fonts.Get(5), ss(20), ss(580), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Psychopathe VIP", EPLIB.Fonts.Get(5), ss(20), ss(600), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Tueur à Gages VIP", EPLIB.Fonts.Get(5), ss(20), ss(620), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Terroriste VIP", EPLIB.Fonts.Get(5), ss(20), ss(640), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Véhicules
			draw.SimpleText("Accès à des véhicules exclusifs", EPLIB.Fonts.Get(6), ss(20), ss(680), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("28 véhicules débloqués", EPLIB.Fonts.Get(5), ss(20), ss(710), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Armes
			draw.SimpleText("Accès à 11 armes dans le F6 (non permanentes)", EPLIB.Fonts.Get(6), ss(20), ss(750), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Flip Knife", EPLIB.Fonts.Get(5), ss(20), ss(780), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Micro Oren", EPLIB.Fonts.Get(5), ss(20), ss(800), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- M9 Bayonet Knife | Crimson Webs", EPLIB.Fonts.Get(5), ss(20), ss(820), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- WX Metasoma Evo 3 A1 en or", EPLIB.Fonts.Get(5), ss(20), ss(840), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Bowie knife | Bright Water", EPLIB.Fonts.Get(5), ss(20), ss(860), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Westerner 1887 en or", EPLIB.Fonts.Get(5), ss(20), ss(880), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- M249 LMG", EPLIB.Fonts.Get(5), ss(20), ss(900), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- M9 Bayonet Knife | Marble Fade", EPLIB.Fonts.Get(5), ss(20), ss(920), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Panthère SNR6 K.I.W.I.", EPLIB.Fonts.Get(5), ss(20), ss(940), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- FY Alfa Absolute", EPLIB.Fonts.Get(5), ss(20), ss(960), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Striker 12", EPLIB.Fonts.Get(5), ss(20), ss(980), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Props
			draw.SimpleText("Accès à un nombre de props supplémentaire", EPLIB.Fonts.Get(6), ss(20), ss(1020), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- 40 Props au total soit 20 de plus", EPLIB.Fonts.Get(5), ss(20), ss(1050), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end,

		price = function(ply)
			return getVIPPrice(ply, 7)
		end,
		owned = function(ply)
			return ply:GetNWInt("VIPRank", 0) >= 7
		end,
		onClick = function()
			buyVIP(7)
		end
	},
	[8] = {
		title = "VIP Diamant",
		color = Color(93, 173, 236),
		mat = "vipdiams",
		description = "Le summum du privilège !",
		frameInfo = function(self, w, h)
			draw.RoundedBox(6, ss(512), ss(10), ss(364), ss(400), Color(66,66,66))
			surface.SetDrawColor(color_white)
			LYGLIB.DrawMaterial("vipdiams.png", ss(512), ss(10), ss(364), ss(400))

			draw.SimpleText("VIP Diamant", EPLIB.Fonts.Get(18), ss(24), ss(38), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Contient", EPLIB.Fonts.Get(8), ss(20), ss(110), Color(196,196,196), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Argent
			surface.SetDrawColor(color_white)
			LYGLIB.DrawMaterial("money1.png", ss(20), ss(140), ss(25), ss(25))
			draw.SimpleText("10.000.000 €", EPLIB.Fonts.Get(6), ss(50), ss(150), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Gangs VIP
			draw.SimpleText("Accès aux gangs VIPs", EPLIB.Fonts.Get(6), ss(20), ss(190), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Braqueur VIP", EPLIB.Fonts.Get(5), ss(20), ss(220), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Cartel VIP", EPLIB.Fonts.Get(5), ss(20), ss(240), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Gangster VIP", EPLIB.Fonts.Get(5), ss(20), ss(260), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Mafieux VIP", EPLIB.Fonts.Get(5), ss(20), ss(280), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Yakuza VIP", EPLIB.Fonts.Get(5), ss(20), ss(300), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Printers
			draw.SimpleText("Accès à 5 Printers Exclusifs", EPLIB.Fonts.Get(6), ss(20), ss(340), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Diamant", EPLIB.Fonts.Get(5), ss(20), ss(370), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Titane", EPLIB.Fonts.Get(5), ss(20), ss(390), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Améthyste", EPLIB.Fonts.Get(5), ss(20), ss(410), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Émeraude", EPLIB.Fonts.Get(5), ss(20), ss(430), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Saphyr", EPLIB.Fonts.Get(5), ss(20), ss(450), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Whitelists (tous débloqués)
			draw.SimpleText("8 Métiers Whitelists", EPLIB.Fonts.Get(6), ss(20), ss(490), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Agent Secret VIP", EPLIB.Fonts.Get(5), ss(20), ss(520), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Bloods VIP", EPLIB.Fonts.Get(5), ss(20), ss(540), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Crips VIP", EPLIB.Fonts.Get(5), ss(20), ss(560), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Enfant Bizarre VIP", EPLIB.Fonts.Get(5), ss(20), ss(580), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Kidnappeur VIP", EPLIB.Fonts.Get(5), ss(20), ss(600), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Psychopathe VIP", EPLIB.Fonts.Get(5), ss(20), ss(620), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Tueur à Gages VIP", EPLIB.Fonts.Get(5), ss(20), ss(640), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Terroriste VIP", EPLIB.Fonts.Get(5), ss(20), ss(660), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Véhicules
			draw.SimpleText("Accès à des véhicules exclusifs", EPLIB.Fonts.Get(6), ss(20), ss(700), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("29 véhicules débloqués", EPLIB.Fonts.Get(5), ss(20), ss(730), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Armes
			draw.SimpleText("Accès à 14 armes dans le F6 (non permanentes)", EPLIB.Fonts.Get(6), ss(20), ss(770), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Flip Knife", EPLIB.Fonts.Get(5), ss(20), ss(800), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Micro Oren", EPLIB.Fonts.Get(5), ss(20), ss(820), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- M9 Bayonet Knife | Crimson Webs", EPLIB.Fonts.Get(5), ss(20), ss(840), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- WX Metasoma Evo 3 A1 en or", EPLIB.Fonts.Get(5), ss(20), ss(860), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Bowie knife | Bright Water", EPLIB.Fonts.Get(5), ss(20), ss(880), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Westerner 1887 en or", EPLIB.Fonts.Get(5), ss(20), ss(900), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- M249 LMG", EPLIB.Fonts.Get(5), ss(20), ss(920), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- M9 Bayonet Knife | Marble Fade", EPLIB.Fonts.Get(5), ss(20), ss(940), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Panthère SNR6 K.I.W.I.", EPLIB.Fonts.Get(5), ss(20), ss(960), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- FY Alfa Absolute", EPLIB.Fonts.Get(5), ss(20), ss(980), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Striker 12", EPLIB.Fonts.Get(5), ss(20), ss(1000), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Butterfly Knife | Ultraviolet", EPLIB.Fonts.Get(5), ss(20), ss(1020), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Barret M98B", EPLIB.Fonts.Get(5), ss(20), ss(1040), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- AR-GAR", EPLIB.Fonts.Get(5), ss(20), ss(1060), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Props
			draw.SimpleText("Accès à un nombre de props supplémentaire", EPLIB.Fonts.Get(6), ss(20), ss(1100), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- 45 Props au total soit 25 de plus", EPLIB.Fonts.Get(5), ss(20), ss(1130), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end,
		price = function(ply)
			return getVIPPrice(ply, 8)
		end,
		owned = function(ply)
			return ply:GetNWInt("VIPRank", 0) >= 8
		end,
		onClick = function()
			buyVIP(8)
		end
	}
}

-- ABONNEMENTS
LYGShop.config.shop.subs = {
	["builder"] = {
		title = "Builder",
		color = Color(204, 128, 36),
		model = "models/s_prop/gen/furni/brick/brick.mdl",
		frameInfo = function(self, w, h)
			draw.RoundedBox(6, ss(512), ss(10), ss(364), ss(400), Color(66,66,66))
			surface.SetDrawColor(color_white)
			LYGLIB.DrawMaterial("builder.png", ss(512), ss(10), ss(364), ss(400))

			draw.SimpleText("Builder", EPLIB.Fonts.Get(18), ss(24), ss(38), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Contient", EPLIB.Fonts.Get(8), ss(20), ss(110), Color(196,196,196), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Avantages Builder
			draw.SimpleText("Accès à plus de props", EPLIB.Fonts.Get(6), ss(20), ss(140), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("+ 25 Props supplémentaires", EPLIB.Fonts.Get(5), ss(20), ss(170), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Constructions améliorées", EPLIB.Fonts.Get(5), ss(20), ss(190), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end,
		description = "+ de props.",
		price = "5 € / mois",
		onClick = function() gui.OpenURL("https://tebex.liveyourgame.fr/package/7053937") end
	},
	["builder_plus"] = {
		title = "Builder +",
		color = Color(104, 240, 160),
		model = "models/s_prop/gen/furni/brick/brick.mdl",
		frameInfo = function(self, w, h)
			draw.RoundedBox(6, ss(512), ss(10), ss(364), ss(400), Color(66,66,66))
			surface.SetDrawColor(color_white)
			LYGLIB.DrawMaterial("builderplus.png", ss(512), ss(10), ss(364), ss(400))

			draw.SimpleText("Builder +", EPLIB.Fonts.Get(18), ss(24), ss(38), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Contient", EPLIB.Fonts.Get(8), ss(20), ss(110), Color(196,196,196), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Avantages Builder +
			draw.SimpleText("Accès à plus de props", EPLIB.Fonts.Get(6), ss(20), ss(140), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("+ 50 Props supplémentaires", EPLIB.Fonts.Get(5), ss(20), ss(170), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Duplique tes constructions ", EPLIB.Fonts.Get(6), ss(20), ss(200), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Sauvegarde et charge tes builds ", EPLIB.Fonts.Get(5), ss(20), ss(230), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Constructions avancées", EPLIB.Fonts.Get(5), ss(20), ss(250), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end,
		description = "+ de props et dulique t'es construction.",
		price = "8 € / mois",
		onClick = function() gui.OpenURL("https://tebex.liveyourgame.fr/package/7053946") end

	},
	["fastpass"] = {
		title = "FastPass",
		color = Color(207, 207, 207),
		model = "models/s_prop/beach/furni/cutout_palm/palm_screen.mdl",
		frameInfo = function(self, w, h)
			draw.RoundedBox(6, ss(512), ss(10), ss(364), ss(400), Color(66,66,66))
			surface.SetDrawColor(color_white)
			LYGLIB.DrawMaterial("fastpass.png", ss(512), ss(10), ss(364), ss(400))

			draw.SimpleText("FastPass", EPLIB.Fonts.Get(18), ss(24), ss(38), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Contient", EPLIB.Fonts.Get(8), ss(20), ss(110), Color(196,196,196), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Avantages FastPass
			draw.SimpleText("Skip la file d'attente", EPLIB.Fonts.Get(6), ss(20), ss(140), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Connexion prioritaire", EPLIB.Fonts.Get(5), ss(20), ss(170), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Accès immédiat au serveur", EPLIB.Fonts.Get(5), ss(20), ss(190), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end,
		description = "Skip la file d'attente.",
		price = "5 € / mois",
		onClick = function() gui.OpenURL("https://tebex.liveyourgame.fr/package/6652904") end
	}
}

-- VOITURES
LYGShop.config.shop.cars = {
	["bmw_m4_cls"] = {
		title = "BMW M4 CLS",
		color = Color(255, 2, 2),
		model = "models/rwcars/m4csl.mdl",
		description = "Conduisez une vraie bête",
		price = 2000,
		vhid = 282,
		onClick = function()
			buyCar("bmw_m4_cls")
		end
	},
	["lamborghini_urus"] = {
		title = "Lamborghini Urus",
		color = Color(255, 238, 2),
		model = "models/azok30/lamborghini_urus.mdl",
		description = "Mélange entre luxe et sport",
		price = 2000,
		vhid = 233,
		onClick = function()
			buyCar("lamborghini_urus")
		end
	},
	["lamborghini_centen"] = {
		title = "Lamborghini Centenario",
		color = Color(0, 132, 255),
		model = "models/crsk_autos/lamborghini/centenario.mdl",
		description = "Regarde dans le rétro",
		price = 2000,
		vhid = 234,
		onClick = function()
			buyCar("lamborghini_centen")
		end
	}
}

-- PACKS
LYGShop.config.shop.packs = {
	["pack_argent_1"] = {
		title = "Pack Argent 10M",
		color = Color(199, 111, 20),
		mat = "money1",
		description = "Un coup de pouce financier",
		frameInfo = function(self, w, h)
			draw.RoundedBox(6, ss(512), ss(10), ss(364), ss(400), Color(66,66,66))
			surface.SetDrawColor(color_white)
			LYGLIB.DrawMaterial("money1.png", ss(512), ss(10), ss(364), ss(400))

			draw.SimpleText("Pack Argent I", EPLIB.Fonts.Get(18), ss(24), ss(38), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Contient", EPLIB.Fonts.Get(8), ss(20), ss(110), Color(196,196,196), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Argent
			surface.SetDrawColor(color_white)
			LYGLIB.DrawMaterial("money1.png", ss(20), ss(140), ss(25), ss(25))
			draw.SimpleText("10 000 000 €", EPLIB.Fonts.Get(6), ss(50), ss(150), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end,

		price = 1000,
		onClick = function()
			buyPack("pack_argent_1")
		end,
		func = function(ply)
			ply:addMoney(10000000)
		end
	},
	["pack_argent_2"] = {
		title = "Pack Argent 20M",
		color = Color(199, 111, 20),
		mat = "money2",
		description = "Une cuillère en argent",
		frameInfo = function(self, w, h)
			draw.RoundedBox(6, ss(512), ss(10), ss(364), ss(400), Color(66,66,66))
			surface.SetDrawColor(color_white)
			LYGLIB.DrawMaterial("money2.png", ss(512), ss(10), ss(364), ss(400))

			draw.SimpleText("Pack Argent II", EPLIB.Fonts.Get(18), ss(24), ss(38), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Contient", EPLIB.Fonts.Get(8), ss(20), ss(110), Color(196,196,196), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Argent
			surface.SetDrawColor(color_white)
			LYGLIB.DrawMaterial("money1.png", ss(20), ss(140), ss(25), ss(25))
			draw.SimpleText("20 000 000 €", EPLIB.Fonts.Get(6), ss(50), ss(150), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end,

		price = 1900,
		onClick = function()
			buyPack("pack_argent_2")
		end,
		func = function(ply)
			ply:addMoney(20000000)
		end
	},
	["pack_crime"] = {
		title = "Pack Crime",
		color = Color(199, 111, 20),
		mat = "lockpick",
		description = "Pack pour les criminels en herbe",
		frameInfo = function(self, w, h)
			draw.RoundedBox(6, ss(512), ss(10), ss(364), ss(400), Color(66,66,66))
			surface.SetDrawColor(color_white)
			LYGLIB.DrawMaterial("lockpick.png", ss(512), ss(10), ss(364), ss(400))

			draw.SimpleText("Pack Crime", EPLIB.Fonts.Get(18), ss(24), ss(38), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Contient", EPLIB.Fonts.Get(8), ss(20), ss(110), Color(196,196,196), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			-- Outils criminels
			draw.SimpleText("Outils de crime permanents à chaque spawn:", EPLIB.Fonts.Get(6), ss(20), ss(190), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Serflex", EPLIB.Fonts.Get(5), ss(20), ss(220), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Lockpick", EPLIB.Fonts.Get(5), ss(20), ss(240), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("- Keypad Cracker", EPLIB.Fonts.Get(5), ss(20), ss(260), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end,

		price = 1800,
		onClick = function()
			buyPack("pack_crime")
		end,
		func = function(ply)
			-- ply:addMoney(10000000)
		end
	},
	["pack_builderplus6m"] = {
		title = "Pack Builder+ 6Mois",
		color = Color(104, 240, 160),
		mat = "builder-plus",
		description = "Pack pour les constructeurs en herbe",
		frameInfo = function(self, w, h)
			draw.RoundedBox(6, ss(512), ss(10), ss(364), ss(400), Color(66,66,66))
			surface.SetDrawColor(color_white)
			LYGLIB.DrawMaterial("builder-plus.png", ss(512), ss(10), ss(364), ss(400))

			draw.SimpleText("Builder +", EPLIB.Fonts.Get(18), ss(24), ss(38), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Contient", EPLIB.Fonts.Get(8), ss(20), ss(110), Color(196,196,196), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			-- Avantages Builder +
			draw.SimpleText("Accès à plus de props", EPLIB.Fonts.Get(6), ss(20), ss(140), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("+ 50 Props supplémentaires", EPLIB.Fonts.Get(5), ss(20), ss(170), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Duplique tes constructions ", EPLIB.Fonts.Get(6), ss(20), ss(200), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Sauvegarde et charge tes builds ", EPLIB.Fonts.Get(5), ss(20), ss(230), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText("Constructions avancées", EPLIB.Fonts.Get(5), ss(20), ss(250), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end,

		price = 4700,
		onClick = function()
			buyPack("pack_builderplus6m")
		end,
		func = function(ply)
			RunConsoleCommand("infra_sub", "builder_plus", ply:SteamID64(), "6")
		end,
	},	

}


LYGShop.config.shop.promo = {
	title = "Pack Familles",
	color = Color(199, 111, 20),
	mat = "bgpackstart.png",
	description = "Commencer votre aventure RP en famille !",
	frameInfo = function(self, w, h)
		draw.SimpleText("Prendre contact avec Evan Pole sur discord ou https://discord.gg/nZEKGe3HXZ", EPLIB.Fonts.Get(6), ss(24), ss(38), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		-- draw.SimpleText("Contient", EPLIB.Fonts.Get(8), ss(20), ss(110), Color(196,196,196), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

		-- -- VIP+
		-- draw.SimpleText("VIP+ inclus", EPLIB.Fonts.Get(6), ss(20), ss(140), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

		-- -- Argent
		-- surface.SetDrawColor(color_white)
		-- LYGLIB.DrawMaterial("money1.png", ss(20), ss(170), ss(25), ss(25))
		-- draw.SimpleText("5 000 000 €", EPLIB.Fonts.Get(6), ss(50), ss(180), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

		-- -- Voiture
		-- draw.SimpleText("Véhicule exclusif inclus", EPLIB.Fonts.Get(6), ss(20), ss(220), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

		-- surface.SetDrawColor(color_white)
		-- LYGLIB.DrawMaterial("packvoiture.png", ss(20), ss(280), ss(800), ss(450))
	end,
	oldprice = 15000,
	price = 14000,
	onClick = function()
	end,
	func = function(ply)
	end
}
-- BOXES SHOP
local function registerBoxPacks(boxKey, opts)
	LYGShop.config.shop = LYGShop.config.shop or {}
	LYGShop.config.shop.boxes = LYGShop.config.shop.boxes or {}
	LYGShop.config.shop.boxesOrder = LYGShop.config.shop.boxesOrder or {}

	local base = LYGShop.config.boxes[boxKey]
	if not base then return end

	local packs = {
		-- { suffix = "_1",  amount = 1,  price = base.price },
		{ suffix = "_3",  amount = 3,  price = base.price * 3},
		{ suffix = "_7",  amount = 7,  price = base.price * 7 * 0.9 },
	}

	for _, pack in ipairs(packs) do
		local id = boxKey .. pack.suffix

		LYGShop.config.shop.boxes[id] = {
			title = base.name .. " x" .. pack.amount,
			color = base.color,
			model = base.model,
			description = base.description or "",
			price = pack.price,
			amount = pack.amount,
			camo = base.camo or false,
			boxid = boxKey,
			onClick = function()
				buyBox(id)
			end
		}

		local exists = false
		for _, v in ipairs(LYGShop.config.shop.boxesOrder) do
			if v == id then
				exists = true
				break
			end
		end
		if not exists then
			table.insert(LYGShop.config.shop.boxesOrder, id)
		end
	end
end


-- registerBoxPacks("box_camo_ghillie")
registerBoxPacks("box_boss")
registerBoxPacks("box_dance_pelican")
registerBoxPacks("box_rhino")
-- registerBoxPacks("box_smith")
registerBoxPacks("box_spring")
