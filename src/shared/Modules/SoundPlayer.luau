--!strict
local ContentProvider = game:GetService("ContentProvider")
local Debris = game:GetService("Debris")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")

local SoundConfig = require(ReplicatedStorage.Config.Visuals.SoundConfig)

type SoundData = SoundConfig.SoundData

local MAX_SECONDS = 10

local random = Random.new()

local SoundPlayer = {}

function SoundPlayer.Create(data: SoundData, parent: Instance?): Sound
	local sound = Instance.new("Sound")
	sound.SoundId = data.id
	sound.Volume = data.volume
	sound.PlaybackSpeed = data.speed
	sound.Parent = parent
	return sound
end

function SoundPlayer.PlayIn(parent: Instance, data: SoundData, speedFactor: number?)
	local sound = SoundPlayer.Create(data, parent)
	sound.PlaybackSpeed *= (speedFactor or 1) * random:NextNumber(1 - data.variation, 1 + data.variation)
	sound:Play()
	Debris:AddItem(sound, MAX_SECONDS)
end

function SoundPlayer.Play(data: SoundData, speedFactor: number?)
	SoundPlayer.PlayIn(SoundService, data, speedFactor)
end

function SoundPlayer.Preload()
	local sounds: { Instance } = {}
	for _, data in SoundConfig.all do
		table.insert(sounds, SoundPlayer.Create(data))
	end
	ContentProvider:PreloadAsync(sounds)
end

return SoundPlayer
