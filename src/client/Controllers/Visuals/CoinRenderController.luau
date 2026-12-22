--!strict
local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local CoinConfig = require(ReplicatedStorage.Config.Data.CoinConfig)

local COIN_TAG = "Coin"

local CoinRenderController = {
	Name = "CoinRenderController",
}

export type CoinRenderController = typeof(CoinRenderController)

local function turnCoins()
	local turns = Workspace:GetServerTimeNow() * CoinConfig.turnsPerSecond
	local rotation = CFrame.Angles(0, turns % 1 * math.pi * 2, 0)
	for _, coin in CollectionService:GetTagged(COIN_TAG) do
		if coin:IsA("Model") and coin:IsDescendantOf(Workspace) then
			coin:PivotTo(CFrame.new(coin:GetPivot().Position) * rotation)
		end
	end
end

function CoinRenderController.KnitStart(_self: CoinRenderController)
	RunService.PreRender:Connect(turnCoins)
end

return CoinRenderController
