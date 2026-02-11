local PlayerDataTemplate = {
	coins = 0,
	gems = 0,

	totalEggsHatched = 0,
	totalPlaytime = 0,

	pets = {},

	equippedPets = {},
	petIndex = {},

	maxStorage = 50,
	maxEquipped = 3,

	autoDelete = {
		common = false,
		uncommon = false,
		rare = false,
		epic = false,
		legendary = false,
	},

	settings = {
		musicVolume = 0.5,
		sfxVolume = 0.5,
		tradeRequests = true,
	},
}

return PlayerDataTemplate
