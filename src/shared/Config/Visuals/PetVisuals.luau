local PetVisuals = {}

PetVisuals.rarityColors = {
	common = Color3.fromRGB(200, 200, 200),
	rare = Color3.fromRGB(0, 150, 255),
	legendary = Color3.fromRGB(255, 200, 0),
}

PetVisuals.pets = {
	["dog"] = {
		displayName = "Doggy",
		modelName = "DogModel",
		textureId = "rbxassetid://...",
		icon = "rbxassetid://...",
	},
	["dragon"] = {
		displayName = "Green Dragon",
		modelName = "DragonModel",
		textureId = "rbxassetid://...",
		icon = "rbxassetid://...",
	},
}

return PetVisuals
