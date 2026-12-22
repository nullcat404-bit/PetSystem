local Knit = require(script.Parent.Modules.Knit)

for _, module in script.Parent.Controllers:GetDescendants() do
	if module:IsA("ModuleScript") then
		Knit.CreateController(require(module))
	end
end

Knit.Start({ ServicePromises = false }):catch(warn)
