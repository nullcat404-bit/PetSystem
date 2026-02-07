--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")

local Signal = require(ReplicatedStorage.Packages.Signal)
local EnumList = require(ReplicatedStorage.Packages.EnumList)
local Janitor = require(ReplicatedStorage.Packages.Janitor)

local NetEvents = require(ReplicatedStorage.Network.NetEvents)

local Match = {}
Match.__index = Match

local MatchStatus = EnumList.new("MatchStatus", {
	"Waiting",
	"InProgress",
	"Completed",
	"Choosing",
})

type self = {
	Id: string,
	Players: { Player },
	Choices: { [number]: string? },
	Status: "Waiting" | "InProgress" | "Completed" | "Choosing",
	MatchStarted: typeof(Signal.new()),

	_janitor: typeof(Janitor.new()),
}
export type MatchZone = typeof(setmetatable({} :: self, Match))

function Match.new(id: string?)
	local self = setmetatable({} :: self, Match)

	self.Id = id or HttpService:GenerateGUID(false)
	self.Players = {}
	self.Choices = {}
	self.Status = "Waiting"

	self.MatchStarted = Signal.new()

	self._janitor = Janitor.new()

	return self
end

function Match.StartMatch(self: MatchZone)
	if self.Status ~= MatchStatus.Waiting then
		return
	end
	self.Status = MatchStatus.InProgress
	self.MatchStarted:Fire(self.Players)
	self._janitor:Add(self.MatchStarted:Connect(function(PlayersInMatch: { Player })
		print(
			`[LOG] Match started in Match zone {self.Id} with player {PlayersInMatch[1].Name} and {PlayersInMatch[2].Name}.`
		)
		NetEvents.UI.ShowChoiceSelectionUI:FireClients(self.Players)
	end))
end

function Match.EndMatch(self: MatchZone) end

function Match.AddPlayer(self: MatchZone, player: Player)
	if #self.Players >= 2 then
		return
	end

	table.insert(self.Players, player)
	print(`{player.Name} added to table {self.Id}`)

	if #self.Players == 2 then
		self:StartMatch()
	end
end

function Match.RemovePlayer(self: MatchZone, player: Player)
	for index, playerInTable in self.Players do
		if playerInTable == player then
			table.remove(self.Players, index)
			print(`{playerInTable.Name} removed from table {self.Id}`)
			break
		end
	end
end

return Match
