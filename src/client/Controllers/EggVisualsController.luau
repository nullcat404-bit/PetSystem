local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterPlayer = game:GetService("StarterPlayer")

local Egg = require(StarterPlayer.StarterPlayerScripts.Classes.Egg)
local StreamableModule = require(ReplicatedStorage.Packages.streamable)
local Trove = require(ReplicatedStorage.Packages.trove)
local Streamable = StreamableModule.Streamable
local Knit = require(ReplicatedStorage.Packages.knit)

local EggConfig = require(ReplicatedStorage.Config.Data.EggConfig)
local EggVisuals = require(ReplicatedStorage.Config.VIsuals.EggVisuals)

local EggRenderController = Knit.CreateController({ Name = "EggVisualsControllers" })

type EggVisualsControllers = typeof(EggRenderController) & {
	Player: Player,
	_trove: typeof(Trove.new()),
}

function EggRenderController.KnitStart(self: EggVisualsControllers)
	self.Player = Players.LocalPlayer
	self._trove = Trove.new()
end

function EggRenderController._setupBuyPrompt(self: EggVisualsControllers) end

return EggRenderController
