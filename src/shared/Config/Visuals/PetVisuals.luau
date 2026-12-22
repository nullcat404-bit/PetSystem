--!strict
export type PetVisual = {
	displayName: string,
	modelName: string,
}

local rarityColors: { [string]: Color3 } = {
	Common = Color3.fromRGB(200, 200, 200),
	Uncommon = Color3.fromRGB(50, 205, 50),
	Rare = Color3.fromRGB(0, 191, 255),
	Epic = Color3.fromRGB(190, 80, 255),
	Legendary = Color3.fromRGB(255, 215, 0),
}

local pets: { [string]: PetVisual } = {
	dog = { displayName = "Doggy", modelName = "Doggy" },
	cat = { displayName = "Cat", modelName = "Cat" },
	fox = { displayName = "Fox", modelName = "Fox" },
	bear = { displayName = "Bear", modelName = "Bear" },
	deer = { displayName = "Deer", modelName = "Deer" },
	dragon = { displayName = "Dragon", modelName = "Dragon" },
}

return {
	rarityColors = rarityColors,
	pets = pets,
}
