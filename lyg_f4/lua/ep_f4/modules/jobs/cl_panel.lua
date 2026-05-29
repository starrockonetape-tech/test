--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_f4/lua/ep_f4/modules/jobs/cl_panel.lua
	trace: addons/lyg_f4/lua/autorun/load_ep_f4___.lua:7: in function 'ClientFile'
	addons/lyg_f4/lua/autorun/load_ep_f4___.lua:35: in function 'v'
	lua/includes/modules/hook.lua:102: in function 'Run'
	addons/lyg_load/lua/lyg_load/client/cl_load.lua:464: in function 'func'
	lua/includes/extensions/net.lua:34: in function <lua/includes/extensions/net.lua:19>
]]

function EPF4.FrameJob()
	return function(parent)
		local contentArea = vgui.Create("DPanel", parent)
		contentArea:Dock(FILL)
		contentArea.Paint = function(self, w, h)
		end

		local textEntry = vgui.Create("DTextEntry", contentArea)
		textEntry:SetPos(ss(600), ss(0))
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
		scrollPanel:DockMargin(0, ss(55), 0, 0)
		local scrollBar = scrollPanel:GetVBar()

		scrollBar:SetWide(0)
		scrollBar.Paint = function(self, w, h) return end
		scrollBar.btnGrip.Paint = function(self, w, h) return end
		scrollBar.btnUp.Paint = function(self, w, h) return end
		scrollBar.btnDown.Paint = function(self, w, h) return end

		local categoriesContainer = vgui.Create("DPanel", scrollPanel)
		categoriesContainer:Dock(FILL)
		categoriesContainer.Paint = function(self, w, h)
			draw.RoundedBox(ss(6), 0, 0, w, h, Color(61, 61, 61, 119))
		end

		local function LoadFavorites()
			local favFile = "lyg_favorites.json"
			if file.Exists(favFile, "DATA") then
				local jsonData = file.Read(favFile, "DATA")
				return util.JSONToTable(jsonData) or {}
			end
			return {}
		end

		local function SaveFavorites(favorites)
			local favFile = "lyg_favorites.json"
			local jsonData = util.TableToJSON(favorites, true)
			file.Write(favFile, jsonData)
		end

		local function ToggleFavorite(jobName)
			local favorites = LoadFavorites()
			if favorites[jobName] then
				favorites[jobName] = nil
			else
				favorites[jobName] = true
			end
			SaveFavorites(favorites)
			return favorites
		end

		local function CreateJobCard(parent, job, favorites)
			local jobCard = vgui.Create("DPanel", parent)
			local cardWidth = math.floor((ss(870) - ss(23) * 3) / 4)
			jobCard:SetSize(cardWidth, ss(260))
			jobCard.Paint = function(self, w, h)
				draw.RoundedBox(ss(6), ss(7.5), ss(7.5), w-ss(15), h-ss(15), Color(73,73,73))
				draw.RoundedBox(ss(6), ss(8.5), ss(8.5), w-ss(17), h-ss(17), Color(31,31,31,204))
			end

			local jobModel = vgui.Create("DModelPanel", jobCard)
			jobModel:SetSize(jobCard:GetWide(), ss(150))
			jobModel:SetPos(0, ss(30))
			jobModel:SetModel(type(job.model) == "table" and job.model[1] or job.model)

			jobModel.LayoutEntity = function() end

			jobModel:SetLookAt(Vector(0, 0, 50))
			jobModel:SetCamPos(Vector(50, 0, 50))

			local isWaving = false
			jobModel.OnCursorEntered = function(self)
				if not IsValid(self.Entity) then return end

				local waves = {
					"gesture_wave"
				}

				local foundAnim = nil
				for _, waveName in ipairs(waves) do
					for i = 0, self.Entity:GetSequenceCount() - 1 do
						local name = self.Entity:GetSequenceName(i):lower()
						if name:find(waveName) then
							foundAnim = i
							break
						end
					end
					if foundAnim then break end
				end

				if foundAnim then
					self.Entity:ResetSequence(foundAnim)
					self.Entity:SetCycle(0)
					isWaving = true
				end
			end

			jobModel.OnCursorExited = function(self)
				if not IsValid(self.Entity) then return end

				self.Entity:ResetSequence(self.Entity:LookupSequence("idle_all_01"))
				self.Entity:SetCycle(0)
				isWaving = false
			end

			jobModel.Think = function(self)
				if not IsValid(self.Entity) then return end

				if isWaving then
					local cycle = self.Entity:GetCycle()
					if cycle > 0.9 then
						self.Entity:SetCycle(0)
					else
						self.Entity:SetCycle(cycle + FrameTime() * 0.7)
					end
				end
			end

			local titleBackground = vgui.Create("DPanel", jobCard)
			titleBackground:SetSize(jobCard:GetWide(), ss(30))
			titleBackground:SetPos(0, ss(160))
			titleBackground.Paint = function(self, w, h)
				draw.RoundedBox(ss(6), ss(12.5), 0, w - ss(25), h, Color(27,27,27,199))
				draw.SimpleText(job.name, EPLIB.Fonts.Get(6.5), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
			end

			local playerCount = vgui.Create("DPanel", jobCard)
			playerCount:SetSize(ss(45), ss(30))
			playerCount:SetPos(ss(151), 0)
			playerCount.Paint = function(self, w, h)
				local count = 0
				for _, ply in ipairs(player.GetAll()) do
					if ply:Team() == job.team then
						count = count + 1
					end
				end

				local maxPlayers = job.max
				local displayText

				if job.command == "citizen" or job.command == "chomeur" then
					displayText = "∞"
				else
					displayText = count .. "/" .. (maxPlayers or "∞")
				end

				draw.RoundedBox(ss(6), 0, 0, w, h, Color(27,27,27,222))
				draw.SimpleText(displayText, EPLIB.Fonts.Get(6.5), w/2, h/2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
			end

			if EPF4.Config.VipJob[job.name] then
				local titleBadge = vgui.Create("DPanel", jobCard)
				titleBadge:SetSize(ss(45), ss(20))
				titleBadge:SetPos(ss(40), ss(14))
				titleBadge.Paint = function(self, w, h)
					draw.RoundedBox(ss(6), 0, 0, w, h, Color(255,196,0,199))
					draw.RoundedBox(ss(6), ss(1), ss(1), w-ss(2), h-ss(2), Color(53,53,53,61))
					draw.SimpleText("VIP", EPLIB.Fonts.Get(6, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
				end
			end

			if EPF4.Config.WL[job.name] then
				local titleBadge = vgui.Create("DPanel", jobCard)
				titleBadge:SetSize(ss(45), ss(20))
				titleBadge:SetPos(ss(40), ss(14))
				titleBadge.Paint = function(self, w, h)
					draw.RoundedBox(ss(6), 0, 0, w, h, Color(0,162,255,199))
					draw.RoundedBox(ss(6), ss(1), ss(1), w-ss(2), h-ss(2), Color(53,53,53,61))
					draw.SimpleText("WL", EPLIB.Fonts.Get(6, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
				end
			end

			local favButton = vgui.Create("DImageButton", jobCard)
			favButton:SetSize(ss(16), ss(16))
			favButton:SetPos(ss(15), ss(15))
			favButton:SetImage(favorites[job.name] and "epf4/icons/job/favY.png" or "epf4/icons/job/fav.png")
			favButton.DoClick = function()
				favorites = ToggleFavorite(job.name)
				favButton:SetImage(favorites[job.name] and "epf4/icons/job/favY.png" or "epf4/icons/job/fav.png")
			end

			local chooseButton = vgui.Create("DButton", jobCard)
			chooseButton:SetSize(jobCard:GetWide() - ss(30), ss(40))
			chooseButton:SetPos(ss(15), ss(195))
			chooseButton:SetText("")
			chooseButton.Paint = function(self, w, h)
				draw.RoundedBox(ss(6), 0, 0, w, h, Color(112,112,112))
				draw.RoundedBox(ss(6), ss(1), ss(1), w-ss(2), h-ss(2), Color(31,31,31,105))
				draw.SimpleText("Prendre", EPLIB.Fonts.Get(6.5), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
			end

			chooseButton.DoClick = function()
				LocalPlayer():ConCommand("say /" .. job.command)
			end

			return jobCard
		end

		local function UpdateJobList(filter)
			categoriesContainer:Clear()

			local jobsByCategory = {}
			local favorites = LoadFavorites()

			for _, job in pairs(RPExtraTeams) do
				if not filter or string.find(string.lower(job.name), string.lower(filter), 1, true) then
					local category = job.category or "Autres"
					jobsByCategory[category] = jobsByCategory[category] or {}
					table.insert(jobsByCategory[category], job)
				end
			end

			local yOffset = 5
			for category, jobs in pairs(jobsByCategory) do
				local categoryHeader = vgui.Create("DPanel", categoriesContainer)
				categoryHeader:SetPos(ss(10), yOffset)
				categoryHeader:SetSize(ss(870), ss(40))
				categoryHeader.Paint = function(self, w, h)
					draw.RoundedBox(ss(6), 0, 0, w, h, Color(41, 41, 41))
					draw.SimpleText(category, EPLIB.Fonts.Get(8, "Gotham Bold", true), ss(15), h/2, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
				end

				local categoryGrid = vgui.Create("DIconLayout", categoriesContainer)
				categoryGrid:SetPos(ss(10), yOffset + ss(50))
				categoryGrid:SetSize(ss(870), #jobs * ss(130))
				categoryGrid:SetSpaceX(ss(23))
				categoryGrid:SetSpaceY(ss(10))

				for _, job in pairs(jobs) do
					local jobCard = CreateJobCard(categoryGrid, job, favorites)
				end

				yOffset = yOffset + ss(60) + math.ceil(#jobs / 4) * ss(270)
			end

			categoriesContainer:SetTall(yOffset)
		end

		textEntry.OnChange = function(self)
			local text = self:GetValue()
			UpdateJobList(text)
		end

		UpdateJobList()
	end
end

function EPF4.FrameJobFav()
	return function(parent)
		local contentArea = vgui.Create("DPanel", parent)
		contentArea:Dock(FILL)
		contentArea.Paint = function(self, w, h)
			-- draw.SimpleText("Métier", EPLIB.Fonts.Get(10, "Gotham Bold", true), ss(10), ss(9), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			-- draw.SimpleText("Vous pouvez choisir un métier dans vos favoris ici !", EPLIB.Fonts.Get(6, "Gotham Bold", true), ss(10), ss(29), Color(170,170,170), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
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
		scrollPanel:DockMargin(0, ss(55), 0, ss(0))
		local scrollBar = scrollPanel:GetVBar()

		scrollBar.Paint = function(self, w, h)
			return
		end

		scrollBar.btnGrip.Paint = function(self, w, h)
			return
		end

		scrollBar.btnUp.Paint = function(self, w, h)
			return
		end

		scrollBar.btnDown.Paint = function(self, w, h)
			return
		end

		local gridLayout = vgui.Create("DIconLayout", scrollPanel)
		gridLayout:Dock(FILL)
		gridLayout:SetSpaceX(ss(23))
		gridLayout:SetSpaceY(ss(10))
		gridLayout:SetBorder(ss(5))
		gridLayout.Paint = function(self, w, h)
			draw.RoundedBox(ss(6), 0, 0, w, h, Color(61, 61, 61, 119))
		end

		local function LoadFavorites()
			local favFile = "lyg_favorites.json"
			if file.Exists(favFile, "DATA") then
				local jsonData = file.Read(favFile, "DATA")
				return util.JSONToTable(jsonData) or {}
			end
			return {}
		end

		local function SaveFavorites(favorites)
			local favFile = "lyg_favorites.json"
			local jsonData = util.TableToJSON(favorites, true)
			file.Write(favFile, jsonData)
		end

		local function ToggleFavorite(jobName)
			local favorites = LoadFavorites()

			if favorites[jobName] then
				favorites[jobName] = nil
			else
				favorites[jobName] = true
			end

			SaveFavorites(favorites)
			return favorites
		end

		local function UpdateJobList(filter)
			gridLayout:Clear()
			local favorites = LoadFavorites()

			for _, job in pairs(RPExtraTeams) do
				if not filter or string.find(string.lower(job.name), string.lower(filter), 1, true) then
					if not favorites[job.name] then continue end
					local cardWidth = math.floor((ss(870) - ss(23) * 3) / 4)
					local jobCard = gridLayout:Add("DPanel")
					jobCard:SetSize(cardWidth, ss(250))
					jobCard.Paint = function(self, w, h)
						draw.RoundedBox(ss(6), ss(7.5), ss(7.5), w-ss(15), h-ss(15), Color(73,73,73))
						draw.RoundedBox(ss(6), ss(8.5), ss(8.5), w-ss(17), h-ss(17), Color(31,31,31,204))
					end

					local jobModel = vgui.Create("DModelPanel", jobCard)
					jobModel:SetSize(jobCard:GetWide(), ss(150))
					jobModel:SetPos(0, ss(30))
					jobModel:SetModel(type(job.model) == "table" and job.model[1] or job.model)
					jobModel.LayoutEntity = function() end
					jobModel:SetLookAt(Vector(0, 0, 50))
					jobModel:SetCamPos(Vector(50, 0, 50))

					local titleBackground = vgui.Create("DPanel", jobCard)
					titleBackground:SetSize(jobCard:GetWide(), ss(30))
					titleBackground:SetPos(0, ss(160))
					titleBackground.Paint = function(self, w, h)
						draw.RoundedBox(ss(6), ss(12.5), 0, w - ss(25), h, Color(27,27,27,199))
						draw.SimpleText(job.name, EPLIB.Fonts.Get(6.5), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
					end

					if EPF4.Config.VipJob[job.name] then
						local titleBadge = vgui.Create("DPanel", jobCard)
						titleBadge:SetSize(ss(45), ss(20))
						titleBadge:SetPos(ss(40), ss(14))
						titleBadge.Paint = function(self, w, h)
							draw.RoundedBox(ss(6), 0, 0, w, h, Color(255,196,0,199))
							draw.RoundedBox(ss(6), ss(1), ss(1), w-ss(2), h-ss(2), Color(53,53,53,61))
							draw.SimpleText("VIP", EPLIB.Fonts.Get(6, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
						end
					end

					if EPF4.Config.WL[job.name] then
						local titleBadge = vgui.Create("DPanel", jobCard)
						titleBadge:SetSize(ss(45), ss(20))
						titleBadge:SetPos(ss(40), ss(14))
						titleBadge.Paint = function(self, w, h)
							draw.RoundedBox(ss(6), 0, 0, w, h, Color(0,162,255,199))
							draw.RoundedBox(ss(6), ss(1), ss(1), w-ss(2), h-ss(2), Color(53,53,53,61))
							draw.SimpleText("WL", EPLIB.Fonts.Get(6, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
						end
					end

					local favButton = vgui.Create("DImageButton", jobCard)
					favButton:SetSize(ss(16), ss(16))
					favButton:SetPos(ss(15), ss(15))
					favButton:SetImage(favorites[job.name] and "epf4/icons/job/favY.png" or "epf4/icons/job/fav.png")

					favButton.DoClick = function()
						favorites = ToggleFavorite(job.name)
						favButton:SetImage(favorites[job.name] and "epf4/icons/job/favY.png" or "epf4/icons/job/fav.png")
					end

					local chooseButton = vgui.Create("DButton", jobCard)
					chooseButton:SetSize(jobCard:GetWide() - ss(30), ss(40))
					chooseButton:SetPos(ss(15), ss(195))
					chooseButton:SetText("")
					chooseButton.Paint = function(self, w, h)
						draw.RoundedBox(ss(6), 0, 0, w, h, Color(112,112,112))
						draw.RoundedBox(ss(6), ss(1), ss(1), w-ss(2), h-ss(2), Color(31,31,31,105))
						draw.SimpleText("Prendre", EPLIB.Fonts.Get(6.5), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
					end

					chooseButton.DoClick = function()
						LocalPlayer():ConCommand("say /" .. job.command)
					end
				end
			end
		end

		textEntry.OnChange = function(self)
			local text = self:GetValue()
			UpdateJobList(text)
		end

		UpdateJobList()
	end
end

