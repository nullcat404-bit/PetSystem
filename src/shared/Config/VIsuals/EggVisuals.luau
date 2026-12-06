--!strict
export type EggVisual = {
	displayName: string,
	modelName: string,
	themeColor: Color3,
	icon: string,
}

local EggVisuals: { eggs: { [string]: EggVisual } } = {
	eggs = {
		["BasicEgg"] = {
			displayName = "Basic Egg",
			modelName = "EggBasic",
			themeColor = Color3.fromRGB(255, 255, 255),
			icon = "rbxassetid://123456789",
		},
		["GoldenEgg"] = {
			displayName = "Golden Egg",
			modelName = "EggJungle",
			themeColor = Color3.fromRGB(202, 155, 39),
			icon = "rbxassetid://987654321",
		},
	},
}

return table.freeze(EggVisuals)
