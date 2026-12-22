--!strict
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Egg = require(script.Parent.Parent.Parent.Classes.Egg)
local EggConfig = require(ReplicatedStorage.Config.Data.EggConfig)
local Interface = require(script.Parent.Parent.Parent.Modules.Interface)
local PetConfig = require(ReplicatedStorage.Config.Data.PetConfig)
local PetModel = require(script.Parent.Parent.Parent.Modules.PetModel)
local PetRoller = require(ReplicatedStorage.Modules.PetRoller)
local PetVisuals = require(ReplicatedStorage.Config.Visuals.PetVisuals)
local UITexts = require(ReplicatedStorage.Config.Visuals.UITexts)

type EggData = EggConfig.EggData

local EggOddsUIController = {
	Name = "EggOddsUIController",
	_panels = {} :: { BillboardGui },
}

export type EggOddsUIController = typeof(EggOddsUIController)

local function createPetFrame(egg: EggData, petId: string): Instance
	local petFrame = Interface.Clone("PetFrame")
	local color = PetVisuals.rarityColors[PetConfig.pets[petId].rarity]
	petFrame.Name = petId

	local nameLabel = Interface.GetLabel(petFrame, "PetName")
	nameLabel.Text = PetVisuals.pets[petId].displayName
	nameLabel.TextColor3 = color
	Interface.GetStroke(petFrame, "UIStroke").Color = color
	Interface.GetLabel(petFrame, "WeightLabel").Text =
		string.format(UITexts.chance, math.round(PetRoller.GetChance(egg, petId) * 100))

	local viewport = Interface.GetGui(petFrame, "PetViewport")
	if viewport:IsA("ViewportFrame") then
		viewport.BackgroundTransparency = 1
		PetModel.ShowInViewport(viewport, petId)
	end
	return petFrame
end

function EggOddsUIController.CreatePanel(self: EggOddsUIController, egg: Egg.Egg): BillboardGui
	local panel = Interface.Clone("EggHatchGui")
	assert(panel:IsA("BillboardGui"), "[EggOddsUIController] EggHatchGui is not a BillboardGui")

	local config = EggConfig.eggs[egg.Id]
	local petsFrame = Interface.GetGui(panel, "Container.PetsFrame")
	for _, drop in config.hatchablePets do
		createPetFrame(config, drop.id).Parent = petsFrame
	end

	panel.AlwaysOnTop = false
	panel.Adornee = egg.Body
	panel.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
	panel.Destroying:Once(function()
		table.remove(self._panels, table.find(self._panels, panel))
	end)
	table.insert(self._panels, panel)
	return panel
end

function EggOddsUIController.SetVisible(self: EggOddsUIController, visible: boolean)
	for _, panel in self._panels do
		panel.Enabled = visible
	end
end

return EggOddsUIController
