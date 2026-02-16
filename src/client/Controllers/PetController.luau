local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Knit = require(game:GetService("ReplicatedStorage").Packages.knit)

local PetClass = require(script.Parent.Parent.Classes.Pet)

type ControllerProperties = {
	Player: Player,
}
type PetController = typeof(Knit.CreateController(...)) & ControllerProperties

local PetController = Knit.CreateController({ Name = "PetController" })

function PetController.KnitStart(self: PetController)
	self.Player = Players.LocalPlayer
end

return PetController
