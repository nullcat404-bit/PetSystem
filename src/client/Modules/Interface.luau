--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local PATH_SEPARATOR = "."

local templates = ReplicatedStorage:WaitForChild("Assets"):WaitForChild("UI")

local Interface = {}

local function find(root: Instance, path: string): Instance
	local current = root
	for _, name in string.split(path, PATH_SEPARATOR) do
		current = current:WaitForChild(name)
	end
	return current
end

function Interface.Clone(name: string): Instance
	return templates:WaitForChild(name):Clone()
end

function Interface.CloneScreen(name: string): ScreenGui
	local screen = Interface.Clone(name)
	assert(screen:IsA("ScreenGui"), `[Interface] {name} is not a ScreenGui`)
	return screen
end

function Interface.GetGui(root: Instance, path: string): GuiObject
	local gui = find(root, path)
	assert(gui:IsA("GuiObject"), `[Interface] {path} is not a GuiObject`)
	return gui
end

function Interface.GetLabel(root: Instance, path: string): TextLabel
	local label = find(root, path)
	assert(label:IsA("TextLabel"), `[Interface] {path} is not a TextLabel`)
	return label
end

function Interface.GetButton(root: Instance, path: string): TextButton
	local button = find(root, path)
	assert(button:IsA("TextButton"), `[Interface] {path} is not a TextButton`)
	return button
end

function Interface.GetStroke(root: Instance, path: string): UIStroke
	local stroke = find(root, path)
	assert(stroke:IsA("UIStroke"), `[Interface] {path} is not a UIStroke`)
	return stroke
end

return Interface
