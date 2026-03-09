local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local Knit = require(ReplicatedStorage.Packages.knit)

local Services = ServerScriptService.Services
local DataService = require(Services.DataService)
Knit.AddServices(Services)

Knit.Start()
	:andThen(function()
		print("[Knit] Servidor inicializado correctamente.")

		local EconomyService = Knit.GetService("EconomyService")

		local function onPlayerReady(player: Player)
			EconomyService:SyncEconomyToClient(player)

			EconomyService:UpdateCurrency(player, "coins", 99)
			EconomyService:UpdateCurrency(player, "gems", 99)
		end

		Players.PlayerAdded:Connect(function(player: Player)

			task.spawn(function()
				local profile = nil

				for i = 1, 30 do
					profile = DataService:GetProfile(player)

					if profile then
						break
					end
					task.wait(0.5)
				end

				if profile then
					onPlayerReady(player)
				else
					warn(`[Server] No se pudo cargar el perfil para {player.Name}`)
				end
			end)
		end)

		for _, player in ipairs(Players:GetPlayers()) do
			task.spawn(function()
			end)
		end
	end)
	:catch(warn)
