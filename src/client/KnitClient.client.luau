local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Knit = require(ReplicatedStorage.Packages.knit)
local Loader = require(ReplicatedStorage.Packages.loader)

local StarterPlayerScripts = script.Parent
local Controllers = StarterPlayerScripts:WaitForChild("Controllers")

Loader.LoadDescendants(Controllers)

Knit.Start()
	:andThen(function()
		print("Knit Client initialized")
	end)
	:catch(warn)
