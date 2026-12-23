--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Interface = require(script.Parent.Parent.Modules.Interface)
local PetConfig = require(ReplicatedStorage.Config.Data.PetConfig)
local PetModel = require(script.Parent.Parent.Modules.PetModel)
local PetVisuals = require(ReplicatedStorage.Config.Visuals.PetVisuals)
local UITexts = require(ReplicatedStorage.Config.Visuals.UITexts)

local CONFIRM_SECONDS = 2

local PetCard = {}
PetCard.__index = PetCard

function PetCard.new(petId: string, parent: Instance)
	local button = Interface.Clone("PetCard")
	assert(button:IsA("TextButton"), "[PetCard] PetCard is not a TextButton")

	local rarityColor = PetVisuals.rarityColors[PetConfig.pets[petId].rarity]
	local nameLabel = Interface.GetLabel(button, "PetName")
	nameLabel.Text = PetVisuals.pets[petId].displayName
	nameLabel.TextColor3 = rarityColor
	Interface.GetStroke(button, "Stroke").Color = rarityColor
	Interface.GetLabel(button, "Multiplier").Text = string.format(UITexts.multiplier, PetConfig.pets[petId].multiplier)

	local viewport = Interface.GetGui(button, "PetViewport")
	if viewport:IsA("ViewportFrame") then
		PetModel.ShowInViewport(viewport, petId)
	end
	button.Parent = parent

	return setmetatable({
		Button = button,
		_isConfirming = false,
	}, PetCard)
end

export type PetCard = typeof(PetCard.new("", Instance.new("Frame")))

function PetCard.SetEquipped(self: PetCard, isEquipped: boolean)
	Interface.GetLabel(self.Button, "Equipped").Visible = isEquipped
	self.Button.LayoutOrder = if isEquipped then 0 else 1
end

function PetCard.IsEquipped(self: PetCard): boolean
	return Interface.GetLabel(self.Button, "Equipped").Visible
end

function PetCard.OnRelease(self: PetCard, callback: () -> ())
	local button = Interface.GetButton(self.Button, "Release")
	local label = Interface.GetLabel(button, "Label")
	button.Activated:Connect(function()
		if self._isConfirming then
			callback()
			return
		end

		self._isConfirming = true
		label.Text = UITexts.confirmRelease
		task.wait(CONFIRM_SECONDS)
		self._isConfirming = false
		label.Text = UITexts.release
	end)
end

function PetCard.Destroy(self: PetCard)
	self.Button:Destroy()
end

return PetCard
