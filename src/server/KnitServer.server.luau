local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Knit = require(ReplicatedStorage.Packages.knit)

for _, module in script.Parent.Services:GetChildren() do
	Knit.CreateService(require(module))
end

Knit.Start():catch(warn)
