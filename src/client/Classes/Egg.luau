--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local EggVisuals = require(ReplicatedStorage.Config.Visuals.EggVisuals)

local Egg = {}
Egg.__index = Egg

local function getEggObject(id: string): BasePart
	assert(EggVisuals.eggs[id], "[Egg] Egg visuals with id " .. id .. " not found")

	local eggObjectFolder = ReplicatedStorage:WaitForChild("Assets"):WaitForChild("Eggs")
	local eggObject = eggObjectFolder:WaitForChild(id)
	assert(eggObject:IsA("BasePart"), "[Egg] Egg object with id " .. id .. " is not a BasePart")

	return eggObject
end

function Egg.new(id: string)
	local self = setmetatable({
		Id = id,
		Object = getEggObject(id),
	}, Egg)

	return self
end

export type Egg = typeof(Egg.new(""))

function Egg._setEggHatchGui(self: Egg) end

return Egg
