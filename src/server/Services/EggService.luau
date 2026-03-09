local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Knit = require(ReplicatedStorage.Packages.knit)

local EggService = {
	Name = "EggService",
	Client = {},
}

export type EggService = typeof(EggService)

function EggService:KnitStart()
end

function EggService.Client:RequestBuyPet(player: Player, eggId: string): boolean
	print("El jugador " .. player.Name .. " quiere comprar el huevo: " .. eggId)
	return true
end

Knit.CreateService(EggService)

return EggService
