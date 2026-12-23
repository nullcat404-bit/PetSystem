--!strict
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local Attributes = require(ReplicatedStorage.Modules.Attributes)
local Interface = require(script.Parent.Parent.Parent.Modules.Interface)
local NumberUtils = require(ReplicatedStorage.Modules.NumberUtils)
local SoundConfig = require(ReplicatedStorage.Config.Visuals.SoundConfig)
local SoundPlayer = require(ReplicatedStorage.Modules.SoundPlayer)

local COUNT_TWEEN = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local MESSAGE_SECONDS = 2

local HUDController = {
	Name = "HUDController",
	_gui = Interface.CloneScreen("Hud"),
	_shownCoins = Instance.new("NumberValue"),
	_messageCount = 0,
	_coins = nil :: number?,
	_coinStreak = 0,
	_lastCoinTime = 0,
}

export type HUDController = typeof(HUDController)

local function getStreakSpeed(streak: number): number
	return 1 + math.min(streak, SoundConfig.coinStreakMax) * SoundConfig.coinStreakStep
end

function HUDController.GetPetsButton(self: HUDController): TextButton
	return Interface.GetButton(self._gui, "PetsButton")
end

function HUDController.SetVisible(self: HUDController, visible: boolean)
	self._gui.Enabled = visible
end

function HUDController.ShowMessage(self: HUDController, text: string)
	SoundPlayer.Play(SoundConfig.error)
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

function HUDController._playCoinSound(self: HUDController, coins: number)
	local previous = self._coins
	self._coins = coins
	if not previous or coins == previous then
		return
	end
	if coins < previous then
		SoundPlayer.Play(SoundConfig.purchase)
		return
	end

	local isStreak = os.clock() - self._lastCoinTime < SoundConfig.coinStreakSeconds
	self._coinStreak = if isStreak then self._coinStreak + 1 else 0
	self._lastCoinTime = os.clock()
	SoundPlayer.Play(SoundConfig.coin, getStreakSpeed(self._coinStreak))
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
			self:_playCoinSound(coins)
			TweenService:Create(self._shownCoins, COUNT_TWEEN, { Value = coins }):Play()
		end
	end
	player:GetAttributeChangedSignal(Attributes.Coins):Connect(updateCoins)
	updateCoins()
	self._gui.Parent = player:WaitForChild("PlayerGui")
	SoundPlayer.Preload()
end

return HUDController
