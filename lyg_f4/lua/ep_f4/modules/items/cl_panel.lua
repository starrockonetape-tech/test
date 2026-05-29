--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_f4/lua/ep_f4/modules/items/cl_panel.lua
	trace: addons/lyg_f4/lua/autorun/load_ep_f4___.lua:7: in function 'ClientFile'
	addons/lyg_f4/lua/autorun/load_ep_f4___.lua:36: in function 'v'
	lua/includes/modules/hook.lua:102: in function 'Run'
	addons/lyg_load/lua/lyg_load/client/cl_load.lua:464: in function 'func'
	lua/includes/extensions/net.lua:34: in function <lua/includes/extensions/net.lua:19>
]]

function EPF4.FrameItems()
	return function(parent)
		local contentArea = vgui.Create("DPanel", parent)
		contentArea:Dock(FILL)
		contentArea.Paint = function(self, w, h)
			-- draw.SimpleText("Items disponibles", EPLIB.Fonts.Get(10, "Gotham Bold", true), ss(10), ss(9), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			-- draw.SimpleText("Achetez des items adaptés à votre métier actuel !", EPLIB.Fonts.Get(6, "Gotham Bold", true), ss(10), ss(29), Color(170,170,170), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end

		local textEntry = vgui.Create("DTextEntry", contentArea)
		textEntry:SetPos(ss(600), 0)
		textEntry:SetSize(ss(230), ss(30))
		textEntry:SetText("")
		textEntry:SetFont(EPLIB.Fonts.Get(7, "Gotham Bold", true))

		textEntry.Paint = function(self, w, h)
			draw.RoundedBox(ss(6), ss(4), 0, w-ss(5), h, Color(31, 31, 31, 201))
			local text = self:GetValue()
			surface.SetFont(self:GetFont())
			local textWidth, textHeight = surface.GetTextSize(text)
			local xPos = (w - textWidth) / 2
			local yPos = (h - textHeight) / 2
			draw.SimpleText(text ~= nil and text ~= "" and text or "Rechercher ...", self:GetFont(), xPos, yPos, Color(104, 104, 104), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
		end

		local scrollPanel = vgui.Create("DScrollPanel", contentArea)
		scrollPanel:Dock(FILL)
		scrollPanel:DockMargin(0, ss(40), 0, ss(10))
		local scrollBar = scrollPanel:GetVBar()
		scrollBar.Paint = function(self, w, h) return end
		scrollBar.btnGrip.Paint = function(self, w, h) return end
		scrollBar.btnUp.Paint = function(self, w, h) return end
		scrollBar.btnDown.Paint = function(self, w, h) return end

		local gridLayout = vgui.Create("DIconLayout", scrollPanel)
		gridLayout:Dock(FILL)
		gridLayout:SetSpaceX(ss(15))
		gridLayout:SetSpaceY(ss(10))
		gridLayout:SetBorder(ss(5))
		gridLayout.Paint = function(self, w, h)
			draw.RoundedBox(ss(6), 0, 0, w, h, Color(61, 61, 61, 119))
		end

		local function UpdateItemList(filter)
			gridLayout:Clear()
			local currentJob = LocalPlayer():getDarkRPVar("job")
			local itemsForJob = {}
			local seenItems = {}
			if not DarkRPEntities or not CustomShipments then return end
			local allItems = table.Add(DarkRPEntities, CustomShipments)
			for _, entity in pairs(allItems) do
				if not entity.allowed or table.HasValue(entity.allowed, LocalPlayer():Team()) then
					if entity.name and not seenItems[entity.name] then
						seenItems[entity.name] = true
						table.insert(itemsForJob, entity)
					end
				end
			end
			for _, item in ipairs(itemsForJob) do
				if item.name and (not filter or string.find(string.lower(item.name), string.lower(filter), 1, true)) then
					local cardWidth = math.floor((ss(870) - ss(5) * 2 - ss(15) * 3) / 4)
					local itemCard = gridLayout:Add("DPanel")
					itemCard:SetSize(cardWidth, ss(250))
					itemCard.Paint = function(self, w, h)
						draw.RoundedBox(ss(6), ss(7.5), ss(7.5), w - ss(15), h - ss(15), Color(73, 73, 73))
						draw.RoundedBox(ss(6), ss(8.5), ss(8.5), w - ss(17), h - ss(17), Color(31, 31, 31, 204))
					end

					local jobModel = vgui.Create("DModelPanel", itemCard)
					jobModel:SetSize(itemCard:GetWide(), ss(150))
					jobModel:SetPos(0, ss(30))
					jobModel:SetModel(type(item.model) == "table" and item.model[1] or item.model)
					jobModel.LayoutEntity = function() end
					jobModel:SetLookAt(Vector(0, 0, 0))
					jobModel:SetCamPos(Vector(70, 70, 70))

					local titleBackground = vgui.Create("DPanel", itemCard)
					titleBackground:SetSize(itemCard:GetWide(), ss(30))
					titleBackground:SetPos(0, ss(15))
					titleBackground.Paint = function(self, w, h)
						draw.RoundedBox(ss(6), ss(12.5), 0, w - ss(25), h, Color(5, 5, 5, 199))
						draw.SimpleText(item.name, EPLIB.Fonts.Get(5.5), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
					end

					local titlePrice = vgui.Create("DPanel", itemCard)
					titlePrice:SetSize(itemCard:GetWide(), ss(30))
					titlePrice:SetPos(0, ss(160))
					titlePrice.Paint = function(self, w, h)
						draw.RoundedBox(ss(6), ss(12.5), 0, w - ss(25), h, Color(37, 37, 37, 199))
						draw.SimpleText(item.price .. " €", EPLIB.Fonts.Get(6.5), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
					end

					local buyButton = vgui.Create("DButton", itemCard)
					buyButton:SetSize(itemCard:GetWide() - ss(30), ss(40))
					buyButton:SetPos(ss(15), ss(195))
					buyButton:SetText("")
					buyButton.Paint = function(self, w, h)
						draw.RoundedBox(ss(6), 0, 0, w, h, Color(112, 112, 112))
						draw.RoundedBox(ss(6), ss(1), ss(1), w - ss(2), h - ss(2), Color(31, 31, 31, 105))
						draw.SimpleText("Acheter", EPLIB.Fonts.Get(6.5), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
					end

					buyButton.DoClick = function()
						PrintTable(item)
						if item.cmd then

							RunConsoleCommand("say", "/"..item.cmd)
						else
							RunConsoleCommand("darkrp", "buyshipment", item.name)
						end
					end
				end
			end
		end

		textEntry.OnChange = function(self)
			local text = self:GetValue()
			UpdateItemList(text)
		end

		UpdateItemList()
	end
end
