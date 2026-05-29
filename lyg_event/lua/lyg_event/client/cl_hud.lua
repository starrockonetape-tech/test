--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_event/lua/lyg_event/client/cl_hud.lua
	trace: addons/lyg_event/lua/autorun/loader_ep_lyg_event.lua:27: in function 'loadFiles'
	addons/lyg_event/lua/autorun/loader_ep_lyg_event.lua:39: in main chunk
]]


local scorboardActive = false

LYGEvent.teamPoints = {
    [1] = 0, 
    [2] = 0 
}

net.Receive("LYGEvent:UpdatePoints", function()
    LYGEvent.teamPoints[1] = net.ReadUInt(5)
    LYGEvent.teamPoints[2] = net.ReadUInt(5)
end)

local function LYGEventDrawScoreboard()
    local scoreboardWidth = 200
    local scoreboardHeight = 110
    local borderRadius = 6
    
    local posX = ScrW() - scoreboardWidth - 20
    local posY = (ScrH() - scoreboardHeight) / 2
 
    draw.RoundedBox(6, posX, posY, scoreboardWidth, scoreboardHeight, Color(49,49,49,168))
    draw.RoundedBoxEx(6, posX, posY, 6, scoreboardHeight, LYGUIColor(orange), true, false, true, false)
    
    
    local team1Name = "== Rouge =="
    local team1Points = LYGEvent.teamPoints[1] or 0
    
    draw.SimpleText(team1Name, LYGUI.getFont(8), posX + scoreboardWidth / 2, posY + 10, Color(255, 255, 255, 255), TEXT_ALIGN_CENTER)
    draw.SimpleText(team1Points, LYGUI.getFont(8), posX + scoreboardWidth / 2, posY + 30, Color(255, 255, 255, 255), TEXT_ALIGN_CENTER)
    
    local team2Name = "== Bleu =="
    local team2Points = LYGEvent.teamPoints[2] or 0
    
    draw.SimpleText(team2Name, LYGUI.getFont(8), posX + scoreboardWidth / 2, posY + 60, Color(255, 255, 255, 255), TEXT_ALIGN_CENTER)
    draw.SimpleText(team2Points, LYGUI.getFont(8), posX + scoreboardWidth / 2, posY + 80, Color(255, 255, 255, 255), TEXT_ALIGN_CENTER)
end




net.Receive("LYGEvent:Scoreboard", function()
    if scorboardActive then
        scorboardActive = false
        hook.Remove("HUDPaint", "LYGEvent:Scoreboard")
    else
        scorboardActive = true
        hook.Add("HUDPaint", "LYGEvent:Scoreboard", LYGEventDrawScoreboard)
    end
end)
