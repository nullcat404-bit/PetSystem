local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ContextActionService = game:GetService("ContextActionService")

local InputController = {}

InputController.Actions = {
	["Hit"] = {
		Inputs = {
			Enum.UserInputType.MouseButton1,
			Enum.KeyCode.ButtonR2,
			Enum.UserInputType.Touch,
		},
		Title = "Hit with hammer",
	},
}

InputController.AxisName = "InputController"
InputController.AxisExtensions = {}

function InputController.AxisPrepare() end

function InputController.AxisStarted() end

return InputController
