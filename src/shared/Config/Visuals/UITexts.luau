--!strict
local hatchProblems: { [string]: string } = {
	TooFar = "Get closer to the egg",
	NoSpace = "Your pet inventory is full",
	NotEnoughCoins = "Not enough coins",
}

return {
	hatchAction = "Hatch for %s",
	chance = "%d%%",
	hatchProblems = hatchProblems,
}
