--!strict
export type OwnedPet = {
	uid: string,
	petId: string,
	equipped: boolean,
}

export type PlayerData = {
	coins: number,
	totalEggsHatched: number,
	pets: { OwnedPet },
}

local PlayerDataTemplate: PlayerData = {
	coins = 300,
	totalEggsHatched = 0,
	pets = {},
}

return PlayerDataTemplate
