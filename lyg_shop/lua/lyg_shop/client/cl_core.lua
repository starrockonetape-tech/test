--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_shop/lua/lyg_shop/client/cl_core.lua
	trace: addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:7: in function 'ClientFile'
	addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:46: in main chunk
]]

concommand.Add("lyg_unbox_open", function()
	if LYGUnbox and LYGUnbox.Open then
		LYGUnbox.Open()
	end
end)

net.Receive("LYGShop:Wos", function(_, len)
	local ply = net.ReadEntity()
	if not IsValid(ply) then return end

	local anim = net.ReadString()
	local startpoint = net.ReadFloat()
	local loop = net.ReadBool()

	ply:AddVCDSequenceToGestureSlot(GESTURE_SLOT_CUSTOM, ply:LookupSequence(anim), startpoint, not loop)
end)

-- Commande client pour afficher toutes les animations qui commencent par "f_"
concommand.Add("get_fdances", function()
	local ply = LocalPlayer()
	if not IsValid(ply) then 
		print("[get_fdances] LocalPlayer non valide !")
		return 
	end

	local dances = {}
	for i = 0, ply:GetSequenceCount() - 1 do
		local seqName = ply:GetSequenceName(i)
		if seqName and seqName:StartWith("f_") then
			table.insert(dances, seqName)
		end
	end

	if #dances == 0 then
		print("[get_fdances] Aucune animation trouvée commençant par 'f_'")
	else
		print("=== Danses trouvées qui commencent par 'f_' ===")
		PrintTable(dances)
	end
end)