local ReplicatedStorage = game:GetService("ReplicatedStorage")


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

return EggService
