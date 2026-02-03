local GamepassService = {}

type Attributes = {
	AxisName: string,
}
export type GamepassService = Attributes & typeof(GamepassService)

GamepassService.AxisName = "GamepassService"
GamepassService.AxisExtensions = {}

function GamepassService.AxisPrepare(self: GamepassService) end

function GamepassService.AxisStarted(self: GamepassService) end

return GamepassService
