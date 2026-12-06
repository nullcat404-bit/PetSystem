--!strict

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterPlayer = game:GetService("StarterPlayer")

local AnimationSequence = {}
AnimationSequence.__index = AnimationSequence

function AnimationSequence.new()
	local self = setmetatable({}, AnimationSequence)
	return self
end

export type AnimationSequence = typeof(AnimationSequence.new())

return AnimationSequence
