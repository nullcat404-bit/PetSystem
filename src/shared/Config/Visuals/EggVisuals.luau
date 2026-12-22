--!strict
export type EggVisual = {
	displayName: string,
	themeColor: Color3,
}

local EggVisuals: { [string]: EggVisual } = {
	BasicEgg = {
		displayName = "Basic Egg",
		themeColor = Color3.fromRGB(255, 255, 255),
	},
	GoldenEgg = {
		displayName = "Golden Egg",
		themeColor = Color3.fromRGB(255, 215, 0),
	},
}

return EggVisuals
