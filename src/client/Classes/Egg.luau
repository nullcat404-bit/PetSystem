--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local templates = ReplicatedStorage:WaitForChild("Assets"):WaitForChild("Eggs")

local Egg = {}
Egg.__index = Egg

local function cloneBody(id: string): BasePart
	local body = templates:WaitForChild(id):Clone()
	assert(body:IsA("BasePart"), `[Egg] {id} is not a BasePart`)
	return body
end

function Egg.new(id: string, base: BasePart)
	local body = cloneBody(id)
	local restCFrame = base.CFrame + Vector3.new(0, (base.Size.Y + body.Size.Y) / 2, 0)
	body.CFrame = restCFrame
	body.Parent = base

	return setmetatable({
		Id = id,
		Body = body,
		RestCFrame = restCFrame,
	}, Egg)
end

export type Egg = typeof(Egg.new("", Instance.new("Part")))

function Egg.Tilt(self: Egg, angle: number)
	local toBottom = CFrame.new(0, -self.Body.Size.Y / 2, 0)
	self.Body.CFrame = self.RestCFrame * toBottom * CFrame.Angles(0, 0, angle) * toBottom:Inverse()
end

function Egg.SetVisible(self: Egg, visible: boolean)
	self.Body.LocalTransparencyModifier = if visible then 0 else 1
	self.Body.CastShadow = visible
end

return Egg
