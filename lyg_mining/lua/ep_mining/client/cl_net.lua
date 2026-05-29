--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_mining/lua/ep_mining/client/cl_net.lua
	trace: addons/lyg_mining/lua/autorun/loader_ep_lyg_mining.lua:8: in function 'ClientFile'
	addons/lyg_mining/lua/autorun/loader_ep_lyg_mining.lua:39: in main chunk
]]


-----------------------------------
-- Desc : Net message to show a inventorry
-----------------------------------

net.Receive("EPMining.Menu", function() 
    EPMining.openMenu()
end)

-----------------------------------
-- Desc : Net message to show a notification
-- Net : 
--       msg : Type (String)
-----------------------------------
net.Receive("EPMining.Notification", function() 
    local msg = net.ReadString()
    EPMining.Notification(msg)
end)

