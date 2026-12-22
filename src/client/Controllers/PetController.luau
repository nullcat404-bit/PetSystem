--!strict
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local Attributes = require(ReplicatedStorage.Modules.Attributes)
local FollowVisuals = require(ReplicatedStorage.Config.Visuals.FollowVisuals)
local PetFollower = require(script.Parent.Parent.Classes.PetFollower)

type Team = { PetFollower.PetFollower }

local PET_ID_PATTERN = "[^,]+"

local PetController = {
	Name = "PetController",
	_teams = {} :: { [Player]: Team },
	_isVisible = true,
}

export type PetController = typeof(PetController)

local function removeTeam(player: Player)
	local team: Team? = PetController._teams[player]
	if team then
		for _, pet in team do
			pet:Destroy()
		end
		PetController._teams[player] = nil
	end
end

local function createTeam(player: Player)
	removeTeam(player)
	local petIds = player:GetAttribute(Attributes.EquippedPets)
	if typeof(petIds) ~= "string" then
		return
	end

	local team: Team = {}
	for petId in string.gmatch(petIds, PET_ID_PATTERN) do
		table.insert(team, PetFollower.new(petId))
	end
	PetController._teams[player] = team
end

local function updateTeam(player: Player, team: Team, deltaTime: number)
	local character = player.Character
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	for index, pet in team do
		if PetController._isVisible and root and root:IsA("BasePart") then
			local sideOffset = (index - (#team + 1) / 2) * FollowVisuals.distanceBetweenPets
			pet:Update(root.CFrame, sideOffset, deltaTime)
		else
			pet:Hide()
		end
	end
end

local function watchPlayer(player: Player)
	player:GetAttributeChangedSignal(Attributes.EquippedPets):Connect(function()
		createTeam(player)
	end)
	createTeam(player)
end

function PetController.SetVisible(self: PetController, visible: boolean)
	self._isVisible = visible
end

function PetController.KnitStart(self: PetController)
	Players.PlayerAdded:Connect(watchPlayer)
	Players.PlayerRemoving:Connect(removeTeam)
	for _, player in Players:GetPlayers() do
		watchPlayer(player)
	end

	RunService.PreRender:Connect(function(deltaTime)
		for player, team in self._teams do
			updateTeam(player, team, deltaTime)
		end
	end)
end

return PetController
