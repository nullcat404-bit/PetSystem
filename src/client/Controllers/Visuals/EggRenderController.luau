--!strict
local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Streamable = require(ReplicatedStorage.Packages.streamable).Streamable
local Trove = require(ReplicatedStorage.Packages.trove)

local Egg = require(script.Parent.Parent.Parent.Classes.Egg)
local EggConfig = require(ReplicatedStorage.Config.Data.EggConfig)
local EggController = require(script.Parent.Parent.EggController)
local EggOddsUIController = require(script.Parent.Parent.UI.EggOddsUIController)
local EggVisuals = require(ReplicatedStorage.Config.Visuals.EggVisuals)
local NumberUtils = require(ReplicatedStorage.Modules.NumberUtils)
local UITexts = require(ReplicatedStorage.Config.Visuals.UITexts)

type Trove = typeof(Trove.new())

local BASE_NAME = "Base"
local PROMPT_HOLD_SECONDS = 0.3

local EggRenderController = {
	Name = "EggRenderController",
}

export type EggRenderController = typeof(EggRenderController)

local function addPrompt(egg: Egg.Egg)
	local prompt = Instance.new("ProximityPrompt")
	prompt.ObjectText = EggVisuals[egg.Id].displayName
	prompt.ActionText = string.format(UITexts.hatchAction, NumberUtils.AddCommas(EggConfig.eggs[egg.Id].cost))
	prompt.HoldDuration = PROMPT_HOLD_SECONDS
	prompt.MaxActivationDistance = EggConfig.promptDistance
	prompt.RequiresLineOfSight = false
	prompt.Triggered:Connect(function()
		EggController:RequestHatch(egg)
	end)
	prompt.Parent = egg.Body
end

local function setupStand(stand: Instance, eggId: string)
	Streamable.new(stand, BASE_NAME):Observe(function(base: BasePart, trove: Trove)
		local egg = Egg.new(eggId, base)
		addPrompt(egg)
		trove:Add(egg.Body)
		trove:Add(EggOddsUIController:CreatePanel(egg))
	end)
end

function EggRenderController.KnitStart(_self: EggRenderController)
	for eggId in EggConfig.eggs do
		CollectionService:GetInstanceAddedSignal(eggId):Connect(function(stand)
			setupStand(stand, eggId)
		end)
		for _, stand in CollectionService:GetTagged(eggId) do
			setupStand(stand, eggId)
		end
	end
end

return EggRenderController
