--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local PetConfig = require(ReplicatedStorage.Config.Data.PetConfig)
local PetVisuals = require(ReplicatedStorage.Config.Visuals.PetVisuals)

local TITLE_NAME = "Title"
local FACING_CAMERA = CFrame.Angles(0, math.pi, 0)
local CAMERA_FIELD_OF_VIEW = 20
local CAMERA_DIRECTION = Vector3.new(0.7, 0.8, 1.5)
local CAMERA_ZOOM = 2.2
local VIEWPORT_AMBIENT = Color3.fromRGB(150, 150, 150)
local REMOVED_CLASSES = { "JointInstance", "WeldConstraint", "BodyMover", "Animation" }

local templates = ReplicatedStorage:WaitForChild("Assets"):WaitForChild("Pets")

local PetModel = {}

local function isRemoved(instance: Instance): boolean
	for _, className in REMOVED_CLASSES do
		if instance:IsA(className) then
			return true
		end
	end
	return false
end

local function writeTitle(title: Instance, petId: string)
	local rarity = PetConfig.pets[petId].rarity
	for _, label in title:GetChildren() do
		if not label:IsA("TextLabel") then
			continue
		end
		if label.Name == "Rarity" then
			label.Text = rarity
			label.TextColor3 = PetVisuals.rarityColors[rarity]
		else
			label.Text = PetVisuals.pets[petId].displayName
		end
	end
end

function PetModel.Create(petId: string): Model
	local template = templates:WaitForChild(PetVisuals.pets[petId].modelName)
	assert(template:IsA("Model"), `[PetModel] {petId} is not a Model`)

	local model = template:Clone()
	for _, descendant in model:GetDescendants() do
		if isRemoved(descendant) then
			descendant:Destroy()
		elseif descendant:IsA("BasePart") then
			descendant.Anchored = true
			descendant.CanCollide = false
			descendant.CanTouch = false
			descendant.CanQuery = false
		end
	end

	local title = model:FindFirstChild(TITLE_NAME)
	if title then
		writeTitle(title, petId)
	end
	return model
end

function PetModel.CreateWithoutTitle(petId: string): Model
	local model = PetModel.Create(petId)
	local title = model:FindFirstChild(TITLE_NAME)
	if title then
		title:Destroy()
	end
	return model
end

function PetModel.ShowInViewport(viewport: ViewportFrame, petId: string)
	viewport:ClearAllChildren()

	local model = PetModel.CreateWithoutTitle(petId)
	model:PivotTo(FACING_CAMERA)
	model.Parent = viewport

	local bounds, size = model:GetBoundingBox()
	local distance = math.max(size.X, size.Y, size.Z) * CAMERA_ZOOM
	local camera = Instance.new("Camera")
	camera.FieldOfView = CAMERA_FIELD_OF_VIEW
	camera.CFrame = CFrame.lookAt(bounds.Position + CAMERA_DIRECTION * distance, bounds.Position)
	camera.Parent = viewport

	viewport.CurrentCamera = camera
	viewport.Ambient = VIEWPORT_AMBIENT
end

return PetModel
