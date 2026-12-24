--!strict
-- The three-axle trailer's step script: from the tick it is coupled its support leg is raised all the way, so one
-- coupled where it stood on its leg does not drag the foot. The carrier's pump moves it, so it rises once the engine
-- runs. Working the Support leg control takes the leg over and ends the raising until the next coupling.

local leg = machine.ram("leg_ram")
local was = false
local raising = false

function step(dt: number)
	local coupled = machine.coupled()
	if coupled ~= was then
		raising = coupled
	end
	was = coupled
	if machine.lever("leg") ~= 0 then
		raising = false
	end
	if raising then
		leg:ask(-1)
	end
end
