local ReplicatedStorage = game:GetService("ReplicatedStorage")

local DataService = require(script.Parent.DataService)
local Knit = require(ReplicatedStorage.Packages.knit)

local EconomyService = {
	Name = "EconomyService",
	Client = { coins = Knit.CreateProperty(0), gems = Knit.CreateProperty(0) },
}

type currencyType = "coins" | "gems"
export type EconomyService = typeof(EconomyService)

function EconomyService:KnitStart() end

function EconomyService.SyncEconomyToClient(self: EconomyService, player: Player)
	local profile = DataService:GetProfile(player)
	if not profile then
		return
	end
	self.Client.coins:SetFor(player, profile.Data.coins)
	self.Client.gems:SetFor(player, profile.Data.gems)
end

function EconomyService.UpdateCurrency(self: EconomyService, player: Player, currencyType: currencyType, amount: number)
	local profile = DataService:GetProfile(player)
	print(currencyType)
	if not profile then
		return
	end
	profile.Data[currencyType] += amount

	self.Client[currencyType]:SetFor(player, profile.Data[currencyType])
end

Knit.CreateService(EconomyService)

return EconomyService
