--!strict
local Players = game:GetService("Players")
local ProximityPromptService = game:GetService("ProximityPromptService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

local Egg = require(script.Parent.Parent.Classes.Egg)
local EggOddsUIController = require(script.Parent.UI.EggOddsUIController)
local EggVisuals = require(ReplicatedStorage.Config.Visuals.EggVisuals)
local HatchVisuals = require(ReplicatedStorage.Config.Visuals.HatchVisuals)
local HUDController = require(script.Parent.UI.HUDController)
local Interface = require(script.Parent.Parent.Modules.Interface)
local InventoryUIController = require(script.Parent.UI.InventoryUIController)
local PetConfig = require(ReplicatedStorage.Config.Data.PetConfig)
local PetController = require(script.Parent.PetController)
local PetModel = require(script.Parent.Parent.Modules.PetModel)
local PetVisuals = require(ReplicatedStorage.Config.Visuals.PetVisuals)
local SoundConfig = require(ReplicatedStorage.Config.Visuals.SoundConfig)
local SoundPlayer = require(ReplicatedStorage.Modules.SoundPlayer)

type Egg = Egg.Egg

local MIN_SCALE = 0.05

local HatchCinematicController = {
	Name = "HatchCinematicController",
	_gui = Interface.CloneScreen("HatchGui"),
}

export type HatchCinematicController = typeof(HatchCinematicController)

local function playAndWait(instance: Instance, info: TweenInfo, goal: { [string]: unknown })
	local tween = TweenService:Create(instance, info, goal)
	tween:Play()
	tween.Completed:Wait()
end

local function tweenNumber(goal: number, info: TweenInfo, onStep: (value: number) -> ())
	local number = Instance.new("NumberValue")
	number.Changed:Connect(onStep)
	playAndWait(number, info, { Value = goal })
	number:Destroy()
end

local function setCharacterVisible(visible: boolean)
	local character = Players.LocalPlayer.Character
	if not character then
		return
	end
	for _, part in character:GetDescendants() do
		if part:IsA("BasePart") then
			part.LocalTransparencyModifier = if visible then 0 else 1
		end
	end
end

local function getCameraCFrame(egg: Egg): CFrame
	local center = egg.RestCFrame.Position
	local offset = egg.RestCFrame.LookVector * HatchVisuals.cameraDistance + Vector3.new(0, HatchVisuals.cameraHeight, 0)
	return CFrame.lookAt(center + offset, center)
end

local function shakeEgg(egg: Egg)
	for shake = 1, HatchVisuals.shakes do
		local side = if shake % 2 == 0 then 1 else -1
		local angle = math.rad(HatchVisuals.shakeDegrees * shake) * side
		SoundPlayer.Play(SoundConfig.eggShake, 1 + SoundConfig.eggShakeStep * (shake - 1))
		tweenNumber(angle, HatchVisuals.shakeTween, function(value)
			egg:Tilt(value)
		end)
		task.wait(HatchVisuals.secondsBetweenShakes)
	end
end

local function burst(egg: Egg)
	local attachment = Instance.new("Attachment")
	attachment.Position = egg.RestCFrame.Position
	attachment.Parent = Workspace.Terrain

	local particles = Instance.new("ParticleEmitter")
	particles.Enabled = false
	particles.Color = ColorSequence.new(EggVisuals[egg.Id].themeColor)
	particles.Size = NumberSequence.new(HatchVisuals.particleSize, 0)
	particles.Speed = HatchVisuals.particleSpeed
	particles.Lifetime = HatchVisuals.particleLifetime
	particles.Acceleration = HatchVisuals.particleGravity
	particles.SpreadAngle = Vector2.new(180, 180)
	particles.Parent = attachment
	particles:Emit(HatchVisuals.particleAmount)
	task.delay(HatchVisuals.particleLifetime.Max, attachment.Destroy, attachment)
end

local function growPet(pet: Model, target: CFrame)
	pet:ScaleTo(MIN_SCALE)
	pet:PivotTo(target)
	pet.Parent = Workspace
	tweenNumber(1, HatchVisuals.petTween, function(value)
		pet:ScaleTo(math.max(value * HatchVisuals.petScale, MIN_SCALE))
		pet:PivotTo(target * CFrame.Angles(0, (1 - value) * HatchVisuals.petTurns * math.pi * 2, 0))
	end)
end

function HatchCinematicController._showPetText(self: HatchCinematicController, petId: string)
	local rarity = PetConfig.pets[petId].rarity
	local nameLabel = Interface.GetLabel(self._gui, "PetName")
	local rarityLabel = Interface.GetLabel(self._gui, "Rarity")
	nameLabel.Text = PetVisuals.pets[petId].displayName
	rarityLabel.Text = rarity
	rarityLabel.TextColor3 = PetVisuals.rarityColors[rarity]
	nameLabel.Visible = true
	rarityLabel.Visible = true
end

function HatchCinematicController._setScene(self: HatchCinematicController, isPlaying: boolean)
	self._gui.Enabled = isPlaying
	Interface.GetLabel(self._gui, "PetName").Visible = false
	Interface.GetLabel(self._gui, "Rarity").Visible = false
	ProximityPromptService.Enabled = not isPlaying
	EggOddsUIController:SetVisible(not isPlaying)
	HUDController:SetVisible(not isPlaying)
	InventoryUIController:SetOpen(false)
	PetController:SetVisible(not isPlaying)
	setCharacterVisible(not isPlaying)
end

function HatchCinematicController.Play(self: HatchCinematicController, egg: Egg, petId: string)
	local camera = Workspace.CurrentCamera
	local previousFieldOfView = camera.FieldOfView
	self:_setScene(true)
	camera.CameraType = Enum.CameraType.Scriptable
	playAndWait(camera, HatchVisuals.cameraTween, {
		CFrame = getCameraCFrame(egg),
		FieldOfView = HatchVisuals.fieldOfView,
	})

	shakeEgg(egg)

	local flash = Interface.GetGui(self._gui, "Flash")
	flash.BackgroundTransparency = 0
	TweenService:Create(flash, HatchVisuals.flashTween, { BackgroundTransparency = 1 }):Play()
	egg:SetVisible(false)
	burst(egg)
	SoundPlayer.Play(SoundConfig.eggBreak)
	SoundPlayer.Play(SoundConfig.reveals[PetConfig.pets[petId].rarity])

	local pet = PetModel.CreateWithoutTitle(petId)
	growPet(pet, egg.RestCFrame)
	self:_showPetText(petId)
	task.wait(HatchVisuals.secondsShowingPet)

	pet:Destroy()
	egg:SetVisible(true)
	camera.CameraType = Enum.CameraType.Custom
	camera.FieldOfView = previousFieldOfView
	self:_setScene(false)
end

function HatchCinematicController.KnitStart(self: HatchCinematicController)
	self._gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

return HatchCinematicController
