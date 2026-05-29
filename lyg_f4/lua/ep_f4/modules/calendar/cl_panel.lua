--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_f4/lua/ep_f4/modules/calendar/cl_panel.lua
	trace: addons/lyg_f4/lua/autorun/load_ep_f4___.lua:7: in function 'ClientFile'
	addons/lyg_f4/lua/autorun/load_ep_f4___.lua:38: in function 'v'
	lua/includes/modules/hook.lua:102: in function 'Run'
	addons/lyg_load/lua/lyg_load/client/cl_load.lua:464: in function 'func'
	lua/includes/extensions/net.lua:34: in function <lua/includes/extensions/net.lua:19>
]]


---------------------
-- MAterials
---------------------

EPLIB.Materials.Set("GiftPatern", "epf4/patern/gift.png")
EPLIB.Materials.Set("CalendarBG", "epf4/img/calendarbg.png")

EPLIB.Materials.Set("Gift1", "epf4/icons/gift/gift1.png")
EPLIB.Materials.Set("Gift2", "epf4/icons/gift/gift2.png")
EPLIB.Materials.Set("Gift3", "epf4/icons/gift/gift3.png")
EPLIB.Materials.Set("Gift4", "epf4/icons/gift/gift4.png")
EPLIB.Materials.Set("Gift5", "epf4/icons/gift/gift5.png")
EPLIB.Materials.Set("Gift6", "epf4/icons/gift/gift6.png")


EPLIB.Materials.Set("GiftOpen", "epf4/icons/gift/giftopen.png")
EPLIB.Materials.Set("GiftOpenG", "epf4/icons/gift/giftopengrey.png")

function EPF4.FrameCalendar(calendar)
	return function(parent)
		local contentArea = vgui.Create("DPanel", parent)
		contentArea:Dock(FILL)
		contentArea.Paint = function(self, w, h)
			EPLIB.UI.drawRoundedMaterial(ss(15), ss(55), ss(875), ss(550), ss(4), EPLIB.Materials.Get("CalendarBG"), color_white, ss(875), ss(550))

			draw.RoundedBox(ss(6), ss(300), ss(70), ss(280), ss(40), Color(29, 29, 29, 154))
			draw.SimpleText("Calendrier de Noël", EPLIB.Fonts.Get(10, "Gotham Bold", true), ss(437), ss(90), color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end

		local calendarPanel = vgui.Create("DPanel", contentArea)
		calendarPanel:SetSize(ss(580), ss(480))
		calendarPanel:SetPos(ss(150), ss(120))
		calendarPanel.Paint = function(self, w, h)
		end
		local caseSize = ss(80)
		local padding = ss(18)
		local columns = 6

		local currentDate = os.date("*t")
		local currentDay = currentDate.day
		local currentMonth = currentDate.month

		for i = 0, 23 do
			local row = math.floor(i / columns)
			local col = i % columns
			local rand = math.random(1, 6)
			local button = vgui.Create("DButton", calendarPanel)
			button:SetSize(caseSize, caseSize)
			button:SetPos(col * (caseSize + padding), row * (caseSize + padding))
			button:SetText("")
			button:SetFont(EPLIB.Fonts.Get(8, "Gotham Bold", true))
			button:SetTextColor(color_white)

			button.opened = table.HasValue(calendar, i + 1)
			button.Paint = function(self, w, h)
				if self.opened then
					draw.RoundedBox(ss(6), 0, 0, w, h, Color(0, 0, 0, 166))
					surface.SetMaterial(EPLIB.Materials.Get("GiftOpenG"))
					surface.SetDrawColor(255, 255, 255, 255)
					surface.DrawTexturedRect(0, 0, w, h)
				else
					draw.RoundedBox(ss(6), 0, 0, w, h, Color(0, 0, 0, 166))
					surface.SetMaterial(EPLIB.Materials.Get("Gift" .. rand))
					surface.SetDrawColor(255, 255, 255, 255)
					surface.DrawTexturedRect(0, 0, w, h)
					draw.SimpleText(i + 1, EPLIB.Fonts.Get(10, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
				end
			end

			button.DoClick = function(self)
				if self.opened then return end
				if currentMonth == 12 and currentDay == (i + 1) then
					self.opened = true
					net.Start("EPF4:Net")
					net.WriteUInt(1, 6)
					net.WriteUInt(i + 1, 6)
					net.SendToServer()
				else
					print("Vous ne pouvez ouvrir cette case que le jour correspondant.")
				end
			end
		end
	end
end
