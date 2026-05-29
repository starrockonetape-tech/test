--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_shop/lua/lyg_shop/client/ui/pages/shop/cl_car.lua
	trace: addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:7: in function 'ClientFile'
	addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:61: in main chunk
]]

function LYGShop.UI.OpenCars(dataPanel)
	local cardWidth, cardHeight = ss(420), ss(180)
	local cardSpacing = ss(20)
	local totalCardWidth = 3 * cardWidth + 2 * cardSpacing
	local startCardX = (dataPanel:GetWide() - totalCardWidth) / 2
	local cardY = ss(20)

	local carData = LYGShop.config.shop.cars

	local idx = 0
	for key, data in pairs(carData) do
		idx = idx + 1

		LYGShop.UI.Components.CreateItemCard({
			parent = dataPanel,
			width = cardWidth,
			height = cardHeight,
			x = startCardX + (idx - 1) * (cardWidth + cardSpacing),
			y = cardY,
			title = data.title,
			description = data.description,
			price = data.price,
			color = data.color,
			model = data.model,
			modelOptions = {
				width = ss(160),
				height = ss(120),
				offsetX = ss(240),
				offsetY = ss(30),
				fov = 35,
			},
			onBuy = function()
				data.onClick()
			end
		})
	end
end
