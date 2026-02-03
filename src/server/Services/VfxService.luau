local VfxService = {}

type Attributes = {
	AxisName: string,
}
export type VfxService = Attributes & typeof(VfxService)

VfxService.AxisName = "VfxService"
VfxService.AxisExtensions = {}

function VfxService.AxisPrepare(self: VfxService) end

function VfxService.AxisStarted(self: VfxService) end

return VfxService
