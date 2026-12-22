--!strict
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local DataService = require(script.Parent.DataService)
local EconomyService = require(script.Parent.EconomyService)
local EggConfig = require(ReplicatedStorage.Config.Data.EggConfig)
local PetRoller = require(ReplicatedStorage.Modules.PetRoller)
local PetService = require(script.Parent.PetService)

type EggData = EggConfig.EggData

local EggService = {
	Name = "EggService",
	Client = {},
	_random = Random.new(),
	_lastHatch = {} :: { [Player]: number },
}

export type EggService = typeof(EggService)

local function isNearEgg(player: Player, eggId: string): boolean
	local character = player.Character
	if not character then
		return false
	end
	local position = character:GetPivot().Position
	for _, stand in CollectionService:GetTagged(eggId) do
		if stand:IsA("Model") and (stand:GetPivot().Position - position).Magnitude <= EggConfig.hatchDistance then
			return true
		end
	end
	return false
end

local function tryPay(player: Player, eggId: string, cost: number): string?
	local lastHatch: number? = EggService._lastHatch[player]
	if lastHatch and os.clock() - lastHatch < EggConfig.secondsBetweenHatches then
		return "TooFast"
	elseif not isNearEgg(player, eggId) then
		return "TooFar"
	elseif not PetService:HasSpace(player) then
		return "NoSpace"
	elseif not EconomyService:TrySpend(player, cost) then
		return "NotEnoughCoins"
	end
	return nil
end

function EggService.Hatch(self: EggService, player: Player, eggId: string): (string?, string?)
	local egg: EggData? = EggConfig.eggs[eggId]
	local data = DataService:GetData(player)
	if not egg or not data then
		return nil, nil
	end

	local problem = tryPay(player, eggId, egg.cost)
	if problem then
		return nil, problem
	end

	self._lastHatch[player] = os.clock()
	data.totalEggsHatched += 1
	local petId = PetRoller.Roll(egg, self._random:NextNumber())
	PetService:AddPet(player, petId)
	return petId, nil
end

function EggService.KnitStart(self: EggService)
	Players.PlayerRemoving:Connect(function(player)
		self._lastHatch[player] = nil
	end)
end

function EggService.Client.Hatch(_self: unknown, player: Player, eggId: unknown): (string?, string?)
	if typeof(eggId) ~= "string" then
		return nil, nil
	end
	return EggService:Hatch(player, eggId)
end

return EggService
