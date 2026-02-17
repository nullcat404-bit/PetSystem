local ReplicatedStorage = game:GetService("ReplicatedStorage")

local EggConfig = {
	eggs = {
		["BasicEgg"] = {
			cost = 150,
			currency = "coins",
			hatchablePets = {
				{ id = "dog", weight = 35 },
				{ id = "cat", weight = 35 },
				{ id = "fox", weight = 30 },
			},

			displayName = "Huevo Básico",
			description = "Un huevo ideal para principiantes.",
			modelName = "BasicEgg",
			themeColor = Color3.fromRGB(255, 255, 255),
			icon = "rbxassetid://123456789",
		},

		["GoldenEgg"] = {
			cost = 500,
			currency = "coins",
			hatchablePets = {
				{ id = "bear", weight = 50 },
				{ id = "deer", weight = 49 },
				{ id = "dragon", weight = 1 },
			},

			displayName = "Huevo Dorado",
			modelName = "GoldenEgg",
			themeColor = Color3.fromRGB(255, 215, 0),
		},
	},
}

export type PetDrop = {
	id: string,
	weight: number,
}

export type EggData = {
	cost: number,
	currency: string,
	hatchablePets: { PetDrop },

	displayName: string?,
	description: string?,
	modelName: string?,
	themeColor: Color3?,
	icon: string?,
}

export type EggConfigType = {
	eggs: { [string]: EggData },
}

return EggConfig :: EggConfigType
