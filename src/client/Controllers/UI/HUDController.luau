--!strict
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local Attributes = require(ReplicatedStorage.Modules.Attributes)
local Interface = require(script.Parent.Parent.Parent.Modules.Interface)
local NumberUtils = require(ReplicatedStorage.Modules.NumberUtils)

local COUNT_TWEEN = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local MESSAGE_SECONDS = 2

local HUDController = {
	Name = "HUDController",
	_gui = Interface.CloneScreen("Hud"),
	_shownCoins = Instance.new("NumberValue"),
	_messageCount = 0,
}

export type HUDController = typeof(HUDController)

function HUDController.GetPetsButton(self: HUDController): TextButton
	return Interface.GetButton(self._gui, "PetsButton")
end

function HUDController.SetVisible(self: HUDController, visible: boolean)
	self._gui.Enabled = visible
end

function HUDController.ShowMessage(self: HUDController, text: string)
	self._messageCount += 1
	local messageNumber = self._messageCount

	local label = Interface.GetLabel(self._gui, "Message")
	label.Text = text
	label.Visible = true
	task.delay(MESSAGE_SECONDS, function()
		if self._messageCount == messageNumber then
			label.Visible = false
		end
	end)
end

function HUDController.KnitStart(self: HUDController)
	local player = Players.LocalPlayer
	local amountLabel = Interface.GetLabel(self._gui, "CoinFrame.Amount")
	self._shownCoins.Changed:Connect(function(coins)
		amountLabel.Text = NumberUtils.AddCommas(coins)
	end)

	local function updateCoins()
		local coins = player:GetAttribute(Attributes.Coins)
		if typeof(coins) == "number" then
			TweenService:Create(self._shownCoins, COUNT_TWEEN, { Value = coins }):Play()
		end
	end
	player:GetAttributeChangedSignal(Attributes.Coins):Connect(updateCoins)
	updateCoins()
	self._gui.Parent = player:WaitForChild("PlayerGui")
end

return HUDController
