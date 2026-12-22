--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Attributes = require(ReplicatedStorage.Modules.Attributes)
local DataService = require(script.Parent.DataService)

local EconomyService = {
	Name = "EconomyService",
	Client = {},
}

export type EconomyService = typeof(EconomyService)

function EconomyService.AddCoins(_self: EconomyService, player: Player, amount: number)
	local data = DataService:GetData(player)
	if not data then
		return
	end
	data.coins += amount
	player:SetAttribute(Attributes.Coins, data.coins)
end

function EconomyService.TrySpend(self: EconomyService, player: Player, amount: number): boolean
	local data = DataService:GetData(player)
	if not data or data.coins < amount then
		return false
	end
	self:AddCoins(player, -amount)
	return true
end

function EconomyService.KnitInit(self: EconomyService)
	DataService.PlayerLoaded:Connect(function(player: Player)
		self:AddCoins(player, 0)
	end)
end

return EconomyService
