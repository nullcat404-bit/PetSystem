--!strict
local NumberUtils = {}

function NumberUtils.AddCommas(number: number): string
	local text = tostring(math.floor(number))
	local replaced = 1
	while replaced > 0 do
		text, replaced = string.gsub(text, "^(%d+)(%d%d%d)", "%1,%2")
	end
	return text
end

return NumberUtils
