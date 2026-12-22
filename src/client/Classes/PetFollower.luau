--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local FollowVisuals = require(ReplicatedStorage.Config.Visuals.FollowVisuals)
local PetModel = require(script.Parent.Parent.Modules.PetModel)

local GROUND_RAY_START = Vector3.new(0, 5, 0)
local GROUND_RAY = Vector3.new(0, -30, 0)

local groundParams = RaycastParams.new()
groundParams.FilterType = Enum.RaycastFilterType.Include
groundParams.FilterDescendantsInstances = { Workspace:WaitForChild("Map") }

local PetFollower = {}
PetFollower.__index = PetFollower

local function findGround(position: Vector3): Vector3
	local result = Workspace:Raycast(position + GROUND_RAY_START, GROUND_RAY, groundParams)
	return if result then result.Position else position
end

local function getStep(speed: number, deltaTime: number): number
	return 1 - math.exp(-speed * deltaTime)
end

function PetFollower.new(petId: string)
	return setmetatable({
		_model = PetModel.Create(petId),
		_cframe = nil :: CFrame?,
		_hops = 0,
	}, PetFollower)
end

export type PetFollower = typeof(PetFollower.new(""))

function PetFollower.Update(self: PetFollower, ownerCFrame: CFrame, sideOffset: number, deltaTime: number)
	local place = ownerCFrame * Vector3.new(sideOffset, 0, FollowVisuals.distanceBehind)
	local target = findGround(place) + Vector3.new(0, FollowVisuals.height, 0)
	local current = self._cframe or CFrame.new(target) * ownerCFrame.Rotation

	local distance = target - current.Position
	local isWalking = distance.Magnitude > FollowVisuals.stopDistance
	local hops = self._hops + FollowVisuals.hopsPerSecond * deltaTime
	self._hops = if isWalking then hops else math.min(hops, math.ceil(self._hops))

	local flatDirection = distance * Vector3.new(1, 0, 1)
	local lookDirection = if isWalking and flatDirection.Magnitude > 0 then flatDirection else ownerCFrame.LookVector
	local position = current.Position:Lerp(target, getStep(FollowVisuals.followSpeed, deltaTime))
	local facing = CFrame.lookAt(Vector3.zero, lookDirection)
	local rotation = current.Rotation:Lerp(facing, getStep(FollowVisuals.turnSpeed, deltaTime))
	self._cframe = CFrame.new(position) * rotation

	local hop = math.abs(math.sin(self._hops * math.pi)) * FollowVisuals.hopHeight
	self._model:PivotTo(CFrame.new(position + Vector3.new(0, hop, 0)) * rotation)
	self._model.Parent = Workspace
end

function PetFollower.Hide(self: PetFollower)
	self._model.Parent = nil
end

function PetFollower.Destroy(self: PetFollower)
	self._model:Destroy()
end

return PetFollower
