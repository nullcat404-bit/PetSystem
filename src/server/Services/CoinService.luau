--!strict
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local CoinConfig = require(ReplicatedStorage.Config.Data.CoinConfig)
local EconomyService = require(script.Parent.EconomyService)
local PetService = require(script.Parent.PetService)

local template = ReplicatedStorage:WaitForChild("Assets"):WaitForChild("Models"):WaitForChild("Coin")
assert(template:IsA("Model"), "[CoinService] Coin is not a Model")
local area = Workspace:WaitForChild("Map"):WaitForChild("CoinArea")
assert(area:IsA("BasePart"), "[CoinService] CoinArea is not a BasePart")

local CoinService = {
	Name = "CoinService",
	Client = {},
	_random = Random.new(),
}

export type CoinService = typeof(CoinService)

local function getRandomPosition(random: Random): Vector3
	local x = random:NextNumber(-area.Size.X / 2, area.Size.X / 2)
	local z = random:NextNumber(-area.Size.Z / 2, area.Size.Z / 2)
	return area.Position + Vector3.new(x, CoinConfig.height, z)
end

function CoinService.SpawnCoin(self: CoinService)
	local coin = template:Clone()
	coin:PivotTo(CFrame.new(getRandomPosition(self._random)))
	coin.Parent = area

	local body = coin:WaitForChild("Body")
	assert(body:IsA("BasePart"), "[CoinService] Body is not a BasePart")
	body.Touched:Connect(function(hit)
		local character = hit.Parent
		local player = if character and character:IsA("Model") then Players:GetPlayerFromCharacter(character) else nil
		if player and coin.Parent then
			coin:Destroy()
			self:PayCoin(player)
			task.delay(CoinConfig.respawnSeconds, self.SpawnCoin, self)
		end
	end)
end

function CoinService.PayCoin(_self: CoinService, player: Player)
	EconomyService:AddCoins(player, math.round(CoinConfig.value * PetService:GetMultiplier(player)))
end

function CoinService.KnitStart(self: CoinService)
	for _ = 1, CoinConfig.amount do
		self:SpawnCoin()
	end
end

return CoinService
