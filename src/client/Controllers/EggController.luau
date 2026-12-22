--!strict
local Egg = require(script.Parent.Parent.Classes.Egg)
local Knit = require(script.Parent.Parent.Modules.Knit)

type EggServiceClient = {
	Hatch: (self: EggServiceClient, eggId: string) -> (string?, string?),
}

local EggController = {
	Name = "EggController",
}

export type EggController = typeof(EggController)

local EggService: EggServiceClient

function EggController.RequestHatch(_self: EggController, egg: Egg.Egg)
	local petId, problem = EggService:Hatch(egg.Id)
	print("[EggController]", egg.Id, petId or problem)
end

function EggController.KnitInit(_self: EggController)
	EggService = Knit.GetService("EggService")
end

return EggController
