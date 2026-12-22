--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local EggConfig = require(ReplicatedStorage.Config.Data.EggConfig)

type EggData = EggConfig.EggData

local PetRoller = {}

local function getTotalWeight(egg: EggData): number
	local total = 0
	for _, drop in egg.hatchablePets do
		total += drop.weight
	end
	return total
end

function PetRoller.GetChance(egg: EggData, petId: string): number
	for _, drop in egg.hatchablePets do
		if drop.id == petId then
			return drop.weight / getTotalWeight(egg)
		end
	end
	return 0
end

function PetRoller.Roll(egg: EggData, randomNumber: number): string
	local remaining = randomNumber * getTotalWeight(egg)
	for _, drop in egg.hatchablePets do
		remaining -= drop.weight
		if remaining < 0 then
			return drop.id
		end
	end
	return egg.hatchablePets[#egg.hatchablePets].id
end

return PetRoller
