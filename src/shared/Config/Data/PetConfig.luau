local ReplicatedStorage = game:GetService("ReplicatedStorage")

local PetConfig = {
	pets = {
		["dog"] = {
			displayName = "Doggy",
			icon = "rbxassetid://11111111",
			modelName = "Doggy",
			rarity = "Common",

			strength = 5,
			speed = 14,
			multiplier = 1.1,
		},

		["cat"] = {
			displayName = "Cat",
			icon = "rbxassetid://22222222",
			modelName = "Cat",
			rarity = "Common",

			strength = 5,
			speed = 15,
			multiplier = 1.1,
		},

		["fox"] = {
			displayName = "Fox",
			icon = "rbxassetid://44444444",
			modelName = "Fox",
			rarity = "Uncommon",

			strength = 8,
			speed = 18,
			multiplier = 1.3,
		},

		["bear"] = {
			displayName = "Bear",
			icon = "rbxassetid://55555555",
			modelName = "Bear",
			rarity = "Rare",

			strength = 15,
			speed = 12,
			multiplier = 1.8,
		},

		["deer"] = {
			displayName = "Deer",
			icon = "rbxassetid://66666666",
			modelName = "Deer",
			rarity = "Epic",

			strength = 25,
			speed = 22,
			multiplier = 2.2,
		},

		["dragon"] = {
			displayName = "Dragon",
			icon = "rbxassetid://33333333",
			modelName = "Dragon",
			rarity = "Legendary",

			strength = 150,
			speed = 45,
			multiplier = 3.5,
		},
	},
}

export type PetData = {
	displayName: string,
	icon: string,
	modelName: string,
	rarity: string,

	strength: number,
	speed: number,
	multiplier: number,
}

export type PetConfigType = {
	pets: { [string]: PetData },
}

return PetConfig :: PetConfigType
