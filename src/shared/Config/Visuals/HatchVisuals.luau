--!strict
return {
	cameraHeight = 2,
	cameraDistance = 13,
	cameraTween = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut),
	fieldOfView = 50,

	shakes = 4,
	shakeDegrees = 7,
	shakeTween = TweenInfo.new(0.16, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, true),
	secondsBetweenShakes = 0.12,

	flashTween = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	particleAmount = 45,
	particleSize = 0.7,
	particleSpeed = NumberRange.new(12, 22),
	particleLifetime = NumberRange.new(0.6, 1.1),
	particleGravity = Vector3.new(0, -30, 0),

	petScale = 2,
	petTurns = 1,
	petTween = TweenInfo.new(0.7, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
	secondsShowingPet = 1.8,
}
