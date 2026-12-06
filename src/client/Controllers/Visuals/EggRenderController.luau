local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterPlayer = game:GetService("StarterPlayer")

local Egg = require(StarterPlayer.StarterPlayerScripts.Classes.Egg)
local StreamableModule = require(ReplicatedStorage.Packages.streamable)
local Trove = require(ReplicatedStorage.Packages.trove)
local Streamable = StreamableModule.Streamable
local Knit = require(ReplicatedStorage.Packages.knit)

local EggConfig = require(ReplicatedStorage.Config.Data.EggConfig)

local EggRenderController = Knit.CreateController({ Name = "EggRenderController" })

type Egg = Egg.Egg
type Trove = typeof(Trove.new())
type EggController = typeof(require(script.Parent.Parent.EggController))
type EggOddsUIController = typeof(require(script.Parent.Parent.UI.EggOddsUIController))
type EggRenderController = typeof(EggRenderController) & {
	Player: Player,
	_trove: Trove,
	EggController: EggController,
	EggOddsUIController: EggOddsUIController,
}

function EggRenderController:KnitStart()
	self.Player = Players.LocalPlayer
	self._trove = Trove.new()

	self.EggController = Knit.GetController("EggController")
	self.EggOddsUIController = Knit.GetController("EggOddsUIController")

	for eggId, _ in pairs(EggConfig.eggs) do
		local function handleStand(stand)
			self:onStandFound(stand, eggId, function(basePart, streamTrove)
				local eggInstance = self:RenderEgg(stand, eggId, basePart, streamTrove)
				self:_setupBuyPrompt(stand, eggId, streamTrove)

				if eggInstance and self.EggOddsUIController then
					self.EggOddsUIController:BuildOddsUI(eggId, eggInstance, self.Player, streamTrove)
				end
			end)
		end

		for _, stand in ipairs(CollectionService:GetTagged(eggId)) do
			task.spawn(handleStand, stand)
		end

		CollectionService:GetInstanceAddedSignal(eggId):Connect(handleStand)
	end
end

function EggRenderController:onStandFound(stand: Model, eggId: string, callback: (BasePart, Trove) -> ())
	local visualStream = Streamable.new(stand, "Base")

	visualStream:Observe(function(basePart, streamTrove)
		callback(basePart, streamTrove)
	end)

	self._trove:Add(visualStream)
end

function EggRenderController:RenderEgg(stand: Model, eggId: string, basePart: BasePart, trove: Trove)
	local config = EggConfig.eggs[eggId]
	if not config then
		return nil
	end

	local newEgg = Egg.new(eggId)
	local eggObject = newEgg.Object

	local cf = basePart.CFrame
	local size = basePart.Size

	local baseHeight = math.abs(cf.RightVector.Y) * size.X
		+ math.abs(cf.UpVector.Y) * size.Y
		+ math.abs(cf.LookVector.Y) * size.Z

	local heightOffset = (baseHeight / 2) + (eggObject.Size.Y / 2)

	eggObject.CFrame = CFrame.new(basePart.Position + Vector3.new(0, heightOffset, 0))
	eggObject.Parent = stand

	trove:Add(eggObject)

	return newEgg
end

function EggRenderController:_setupBuyPrompt(stand: Model, eggId: string, trove: Trove)
	local basePart = stand:FindFirstChild("Base")
	if not basePart then
		return
	end

	local config = EggConfig.eggs[eggId]
	local buyPrompt = Instance.new("ProximityPrompt")

	buyPrompt.Name = "BuyPrompt"
	buyPrompt.ActionText = "Comprar"
	buyPrompt.ObjectText = config.displayName or eggId
	buyPrompt.RequiresLineOfSight = false
	buyPrompt.MaxActivationDistance = 10
	buyPrompt.HoldDuration = 0.5
	buyPrompt.Parent = basePart

	trove:Add(buyPrompt)

	trove:Connect(buyPrompt.Triggered, function(player)
		if self.EggController then
			self.EggController:RequestBuyPet(eggId)
		end
	end)
end

return EggRenderController
