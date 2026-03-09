local ProfileLoader = {}

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local ServerScriptService = game:GetService("ServerScriptService")

local ProfileStore = require(ServerScriptService.ServerPackages.ProfileStore)

local PlayerTemplate = require(ReplicatedStorage.Config.Data.PlayerDataTemplate)

local PlayerStore = ProfileStore.New("PlayerStore", PlayerTemplate)

if RunService:IsStudio() then
	PlayerStore = PlayerStore.Mock
end
local profiles: { [Player]: typeof(PlayerStore:StartSessionAsync()) } = {}

export type PlayerProfile = typeof(PlayerStore:StartSessionAsync())

local function PlayerAdded(player)
	local profile = PlayerStore:StartSessionAsync(tostring(player.UserId), {
		Cancel = function()
			return player.Parent ~= Players
		end,
	})

	if profile ~= nil then
		profile:AddUserId(player.UserId)
		profile:Reconcile()

		profile.OnSessionEnd:Connect(function()
			profiles[player] = nil
			player:Kick("Profile session end")
		end)

		if player.Parent == Players then
			profiles[player] = profile
			print("Profile loaded for ", player.DisplayName)
		else
			profile:EndSession()
		end
	else
		player:Kick("Profile load fail")
	end
end

for _, player in Players:GetPlayers() do
	task.spawn(PlayerAdded, player)
end

Players.PlayerAdded:Connect(PlayerAdded)

Players.PlayerRemoving:Connect(function(player)
	local profile = profiles[player]
	if profile then
		profile:EndSession()
	end
end)

function ProfileLoader.getProfile(player): PlayerProfile?
	if profiles[player] then
		return profiles[player]
	end

	local timeout = 5
	local start = os.clock()

	while not profiles[player] and (os.clock() - start) < timeout do
		task.wait(0.1)
	end

	return profiles[player]
end

return ProfileLoader
