--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_shop/lua/lyg_shop/client/ui/pages/shop/cl_other.lua
	trace: addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:7: in function 'ClientFile'
	addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:64: in main chunk
]]

function LYGShop.UI.OpenOther(dataPanel)
	local cardWidth, cardHeight = ss(420), ss(180)
	local cardSpacing = ss(20)

	local cardsPerRow = 3

	local totalCardWidth = cardsPerRow * cardWidth + (cardsPerRow - 1) * cardSpacing
	local startCardX = (dataPanel:GetWide() - totalCardWidth) / 2

	local startY = ss(20)

	local packData = LYGShop.config.shop.packs

	local i = 0

	for packID, data in pairs(packData) do
		local col = i % cardsPerRow
		local row = math.floor(i / cardsPerRow)

		local x = startCardX + col * (cardWidth + cardSpacing)
		local y = startY + row * (cardHeight + cardSpacing)

		LYGShop.UI.Components.CreateItemCard({
			parent = dataPanel,
			width = cardWidth,
			height = cardHeight,
			x = x,
			y = y,
			title = data.title,
			description = string.upper(data.description),
			price = data.price,
			color = data.color,
			material = data.mat .. ".png",
			materialOptions = {
				width = ss(150),
				height = ss(150),
				offsetX = ss(255),
				offsetY = ss(0),
			},
			showInfoButton = true,
			onBuy = function()
				data.onClick()
			end,
			onInfo = function()
				LYGShop.OpenBuyPreview("pack", packID)
			end
		})

		i = i + 1
	end
end
