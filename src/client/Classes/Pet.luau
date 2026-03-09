--!strict

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterPlayer = game:GetService("StarterPlayer")

local AnimationSequence = {}
AnimationSequence.__index = AnimationSequence

type self = {}
export type AnimationSequence = typeof(setmetatable({} :: self, AnimationSequence))

function AnimationSequence.new()
	local self = setmetatable({} :: self, AnimationSequence) :: any
	return self
end

return AnimationSequence
