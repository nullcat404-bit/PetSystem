--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Red = require(ReplicatedStorage.Packages.Red)
local Guard = require(ReplicatedStorage.Packages.guard) :: any

local Net = {
	Lifecycle = {
		PlayerReady = Red.SharedEvent("PlayerReady", function()
			return
		end),
	},

	Match = {
		MakeChoice = Red.SharedEvent("MakeChoice", function(choice): string
			return Guard.String(choice)
		end),
	},

	UI = {
		ShowChoiceSelectionUI = Red.SharedEvent("ShowChoiceSelectionUI", function()
			return
		end),
	},
}

return Net
