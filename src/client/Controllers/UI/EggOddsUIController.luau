local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Knit = require(ReplicatedStorage.Packages.knit)

local EggConfig = require(ReplicatedStorage.Config.Data.EggConfig)
local PetConfig = require(ReplicatedStorage.Config.Data.PetConfig)

local EggOddsUIController = Knit.CreateController({ Name = "EggOddsUIController" })

local RARITY_COLORS = {
	Common = Color3.fromRGB(200, 200, 200),
	Uncommon = Color3.fromRGB(50, 205, 50),
	Rare = Color3.fromRGB(0, 191, 255),
	Epic = Color3.fromRGB(148, 0, 211),
	Legendary = Color3.fromRGB(255, 215, 0),
}

local function setupViewportPet(viewportFrame: ViewportFrame, modelTemplate: Model)
	viewportFrame:ClearAllChildren()
	viewportFrame.ZIndex = 10
	viewportFrame.BackgroundTransparency = 1

	local petClone = modelTemplate:Clone()

	for _, child in ipairs(petClone:GetDescendants()) do
		if child:IsA("Motor6D") or child:IsA("Humanoid") or child:IsA("Animation") or child:IsA("Animator") then
			child:Destroy()
		elseif child:IsA("BillboardGui") or child:IsA("SurfaceGui") or child:IsA("Script") then
			child:Destroy()
		elseif child:IsA("BodyMover") or child:IsA("BodyPosition") or child:IsA("BodyGyro") then
			child:Destroy()
		end
	end

	if not petClone.PrimaryPart then
		petClone.PrimaryPart = petClone:FindFirstChild("HumanoidRootPart")
			or petClone:FindFirstChildWhichIsA("BasePart")
	end

	if not petClone.PrimaryPart then
		petClone:Destroy()
		return
	end

	petClone.Parent = viewportFrame
	petClone:PivotTo(CFrame.new(0, 0, 0) * CFrame.Angles(0, math.rad(180), 0))

	local cf, size = petClone:GetBoundingBox()
	local center = cf.Position
	local maxDim = math.max(size.X, size.Y, size.Z)

	if maxDim <= 0.1 then
		maxDim = 3
	end

	local camera = Instance.new("Camera")
	camera.CameraType = Enum.CameraType.Scriptable
	camera.FieldOfView = 20
	camera.Parent = viewportFrame

	local distance = maxDim * 2.2
	local cameraPosition = center + Vector3.new(distance * 0.7, distance * 0.8, distance * 1.5)

	camera.CFrame = CFrame.lookAt(cameraPosition, center)
	viewportFrame.CurrentCamera = camera

	viewportFrame.Ambient = Color3.fromRGB(150, 150, 150)
	viewportFrame.LightColor = Color3.fromRGB(255, 255, 255)
	viewportFrame.LightDirection = Vector3.new(-1, -1, -1)
end

function EggOddsUIController:BuildOddsUI(eggId: string, eggInstance: any, player: Player, trove: any)
	local config = EggConfig.eggs[eggId]
	if not config then
		return
	end

	local UITemplatesFolder = ReplicatedStorage:WaitForChild("Assets"):WaitForChild("UI")
	local PetsFolder = ReplicatedStorage:WaitForChild("Assets"):WaitForChild("Pets")

	local eggHatchGui = UITemplatesFolder:WaitForChild("EggHatchGui"):Clone()
	eggHatchGui.AlwaysOnTop = false

	local petsFrame = eggHatchGui:WaitForChild("Container"):WaitForChild("PetsFrame")
	local petFrameTemplate = UITemplatesFolder:WaitForChild("PetFrame")

	for _, petData in ipairs(config.hatchablePets) do
		local petId = petData.id
		local petInfo = PetConfig.pets[petId]

		if not petInfo then
			continue
		end

		local petFrame = petFrameTemplate:Clone()
		petFrame.Name = petId
		petFrame.AutomaticSize = Enum.AutomaticSize.None

		local rarityColor = RARITY_COLORS[petInfo.rarity] or Color3.new(1, 1, 1)

		local stroke = petFrame:FindFirstChild("UIStroke")
		if stroke then
			stroke.Color = rarityColor
		end

		local nameLabel = petFrame:FindFirstChild("PetName")
		if nameLabel then
			nameLabel.Text = petInfo.displayName
			nameLabel.TextColor3 = rarityColor
		end

		local weightLabel = petFrame:FindFirstChild("WeightLabel")
		if weightLabel then
			weightLabel.Text = tostring(petData.weight) .. "%"
		end

		local viewport = petFrame:FindFirstChild("PetViewport")
		local petModel = PetsFolder:FindFirstChild(petInfo.modelName)

		if viewport and petModel then
			setupViewportPet(viewport, petModel)
		else
			warn("No se encontró el PetViewport o el modelo 3D para:", petInfo.modelName)
		end

		petFrame.Parent = petsFrame
	end

	local targetPart = nil
	if eggInstance.Object:IsA("Model") then
		targetPart = eggInstance.Object.PrimaryPart or eggInstance.Object:FindFirstChildWhichIsA("BasePart")
	elseif eggInstance.Object:IsA("BasePart") then
		targetPart = eggInstance.Object
	end

	if targetPart then
		eggHatchGui.Adornee = targetPart
		eggHatchGui.Parent = player:WaitForChild("PlayerGui")
	else
		eggHatchGui.Parent = eggInstance.Object
	end

	trove:Add(eggHatchGui)
end

return EggOddsUIController
