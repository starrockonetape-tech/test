--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_shop/lua/lyg_shop/client/ui/pages/shop/cl_box.lua
	trace: addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:7: in function 'ClientFile'
	addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:62: in main chunk
]]

function LYGShop.UI.OpenBoxes(dataPanel)
	local cardW, cardH = ss(190), ss(236)
	local spacing = ss(35)

	local scroll = vgui.Create("DScrollPanel", dataPanel)
	scroll:Dock(FILL)
	scroll:GetVBar():SetWide(ss(0))

	local layout = vgui.Create("DIconLayout", scroll)
	layout:Dock(FILL)
	layout:SetSpaceX(spacing)
	layout:SetSpaceY(spacing)
	layout:SetBorder(ss(15))

	for _, shopKey in ipairs(LYGShop.config.shop.boxesOrder) do
		local boxData = LYGShop.config.shop.boxes[shopKey]
		if not boxData then continue end

		local card = LYGShop.UI.Components.CreateBoxCard({
			parent = layout,
			width = cardW,
			height = cardH,
			title = boxData.title or shopKey,
			description = boxData.description or "",
			price = boxData.price,
			color = boxData.color or Color(255, 0, 0, 253),
			camo = boxData.camo,
			model = boxData.model or "models/voidcases/wooden_crate.mdl",
			onInfo = function()
				if LYGShop.OpenBoxPreview then
					LYGShop.OpenBoxPreview(boxData.boxid)
				end
			end,
			onBuy = function()
				boxData.onClick()
			end
		})
		
		layout:Add(card)
	end
end
