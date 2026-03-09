local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Knit = require(ReplicatedStorage.Packages.knit)

local EggConfig = require(ReplicatedStorage.Config.Data.EggConfig)

local HUDController = { Name = "HUDController" }

type HUDController = typeof(HUDController) & {
	Player: Player,
}

function HUDController:KnitStart()
	self.Player = Players.LocalPlayer
	local PlayerGui = self.Player:WaitForChild("PlayerGui")

	local EconomyService = Knit.GetService("EconomyService")

	EconomyService.coins:Observe(function(newCoins: number)
		print(`[HUDController] Las monedas de {self.Player.Name} cambiaron a: {newCoins}`)
	end)

	EconomyService.gems:Observe(function(newGems: number)
		print(`[HUDController] Las gemas de {self.Player.Name} cambiaron a: {newGems}`)
	end)
end

Knit.CreateController(HUDController)

return HUDController
