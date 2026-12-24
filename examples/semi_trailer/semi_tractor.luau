--!strict
-- The tractor unit's step script: the fifth wheel carries the semi-trailer's nose, so the springs of both axle lines are
-- rated with the load its eye leaves on the pin, at the pin, the [[hitch]] at point restated, and the rear stands at its
-- own height laden.

local pin = vector.create(0, 0.35, -1.25)

function step(dt: number)
	machine.rate(machine.pin_load(), pin)
end
