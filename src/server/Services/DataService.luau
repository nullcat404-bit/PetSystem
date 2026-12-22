--!strict
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local ServerScriptService = game:GetService("ServerScriptService")

local ProfileStore = require(ServerScriptService.ServerPackages.ProfileStore)

local PlayerDataTemplate = require(ReplicatedStorage.Config.Data.PlayerDataTemplate)

type PlayerData = PlayerDataTemplate.PlayerData

local STORE_NAME = "PlayerStore"
local LOAD_FAILED_MESSAGE = "Your data could not load, please rejoin."
local SESSION_ENDED_MESSAGE = "Your data was loaded in another server, please rejoin."

local LiveStore = ProfileStore.New(STORE_NAME, PlayerDataTemplate)
local PlayerStore = if RunService:IsStudio() then LiveStore.Mock else LiveStore

type PlayerProfile = typeof(assert(PlayerStore:StartSessionAsync("", {})))

local loadedEvent = Instance.new("BindableEvent")

local DataService = {
	Name = "DataService",
	Client = {},
	PlayerLoaded = loadedEvent.Event,
	_profiles = {} :: { [Player]: PlayerProfile },
}

export type DataService = typeof(DataService)

local function loadPlayer(player: Player)
	local profile = PlayerStore:StartSessionAsync(tostring(player.UserId), {
		Cancel = function()
			return player.Parent ~= Players
		end,
	})
	if not profile then
		player:Kick(LOAD_FAILED_MESSAGE)
		return
	end

	profile:AddUserId(player.UserId)
	profile:Reconcile()
	profile.OnSessionEnd:Connect(function()
		DataService._profiles[player] = nil
		player:Kick(SESSION_ENDED_MESSAGE)
	end)

	if player.Parent ~= Players then
		profile:EndSession()
		return
	end
	DataService._profiles[player] = profile
	loadedEvent:Fire(player)
end

local function releasePlayer(player: Player)
	local profile: PlayerProfile? = DataService._profiles[player]
	if profile then
		profile:EndSession()
	end
end

function DataService.GetData(self: DataService, player: Player): PlayerData?
	local profile: PlayerProfile? = self._profiles[player]
	return if profile then profile.Data else nil
end

function DataService.KnitStart(_self: DataService)
	Players.PlayerAdded:Connect(loadPlayer)
	Players.PlayerRemoving:Connect(releasePlayer)
	for _, player in Players:GetPlayers() do
		task.spawn(loadPlayer, player)
	end
end

return DataService
