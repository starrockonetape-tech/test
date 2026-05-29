--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_medic/lua/lyg_medic/client/cl_deathpov.lua
	trace: addons/lyg_medic/lua/autorun/loader_ep_lyg_medic.lua:8: in function 'ClientFile'
	addons/lyg_medic/lua/autorun/loader_ep_lyg_medic.lua:34: in main chunk
]]

local deathPov
local deathCardData = nil
local deathStartTime = 0
local deathCardHtml = nil

local function CreateDeathCardGif(parent, url, w, h)
	local html = vgui.Create("DHTML", parent)
	html:SetSize(w, h)
	html:SetHTML([[
		<html>
		<head>
			<style>
				* { margin: 0; padding: 0; overflow: hidden; }
				body { 
					background: #2a2a2a;
					border-radius: 6px;
					width: 100%;
					height: 100%;
				}
				img { 
					width: 100%;
					height: 100%;
					object-fit: cover;
					border-radius: 6px;
				}
			</style>
		</head>
		<body>
			<img src="]] .. url .. [[" />
		</body>
		</html>
	]])
	return html
end

net.Receive("LYGSAMUDeathPov", function()
	local killerSteamID = LocalPlayer():GetEPLibNWVar("LastKiller", "")
	local killer = killerSteamID ~= "" and player.GetBySteamID64(killerSteamID) or nil

	if IsValid(killer) then
		local cardID = killer:GetEPLibNWVar("deathcard", "")
		if cardID ~= "" and LYGShop and LYGShop.config and LYGShop.config.items then
			local item = LYGShop.config.items[cardID]
			if item then
				deathCardData = {
					id = cardID,
					name = item.name,
					gif = item.gif,
					rarity = item.rarity
				}
			else
				deathCardData = nil
			end
		else
			deathCardData = nil
		end
	else
		deathCardData = nil
	end

	if IsValid(deathPov) then
		deathPov:Close()
	else
		deathPov = vgui.Create("DFrame")
		local death_time = 60
		deathStartTime = RealTime()

		deathPov:SetSize(ScrW(), ScrH())
		deathPov:SetPos(0, 0)
		deathPov:SetTitle("") 
		deathPov:ShowCloseButton(false) 
		deathPov:SetDraggable(false)

		local cardW, cardH = ss(400), ss(100)
		local cardX = ScrW() / 2 - cardW / 2
		local cardY = ScrH() - ss(180)
		local cardOverlay = nil

		deathPov.Paint = function(self, w, h)
			local elapsed = RealTime() - deathStartTime
			local remaining = math.ceil(death_time - elapsed)
			local fadeIn = math.Clamp(elapsed * 2, 0, 1)
			local pulse = math.abs(math.sin(RealTime() * 2)) * 0.3 + 0.7

			draw.RoundedBox(0, 0, 0, w, h, Color(0, 0, 0, 200 * fadeIn))

			local iconSize = ss(100)
			local iconY = h / 2 - ss(160)
			local iconPulse = 1 + math.sin(RealTime() * 3) * 0.05
			local pulseSize = iconSize * iconPulse
			local pulseX = w / 2 - pulseSize / 2
			local pulseY = iconY - (pulseSize - iconSize) / 2

			surface.SetDrawColor(255, 255, 255, 255 * fadeIn)
			LYGLIB.DrawMaterial("skull-sharp.png", pulseX, pulseY, pulseSize, pulseSize)

			local glowSize = pulseSize + ss(40)
			local glowAlpha = 50 * pulse * fadeIn
			surface.SetDrawColor(255, 0, 0, glowAlpha)
			LYGLIB.DrawMaterial("skull-sharp.png", w / 2 - glowSize / 2, iconY - ss(20), glowSize, glowSize)

			local textAlpha = 255 * fadeIn
			draw.SimpleText("VOUS ÊTES MORT", EPLIB.Fonts.Get(18), w / 2, h / 2, Color(200, 0, 0, textAlpha), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

			local barWidth = ss(400)
			local barHeight = ss(8)
			local barX = w / 2 - barWidth / 2
			local barY = h / 2 + ss(60)
			local progress = math.Clamp(1 - (remaining / death_time), 0, 1)

			draw.RoundedBox(ss(4), barX, barY, barWidth, barHeight, Color(40, 40, 40, 200 * fadeIn))
			draw.RoundedBox(ss(4), barX, barY, barWidth * progress, barHeight, Color(200, 0, 0, 255 * fadeIn))

			draw.SimpleText("Respawn dans " .. remaining .. "s", EPLIB.Fonts.Get(8, "Gotham Bold", true), w / 2, barY + ss(30), Color(180, 180, 180, textAlpha), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

			local tipY = h - ss(50)
			local tips = {
				"Attendez les secours ou patientez...",
				"Un médecin peut vous réanimer",
				"Restez calme, l'aide arrive"
			}
			local tipIndex = math.floor(RealTime() / 5) % #tips + 1
			draw.SimpleText(tips[tipIndex], EPLIB.Fonts.Get(5, "Gotham Bold", true), w / 2, tipY, Color(120, 120, 120, 180 * fadeIn), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end

		timer.Simple(0.2, function()
			if IsValid(deathPov) and deathCardData and deathCardData.gif then
				deathCardHtml = CreateDeathCardGif(deathPov, deathCardData.gif, cardW, cardH)
				deathCardHtml:SetPos(cardX, cardY)
				deathCardHtml:SetZPos(10)

				cardOverlay = vgui.Create("DPanel", deathPov)
				cardOverlay:SetSize(cardW, cardH)
				cardOverlay:SetPos(cardX, cardY)
				cardOverlay:SetZPos(20)
				cardOverlay.Paint = function(self, w, h)
					draw.RoundedBox(6, 0, 0, w, h, Color(0, 0, 0, 100))

					local killerSteamID = LocalPlayer():GetEPLibNWVar("LastKiller", "")
					local killer = killerSteamID ~= "" and player.GetBySteamID64(killerSteamID) or nil
					local killerName = IsValid(killer) and killer:Nick() or "Inconnu"
					local killerSteamID64 = IsValid(killer) and killer:SteamID64() or "00000000000000000"

					local iconSize = ss(50)
					local iconY = h / 2 - iconSize / 2
					draw.RoundedBox(iconSize / 2, ss(10), iconY, iconSize, iconSize, Color(100, 100, 100, 200))
					draw.SimpleText("?", EPLIB.Fonts.Get(10, "Gotham Bold", true), ss(10) + iconSize / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

					draw.SimpleText(killerName, EPLIB.Fonts.Get(7, "Gotham Bold", true), ss(70), h / 2 - ss(10), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

					local weapon = IsValid(killer) and IsValid(killer:GetActiveWeapon()) and killer:GetActiveWeapon():GetPrintName() or "Unknown"
					draw.SimpleText(weapon, EPLIB.Fonts.Get(4, "Gotham Bold", true), w - ss(10), h / 2 - ss(10), Color(200, 200, 200), TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)

					draw.SimpleText(killerSteamID64, EPLIB.Fonts.Get(3.5, "Gotham Bold", true), ss(70), h / 2 + ss(10), Color(150, 150, 150), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
				end
			end
		end)

		deathPov:MakePopup()
	end
	timer.Simple(60, function()
		if IsValid(deathPov) then
			deathPov:Close()
		end
		if IsValid(deathCardHtml) then
			deathCardHtml:Remove()
		end
		deathCardData = nil
	end)
end)
