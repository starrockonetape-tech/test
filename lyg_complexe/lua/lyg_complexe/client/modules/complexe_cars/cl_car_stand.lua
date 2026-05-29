--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/lyg_complexe/client/modules/complexe_cars/cl_car_stand.lua
	trace: addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:7: in function 'ClientFile'
	addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:57: in main chunk
]]

-- net.Receive("LYGComplexe:OpenGestionCar", function()
--     local pdata = net.ReadTable()
--     if LYGComplexe:HasUpgradeCl(pdata, 1) then
--         LYGComplexe:GestionCarMenu(pdata)
--     end
-- end)

-- function LYGComplexe:GestionCarMenu(pdata)
--     local mainFrame = vgui.Create("DFrame")
--     mainFrame:SetSize(950, 600)
--     mainFrame:SetTitle("")
--     mainFrame:ShowCloseButton(false)
--     mainFrame:Center()
--     mainFrame:MakePopup()
--     local targetWidth, targetHeight = 950, 600
--     local duration = 0.5

--     local statsFrame = vgui.Create("DFrame")
--     statsFrame:SetSize(300, 600)
--     statsFrame:SetTitle("")
--     statsFrame:ShowCloseButton(false)
--     statsFrame:SetPos(mainFrame:GetX() + mainFrame:GetWide() + 10, mainFrame:GetY())
--     statsFrame:MakePopup()

--     statsFrame.Paint = function(self, w, h)
--         draw.RoundedBox(6, 0, 0, w, h, Color(50, 50, 50, 200))
--         draw.RoundedBoxEx(6, 0, 0, 8, h, LYGUIColor(orange), true, false, true, false)
--     end
--     mainFrame.OnClose = function()
--         statsFrame:Close()
--     end

--     local closeButton = LYGUI.button(mainFrame, 895, 15, 40, 40, "X", EPLIB.Fonts.Get(13), LYGUIColor(orange), Color(174, 99, 0), function()
--         mainFrame:Close()
--     end)

--     local currentIndex = 1

--     local buybutton = LYGUI.button(mainFrame, 400, 550, 250, 40, "Acheter", EPLIB.Fonts.Get(10), Color(64, 223, 135, 243), Color(136, 252, 106, 115), function()
--         net.Start("LYGComplexe:Complexe")
--             net.WriteUInt(3, 6)
--             net.WriteUInt(LYGComplexe.Config.CarSysteme[currentIndex].id, 6)
--         net.SendToServer()
--     end)

--     local modelPanel = vgui.Create("DModelPanel", mainFrame)
--     modelPanel:SetSize(600, 400)
--     modelPanel:SetPos(175, 100)
--     modelPanel:SetModel(LYGComplexe.Config.CarSysteme[currentIndex].model)
--     modelPanel:SetCamPos(Vector(250, 250, 150))
--     modelPanel:SetLookAt(Vector(0, 0, 50))

--     local statsPanel = vgui.Create("DPanel", statsFrame)
--     statsPanel:SetSize(280, 560)
--     statsPanel:SetPos(10, 20)
--     statsPanel.Paint = function(self, w, h)
--         draw.RoundedBox(6, 10, 10, w-20, h-20, Color(50, 50, 50, 200))
--     end
--     function statsPanel:AddLabel(text)
--         local label = vgui.Create("DLabel", self)
--         label:SetText(text)
--         label:SetFont(EPLIB.Fonts.Get(8))
--         label:SetTextColor(Color(255, 255, 255))
--         label:Dock(TOP)
--         label:DockMargin(15, 15, 15, 0)
--         label:SetWrap(true)
--     end

--     local function updateModel()
--         local car = LYGComplexe.Config.CarSysteme[currentIndex]
--         modelPanel:SetModel(car.model)
--         modelPanel:SetCamPos(Vector(250, 250, 150))
--         modelPanel:SetLookAt(Vector(0, 0, 50))

--         -- Update statistics panel
--         statsPanel:Clear()
--         statsPanel:AddLabel("Nom: " .. car.name)
--         statsPanel:AddLabel("Vitesse: " .. car.speed)
--         statsPanel:AddLabel("Capacité: " .. car.capacity .. " Kg")
--         statsPanel:AddLabel("Prix: " .. car.price .. " €")
--     end

--     local leftButton = LYGUI.button(mainFrame, 90, 275, 40, 40, "<", EPLIB.Fonts.Get(13), LYGUIColor(orange), Color(174, 99, 0), function()
--         currentIndex = currentIndex - 1
--         if currentIndex < 1 then
--             currentIndex = #LYGComplexe.Config.CarSysteme
--         end
--         updateModel()
--     end)

--     local rightButton = LYGUI.button(mainFrame, 820, 275, 40, 40, ">", EPLIB.Fonts.Get(13), LYGUIColor(orange), Color(174, 99, 0), function()
--         currentIndex = currentIndex + 1
--         if currentIndex > #LYGComplexe.Config.CarSysteme then
--             currentIndex = 1
--         end
--         updateModel()
--     end)

--     mainFrame.Paint = function(self, w, h)
--         draw.RoundedBox(6, 0, 0, w, h, Color(50, 50, 50, 200))
--         draw.RoundedBox(0, 6, 0, w, 65, Color(50, 50, 50, 150))
--         draw.RoundedBoxEx(6, 0, 0, 8, h, LYGUIColor(orange), true, false, true, false)
--         draw.DrawText("Achat d'un véhicule", EPLIB.Fonts.Get(15), 55, 12, Color(255, 255, 255))
--         draw.RoundedBox(6, 175, 100, 600, 400, Color(59, 59, 59, 203))
--     end

--     local startTime = SysTime()
--     mainFrame.Think = function(self)
--         local elapsed = SysTime() - startTime
--         local progress = math.min(elapsed / duration, 1)

--         local width = Lerp(progress, 0, targetWidth)
--         local height = Lerp(progress, 0, targetHeight)
--         self:SetSize(width, height)
--         self:Center()

--         self:SetAlpha(progress * 255)

--         if progress >= 1 then
--             self.Think = nil
--         end
--     end

--     updateModel()
-- end
