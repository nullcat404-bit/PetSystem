--!strict
export type Rarity = "Common" | "Uncommon" | "Rare" | "Epic" | "Legendary"

export type PetData = {
	rarity: Rarity,
	multiplier: number,
}

local pets: { [string]: PetData } = {
	dog = { rarity = "Common", multiplier = 1.1 },
	cat = { rarity = "Common", multiplier = 1.1 },
	fox = { rarity = "Uncommon", multiplier = 1.3 },
	bear = { rarity = "Rare", multiplier = 1.8 },
	deer = { rarity = "Epic", multiplier = 2.2 },
	dragon = { rarity = "Legendary", multiplier = 3.5 },
}

return {
	maxOwned = 30,
	maxEquipped = 3,
	pets = pets,
}
