--!strict
-- The tipping trailer's step script: from the tick it is coupled its jack winds itself all the way up, as the game's
-- trailer winds its leg once hitched, so one coupled from the seat does not drag its foot. A hand at the crank takes the
-- leg over and ends the winding until the next coupling, and set down nothing is asked, the leg standing where it was.

local jack = machine.ram("jack_ram")
local was = false
local winding = false

function step(dt: number)
	local coupled = machine.coupled()
	if coupled ~= was then
		winding = coupled
	end
	was = coupled
	if machine.lever("jack") ~= 0 then
		winding = false
	end
	if winding then
		jack:ask(-1)
	end
end
