--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_afk/lua/autorun/client/cl_afk.lua
	trace: [C]
]]

-- Couleurs locales
local COLOR_BG = Color(20, 20, 20, 240)
local COLOR_PANEL_BG = Color(35, 35, 35)
local COLOR_CARD_BG = Color(45, 45, 45)
local COLOR_PROGRESS_BG = Color(60, 60, 60)
local COLOR_PROGRESS_FILL = Color(52, 199, 89)
local COLOR_BTN_BASE = Color(52, 199, 89)
local COLOR_BTN_HOVER = Color(46, 184, 82)
local COLOR_BTN_PRESS = Color(38, 160, 71)
local COLOR_REWARD_BG = Color(50, 50, 50)
local COLOR_REWARD_BORDER = Color(70, 70, 70)
local COLOR_CHANCE_HIGH = Color(76, 175, 80)
local COLOR_CHANCE_MED = Color(255, 193, 7)
local COLOR_CHANCE_LOW = Color(244, 67, 54)

local afkFrame = LYGAutoMod.testframe or nil
local startTime = 0
local backgroundImg = Material("lyg/afk_bg.png", "smooth")

local receivedRewards = {}

local function GetChanceColor(chance)
    if chance >= 20 then return COLOR_CHANCE_HIGH end
    if chance >= 5 then return COLOR_CHANCE_MED end
    return COLOR_CHANCE_LOW
end

local function CreateAFKInterface()
    if IsValid(afkFrame) then
        afkFrame:Remove()
    end

    startTime = CurTime()

    afkFrame = vgui.Create("DFrame")
    afkFrame:SetSize(ScrW(), ScrH())
    afkFrame:SetPos(0, 0)
    afkFrame:SetTitle("")
    afkFrame:SetDraggable(false)
    afkFrame:ShowCloseButton(false)
    afkFrame:MakePopup()

    afkFrame.Paint = function(self, w, h)
        surface.SetDrawColor(255, 255, 255, 255)
        LYGLIB.DrawMaterial("rfblank.png", 0, 0, w, h)
        
        surface.SetDrawColor(0, 0, 0, 180)
        surface.DrawRect(0, 0, w, h)
    end

    local mainPanel = vgui.Create("DPanel", afkFrame)
    mainPanel:SetSize(ss(900), ss(600))
    mainPanel:SetPos(ScrW() / 2 - ss(450), ScrH() / 2 - ss(300))
    mainPanel.Paint = function(self, w, h)
        draw.RoundedBox(ss(8), 0, 0, w, h, EPLIB.Colors.Get("orange"))
        draw.RoundedBox(ss(0), 0, ss(4), w, h-ss(8), COLOR_PANEL_BG)
    end

    local title = vgui.Create("DLabel", mainPanel)
    title:SetPos(0, ss(20))
    title:SetSize(mainPanel:GetWide(), ss(40))
    title:SetFont(EPLIB.Fonts.Get(14, "Gotham Bold", true))
    title:SetText("AFK FARM")
    title:SetContentAlignment(5)
    title:SetTextColor(color_white)

    local progressPanel = vgui.Create("DPanel", mainPanel)
    progressPanel:SetSize(ss(700), ss(120))
    progressPanel:SetPos(ss(100), ss(100))
    progressPanel.Paint = function(self, w, h)
        local elapsed = CurTime() - startTime
        local rewardTime = LYGAFK.Config.RewardInterval
        local cycleTime = elapsed % rewardTime
        local progress = math.Clamp(cycleTime / rewardTime, 0, 1)
        local timeLeft = math.max(0, rewardTime - cycleTime)
        local minutes = math.floor(timeLeft / 60)
        local seconds = math.floor(timeLeft % 60)

        draw.RoundedBox(ss(4), 0, 0, w, ss(40), COLOR_PROGRESS_BG)
        
        if progress > 0 then
            local fillWidth = progress * ss(690)
            draw.RoundedBox(ss(4), ss(4), ss(3), fillWidth, ss(34), COLOR_PROGRESS_FILL)
        end

        draw.SimpleText(
            string.format("Prochaine récompense: %02d:%02d", minutes, seconds),
            EPLIB.Fonts.Get(8, "Gotham Bold", true),
            w / 2, ss(20),
            color_white,
            TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER
        )

    end

    local rewardsTitle = vgui.Create("DLabel", mainPanel)
    rewardsTitle:SetPos(ss(50), ss(170))
    rewardsTitle:SetSize(ss(700), ss(30))
    rewardsTitle:SetFont(EPLIB.Fonts.Get(10, "Gotham Bold", true))
    rewardsTitle:SetText("Récompenses reçues")
    rewardsTitle:SetContentAlignment(4)
    rewardsTitle:SetTextColor(color_white)

    local rewardsScroll = vgui.Create("DScrollPanel", mainPanel)
    rewardsScroll:SetSize(ss(800), ss(350))
    rewardsScroll:SetPos(ss(50), ss(220))
    rewardsScroll.Paint = function(self, w, h)
        draw.RoundedBox(ss(6), 0, 0, w, h, Color(49, 49, 49))
    end
    local sbar = rewardsScroll:GetVBar()
    sbar:SetWide(ss(4))
    sbar:SetHideButtons(true)
    sbar.Paint = function(self, w, h)
        draw.RoundedBox(ss(4), 0, 0, w, h, COLOR_PROGRESS_BG)
    end
    sbar.btnGrip.Paint = function(self, w, h)
        draw.RoundedBox(ss(4), 0, 0, w, h, COLOR_PROGRESS_FILL)
    end

    local rewardsLayout = vgui.Create("DIconLayout", rewardsScroll)
    rewardsLayout:Dock(FILL)
    rewardsLayout:DockMargin(ss(5), ss(5), ss(5), ss(5))
    rewardsLayout:SetSpaceX(ss(7))
    rewardsLayout:SetSpaceY(ss(5))
    
    for i = 1, #receivedRewards do
        local reward = receivedRewards[i]
        local card = rewardsLayout:Add("DPanel")
        card:SetSize(ss(150), ss(70))
        card.Paint = function(self, w, h)
            -- draw.RoundedBox(ss(6), 0, 0, w, h-ss(5), reward.color)
            -- PrintTable(reward)
            draw.RoundedBox(ss(6), 0, 0, w-ss(10), h-ss(5), EPLIB.Colors.Get("orange"))
            draw.RoundedBoxEx(ss(6), ss(4), 0, w-ss(4), h-ss(5), Color(39, 39, 39), false, true, false, false)
            

            draw.SimpleText(
                reward.name or "Récompense",
                EPLIB.Fonts.Get(7, "Gotham Bold", true),
                w / 2, ss(32),
                color_white,
                TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER
            )

        end
    end

    local lotsPanel = vgui.Create("DPanel", afkFrame)
    lotsPanel:SetSize(ss(300), ss(600))
    lotsPanel:SetPos(ScrW() / 2 + ss(470), ScrH() / 2 - ss(300))
    lotsPanel.Paint = function(self, w, h)
        draw.RoundedBox(ss(8), 0, 0, w, h, EPLIB.Colors.Get("orange"))
        draw.RoundedBox(ss(0), 0, ss(4), w, h-ss(8), COLOR_PANEL_BG)
    end

    local lotsTitle = vgui.Create("DLabel", lotsPanel)
    lotsTitle:SetPos(0, ss(20))
    lotsTitle:SetSize(lotsPanel:GetWide(), ss(30))
    lotsTitle:SetFont(EPLIB.Fonts.Get(10, "Gotham Bold", true))
    lotsTitle:SetText("Lots disponibles")
    lotsTitle:SetContentAlignment(5)
    lotsTitle:SetTextColor(color_white)

    local lotsScroll = vgui.Create("DScrollPanel", lotsPanel)
    lotsScroll:SetSize(ss(280), ss(530))
    lotsScroll:SetPos(ss(10), ss(60))
    
    local lsbar = lotsScroll:GetVBar()
    lsbar:SetWide(ss(8))
    lsbar:SetHideButtons(true)
    lsbar.Paint = function(self, w, h)
        draw.RoundedBox(ss(4), 0, 0, w, h, COLOR_PROGRESS_BG)
    end
    lsbar.btnGrip.Paint = function(self, w, h)
        draw.RoundedBox(ss(4), 0, 0, w, h, COLOR_PROGRESS_FILL)
    end

    for i, reward in ipairs(LYGAFK.Config.Rewards) do
        local lotCard = vgui.Create("DPanel", lotsScroll)
        lotCard:SetSize(ss(260), ss(80))
        lotCard:Dock(TOP)
        lotCard:DockMargin(0, 0, 0, ss(10))
        
        lotCard.Paint = function(self, w, h)
            local chanceColor = GetChanceColor(reward.chance)
            draw.RoundedBox(ss(6), 0, 0, w, h, COLOR_CARD_BG)
            draw.RoundedBox(ss(6), 0, 0, ss(4), h, chanceColor)
            
            draw.SimpleText(
                reward.name,
                EPLIB.Fonts.Get(9, "Gotham Bold", true),
                ss(20), ss(25),
                color_white,
                TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER
            )
            
            draw.SimpleText(
                reward.amount,
                EPLIB.Fonts.Get(7, "Gotham Bold", true),
                ss(20), ss(50),
                Color(200, 200, 200),
                TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER
            )
            
            draw.RoundedBox(ss(4), w - ss(70), ss(25), ss(60), ss(30), chanceColor)
            draw.SimpleText(
                reward.chance .. "%",
                EPLIB.Fonts.Get(8, "Gotham Bold", true),
                w - ss(40), ss(40),
                color_white,
                TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER
            )
        end
    end

    local exitBtn = vgui.Create("DButton", afkFrame)
    exitBtn:SetText("Sortir de l'AFK farm")
    exitBtn:SetFont(EPLIB.Fonts.Get(10, "Gotham Bold", true))
    exitBtn:SetTextColor(color_white)
    exitBtn:SetSize(ss(260), ss(56))
    exitBtn:SetPos(ScrW() / 2 - ss(130), ScrH() - ss(100))

    exitBtn.Paint = function(self, w, h)
        local col = COLOR_BTN_BASE
        if self.Depressed then 
            col = COLOR_BTN_PRESS
        elseif self:IsHovered() then 
            col = COLOR_BTN_HOVER
        end
        draw.RoundedBox(ss(6), 0, 0, w, h, col)
    end

    exitBtn.DoClick = function()
        RunConsoleCommand("say", "/afk")
        surface.PlaySound("buttons/button14.wav")
        if IsValid(afkFrame) then
            afkFrame:Remove()
        end
    end
end

net.Receive("LYG::AFK", function()
    local state = net.ReadBool()
    
    if not state and IsValid(afkFrame) then
        afkFrame:Remove()
        receivedRewards = {}
        return
    end
    
    if state then
        receivedRewards = {}
        CreateAFKInterface()
    end
end)

net.Receive("LYG::AFK::Reward", function()
    local rewardName = net.ReadString()
    local rewardAmount = net.ReadString()
    
    table.insert(receivedRewards, {
        name = rewardName,
        amount = rewardAmount
    })
    
    if IsValid(afkFrame) then
        CreateAFKInterface()
    end
end)
