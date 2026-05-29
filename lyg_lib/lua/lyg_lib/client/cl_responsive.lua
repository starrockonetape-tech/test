--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_lib/lua/lyg_lib/client/cl_responsive.lua
	trace: addons/lyg_lib/lua/autorun/___loader_lyg_lib.lua:9: in function 'ClientFile'
	addons/lyg_lib/lua/autorun/___loader_lyg_lib.lua:32: in main chunk
]]

function ss(size)
	return size * (ScrH() / 1080)
end

----------------- test ------------------

-- local t = hook.GetTable()
-- local events = {}
-- for k in pairs(t) do events[#events+1] = k end
-- table.sort(events)
-- print("=== Active client hooks with source ===")
-- for _, ev in ipairs(events) do
--     for id, fn in pairs(t[ev]) do
--         local src = "unknown"
--         if isfunction(fn) then
--             local info = debug.getinfo(fn, "S")
--             if info and info.short_src then
--                 src = info.short_src .. (info.linedefined and (":" .. info.linedefined) or "")
--             end
--         else
--             src = tostring(fn)
--         end
--         print(string.format("[%s] %s -> %s", ev, tostring(id), src))
--     end
-- end