local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Knit = require(ReplicatedStorage.Packages.knit)
local ProfileLoader = require(ServerScriptService.Services.ProfileLoader)

type ServiceProperties = {}

export type PlayerProfile = ProfileLoader.PlayerProfile

local DataService = {}

type Attributes = {
	AxisName: string,
}
export type DataService = Attributes & typeof(DataService)

function DataService.GetProfile(self: DataService, player: Player): PlayerProfile?
	if not ProfileLoader then
		warn("[DataService] ProfileLoader is not initialized yet.")
		return nil
	end

	local profile = ProfileLoader.getProfile(player)

	if not profile then
		return nil
	end

	return profile
end

return DataService :: DataService
