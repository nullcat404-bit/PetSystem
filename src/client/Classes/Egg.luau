--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local EggVisuals = require(ReplicatedStorage.Config.VIsuals.EggVisuals)

local Egg = {}
Egg.__index = Egg

type self = {
	Id: string,
	Object: MeshPart,
	EggHatchGui: UIComponent,
}
export type Egg = typeof(setmetatable({} :: self, Egg))

function Egg.new(id: string): Egg
	local self = setmetatable({} :: self, Egg) :: any
	self.Id = id
	self.Object = self:_getInstance()

	return self
end

function Egg._getInstance(self: Egg): MeshPart
	local eggVisuals = self.Id and EggVisuals.eggs[self.Id]
	assert(eggVisuals, "[Egg] Egg visuals with id " .. self.Id .. " not found")

	local eggObjectFolder = ReplicatedStorage:WaitForChild("Assets"):WaitForChild("Eggs")
	local eggObject = eggObjectFolder:WaitForChild(self.Id)
	assert(eggObject, "[Egg] Egg object with id " .. self.Id .. " not found")

	return eggObject
end

function Egg._setEggHatchGui(self: Egg) end

return Egg
