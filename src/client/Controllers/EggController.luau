local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Knit = require(ReplicatedStorage.Packages.knit)

local PetClass = require(script.Parent.Parent.Classes.Pet)

type ControllerProperties = {
	Player: Player,
	EggService: any,
}
type EggController = typeof(Knit.CreateController(...)) & ControllerProperties

local EggController = Knit.CreateController({ Name = "EggController" })

function EggController.KnitStart(self: EggController)
	self.Player = Players.LocalPlayer

	self.EggService = Knit.GetService("EggService")
end

function EggController.RequestBuyPet(self: EggController, eggId: string)
	print("Request buy pet: " .. eggId)

	self.EggService
		:RequestBuyPet(eggId)
		:andThen(function(success: boolean)
			if success then
				print("Compra exitosa")
			else
				warn("El servidor rechazó la compra")
			end
		end)
		:catch(function(err)
			warn("Error en la comunicación: " .. tostring(err))
		end)
end
return EggController
