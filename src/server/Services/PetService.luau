--!strict
local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Knit = require(ReplicatedStorage.Packages.knit)

local Attributes = require(ReplicatedStorage.Modules.Attributes)
local DataService = require(script.Parent.DataService)
local PetConfig = require(ReplicatedStorage.Config.Data.PetConfig)
local PlayerDataTemplate = require(ReplicatedStorage.Config.Data.PlayerDataTemplate)

type OwnedPet = PlayerDataTemplate.OwnedPet

local TEAM_SEPARATOR = ","

local PetService = {
	Name = "PetService",
	Client = {
		PetsChanged = Knit.CreateSignal(),
	},
}

export type PetService = typeof(PetService)

local function getPets(player: Player): { OwnedPet }
	local data = DataService:GetData(player)
	return if data then data.pets else {}
end

local function findPet(pets: { OwnedPet }, uid: string): number?
	for index, pet in pets do
		if pet.uid == uid then
			return index
		end
	end
	return nil
end

local function countEquipped(pets: { OwnedPet }): number
	local count = 0
	for _, pet in pets do
		if pet.equipped then
			count += 1
		end
	end
	return count
end

local function sendPets(player: Player)
	local pets = getPets(player)
	local team = {}
	for _, pet in pets do
		if pet.equipped then
			table.insert(team, pet.petId)
		end
	end
	player:SetAttribute(Attributes.EquippedPets, table.concat(team, TEAM_SEPARATOR))
	PetService.Client.PetsChanged:Fire(player, pets)
end

function PetService.HasSpace(_self: PetService, player: Player): boolean
	return #getPets(player) < PetConfig.maxOwned
end

function PetService.AddPet(_self: PetService, player: Player, petId: string)
	local pets = getPets(player)
	table.insert(pets, {
		uid = HttpService:GenerateGUID(false),
		petId = petId,
		equipped = countEquipped(pets) < PetConfig.maxEquipped,
	})
	sendPets(player)
end

function PetService.ToggleEquip(_self: PetService, player: Player, uid: string): boolean
	local pets = getPets(player)
	local index = findPet(pets, uid)
	if not index then
		return false
	end

	local pet = pets[index]
	if not pet.equipped and countEquipped(pets) >= PetConfig.maxEquipped then
		return false
	end
	pet.equipped = not pet.equipped
	sendPets(player)
	return true
end

function PetService.Release(_self: PetService, player: Player, uid: string)
	local pets = getPets(player)
	local index = findPet(pets, uid)
	if index then
		table.remove(pets, index)
		sendPets(player)
	end
end

function PetService.GetMultiplier(_self: PetService, player: Player): number
	local multiplier = 1
	for _, pet in getPets(player) do
		if pet.equipped then
			multiplier += PetConfig.pets[pet.petId].multiplier - 1
		end
	end
	return multiplier
end

function PetService.KnitInit(_self: PetService)
	DataService.PlayerLoaded:Connect(sendPets)
end

function PetService.Client.GetPets(_self: unknown, player: Player): { OwnedPet }
	return getPets(player)
end

function PetService.Client.ToggleEquip(_self: unknown, player: Player, uid: unknown): boolean
	return typeof(uid) == "string" and PetService:ToggleEquip(player, uid)
end

function PetService.Client.Release(_self: unknown, player: Player, uid: unknown)
	if typeof(uid) == "string" then
		PetService:Release(player, uid)
	end
end

return PetService
