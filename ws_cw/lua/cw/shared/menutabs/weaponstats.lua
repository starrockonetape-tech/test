--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ws_cw/lua/cw/shared/menutabs/weaponstats.lua
	trace: addons/ws_cw/lua/autorun/cw_init.lua:6: in function 'loadFile'
	addons/ws_cw/lua/cw/shared/cw_interactionmenuhandler.lua:77: in main chunk
	[C]: in function 'include'
	addons/ws_cw/lua/autorun/cw_init.lua:36: in main chunk
]]

local tab = {}
tab.name = "TAB_WEPSTATS"
tab.id = 2
tab.text = "WEAPON STATS"
tab.switchToKey = "gm_showteam"
tab.descOfStat = 1

if CLIENT then
	tab.callback = function(self)
		tab.descOfStat = 1
	end
	
	function tab:processKey(key, press)
		if key == "+attack" then
			if tab.descOfStat >= CustomizableWeaponry.statDisplay.totalCount then
				tab.descOfStat = 1
			else
				tab.descOfStat = math.Clamp(tab.descOfStat + 1, 1, CustomizableWeaponry.statDisplay.totalCount)
			end
			return true
		elseif key == "+attack2" then
			if tab.descOfStat == 1 then
				tab.descOfStat = CustomizableWeaponry.statDisplay.totalCount
			else	
				tab.descOfStat = math.Clamp(tab.descOfStat - 1, 1, CustomizableWeaponry.statDisplay.totalCount)
			end
			
			return true
		end
		
		return nil
	end
	
	function tab:drawFunc()
		CustomizableWeaponry.statDisplay:draw(wep, tab)
	end
end

CustomizableWeaponry.interactionMenu:addTab(tab)