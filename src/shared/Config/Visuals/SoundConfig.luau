--!strict
export type SoundData = {
	id: string,
	volume: number,
	speed: number,
	variation: number,
}

local all: { SoundData } = {}

local function sound(id: number, volume: number, speed: number?, variation: number?): SoundData
	local data = { id = `rbxassetid://{id}`, volume = volume, speed = speed or 1, variation = variation or 0 }
	table.insert(all, data)
	return data
end

local common, special, legendary = sound(9116394545, 0.9), sound(9116394876, 1), sound(9114369623, 1.1)
local reveals: { [string]: SoundData } = {
	Common = common,
	Uncommon = common,
	Rare = special,
	Epic = special,
	Legendary = legendary,
}

return {
	all = all,

	coin = sound(9126073001, 0.35, 1, 0.02),
	coinStreakSeconds = 1.2,
	coinStreakStep = 0.06,
	coinStreakMax = 10,

	purchase = sound(9113728625, 0.6),
	error = sound(15675062723, 0.6),
	click = sound(15675059323, 0.5),

	eggShake = sound(9113958797, 0.5, 0.9, 0.05),
	eggShakeStep = 0.12,
	eggBreak = sound(9113959734, 1),
	reveals = reveals,

	equip = sound(9119669065, 0.7, 1.1),
	unequip = sound(9119669065, 0.6, 0.75),
	release = sound(15675081158, 0.6),
}
