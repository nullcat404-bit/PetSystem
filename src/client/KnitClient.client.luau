local playerScripts = script.Parent
playerScripts:WaitForChild("Classes")
playerScripts:WaitForChild("Modules")
local controllers = playerScripts:WaitForChild("Controllers")

local Knit = require(playerScripts.Modules.Knit)

for _, module in controllers:GetDescendants() do
	if module:IsA("ModuleScript") then
		Knit.CreateController(require(module))
	end
end

Knit.Start({ ServicePromises = false }):catch(warn)
