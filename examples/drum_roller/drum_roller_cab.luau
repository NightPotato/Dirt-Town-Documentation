--!strict
-- The drum roller's cab script, the item's [scripts] cab: what is seen from the driver's seat and nowhere else.
-- cab(dt, fresh) runs once a tick, after render(dt), only on a game whose eye is in this roller's cab. It runs in a Luau
-- state of its own; `fresh` is true on its first tick after the eye was elsewhere, when what it eased is stale.
--
-- The steering wheel turns with the articulation, the drive lever tips the way the hand drives, and the vibration's rocker
-- on the right console is pressed, and the pod screen's vibration zigzag and frequency lit over their dim copies, while
-- the drum vibrates: the game's roller's cab (Compactor::draws), every figure read from [tune] each tick. Where this game drives the roller, machine.hands() gives the hands; where it does not there are
-- none, and the lever stands centred, as the game's roller's copy's does.

local wheel = machine.part("cab_wheel")
local lever = machine.part("cab_drive_lever")
local rocker = machine.part("cab_key_vibration")
local glow = machine.part("cab_display_vibration")
local vibrating = machine.value("vibrating")

-- The lever's stroke as shown, -1 back to 1 forward.
local shown = 0

function cab(dt: number, fresh: boolean)
	local hands = machine.hands()
	local want = if hands then hands:lever("throttle") else 0
	shown += (want - shown) * (if fresh then 1 else 1 - math.exp(-dt / tune.lever_s))
	-- Clockwise from the seat for a turn to the right, about the column pointing away from the driver.
	wheel:turn(machine.joint("hitch.steer") * tune.wheel_ratio)
	lever:turn(shown * tune.lever_deg)
	local on = vibrating:get() > 0.5
	-- Its outer half down.
	rocker:turn(if on then tune.key_deg else 0)
	glow:show(on)
end
