--!strict
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local HUDController = require(script.Parent.HUDController)
local Interface = require(script.Parent.Parent.Parent.Modules.Interface)
local Knit = require(script.Parent.Parent.Parent.Modules.Knit)
local PetCard = require(script.Parent.Parent.Parent.Classes.PetCard)
local PetConfig = require(ReplicatedStorage.Config.Data.PetConfig)
local PlayerDataTemplate = require(ReplicatedStorage.Config.Data.PlayerDataTemplate)
local SoundConfig = require(ReplicatedStorage.Config.Visuals.SoundConfig)
local SoundPlayer = require(ReplicatedStorage.Modules.SoundPlayer)
local UITexts = require(ReplicatedStorage.Config.Visuals.UITexts)

type OwnedPet = PlayerDataTemplate.OwnedPet

type PetServiceClient = {
	PetsChanged: Knit.RemoteSignal<{ OwnedPet }>,
	GetPets: (self: PetServiceClient) -> { OwnedPet },
	ToggleEquip: (self: PetServiceClient, uid: string) -> boolean,
	Release: (self: PetServiceClient, uid: string) -> (),
}

local InventoryUIController = {
	Name = "InventoryUIController",
	_gui = Interface.CloneScreen("InventoryGui"),
	_cards = {} :: { [string]: PetCard.PetCard },
}

export type InventoryUIController = typeof(InventoryUIController)

local PetService: PetServiceClient

local function createCard(pet: OwnedPet, parent: Instance): PetCard.PetCard
	local card = PetCard.new(pet.petId, parent)
	card.Button.Activated:Connect(function()
		local wasEquipped = card:IsEquipped()
		if PetService:ToggleEquip(pet.uid) then
			SoundPlayer.Play(if wasEquipped then SoundConfig.unequip else SoundConfig.equip)
		else
			HUDController:ShowMessage(UITexts.teamFull)
		end
	end)
	card:OnRelease(function()
		PetService:Release(pet.uid)
		SoundPlayer.Play(SoundConfig.release)
	end)
	return card
end

function InventoryUIController.SetOpen(self: InventoryUIController, isOpen: boolean)
	self._gui.Enabled = isOpen
end

function InventoryUIController._showPets(self: InventoryUIController, pets: { OwnedPet })
	local list = Interface.GetGui(self._gui, "Window.List")
	local owned: { [string]: boolean } = {}
	local equippedCount = 0
	for _, pet in pets do
		owned[pet.uid] = true
		if not self._cards[pet.uid] then
			self._cards[pet.uid] = createCard(pet, list)
		end
		self._cards[pet.uid]:SetEquipped(pet.equipped)
		equippedCount += if pet.equipped then 1 else 0
	end
	for uid, card in self._cards do
		if not owned[uid] then
			card:Destroy()
			self._cards[uid] = nil
		end
	end

	Interface.GetLabel(self._gui, "Window.Empty").Visible = #pets == 0
	Interface.GetLabel(self._gui, "Window.Count").Text =
		string.format(UITexts.petCount, #pets, PetConfig.maxOwned, equippedCount, PetConfig.maxEquipped)
end

function InventoryUIController.KnitInit(_self: InventoryUIController)
	PetService = Knit.GetService("PetService")
end

function InventoryUIController.KnitStart(self: InventoryUIController)
	HUDController:GetPetsButton().Activated:Connect(function()
		SoundPlayer.Play(SoundConfig.click)
		self:SetOpen(not self._gui.Enabled)
	end)
	Interface.GetButton(self._gui, "Window.Close").Activated:Connect(function()
		SoundPlayer.Play(SoundConfig.click)
		self:SetOpen(false)
	end)
	self._gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")

	PetService.PetsChanged:Connect(function(pets)
		self:_showPets(pets)
	end)
	self:_showPets(PetService:GetPets())
end

return InventoryUIController
