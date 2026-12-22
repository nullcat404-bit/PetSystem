--!strict
export type PetDrop = {
	id: string,
	weight: number,
}

export type EggData = {
	cost: number,
	hatchablePets: { PetDrop },
}

local eggs: { [string]: EggData } = {
	BasicEgg = {
		cost = 150,
		hatchablePets = {
			{ id = "dog", weight = 35 },
			{ id = "cat", weight = 35 },
			{ id = "fox", weight = 30 },
		},
	},
	GoldenEgg = {
		cost = 500,
		hatchablePets = {
			{ id = "bear", weight = 50 },
			{ id = "deer", weight = 45 },
			{ id = "dragon", weight = 5 },
		},
	},
}

return {
	promptDistance = 14,
	hatchDistance = 16,
	secondsBetweenHatches = 3,
	eggs = eggs,
}
