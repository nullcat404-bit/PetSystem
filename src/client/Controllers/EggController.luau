--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Egg = require(script.Parent.Parent.Classes.Egg)
local HatchCinematicController = require(script.Parent.HatchCinematicController)
local HUDController = require(script.Parent.UI.HUDController)
local Knit = require(script.Parent.Parent.Modules.Knit)
local UITexts = require(ReplicatedStorage.Config.Visuals.UITexts)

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
	if petId then
		HatchCinematicController:Play(egg, petId)
		return
	end

	local message = if problem then UITexts.hatchProblems[problem] else nil
	if message then
		HUDController:ShowMessage(message)
	end
end

function EggController.KnitInit(_self: EggController)
	EggService = Knit.GetService("EggService")
end

return EggController
