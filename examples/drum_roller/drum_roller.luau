--!strict
-- The drum roller's simulation script, the item's [scripts] step: what this roller does that is its own and no system of
-- the game's, its vibration's switch and its hydrostatic drive's law. step(dt) runs once a tick on the game that simulates
-- the roller, before the physics, and never on a watching game. Each result goes into a [[value]], which the rows read
-- this tick and which every other script, a save and another player's game read as it stands.
--
-- What it does, each tick:
--   vibrating: the Vibration press flips it while the engine runs, and a stopped engine switches it off;
--   drive: the hydrostat's throttle. The lever scales the push, tune.rimpull whole up to the speed where that takes all of
--   tune.power, 0.875 m/s, and that power over the speed past it, so a part lever settles where its share of the push
--   meets what holds the roller back. A push swells over tune.rise_s from a quarter of the lever's, tune.idle_share
--   squared, and fades out as the wheels reach the range's share of tune.top_speed;
--   hold: wheels turning faster than the lever's share of that speed, or at all with it centred, turn the engine, whose
--   tune.drag holds the roller back, the harder the lower the range, up to the whole brake. With the lever centred and the
--   roller slow, or its engine off, tune.hold of the brake keeps it standing. The pedal's own brake is taken off it;
--   slowing: the larger of the pedal's brake and that hold, for a trailer on the pin;
--   revs: the engine at its rated revs while the roller vibrates, is driven or rolls, and at idle otherwise.
-- With this script stopped every value reads 0: the roller neither drives nor vibrates, and its brake and steer still
-- work, a coupled trailer's brakes not.

local vibrating = machine.value("vibrating")
local drive = machine.value("drive")
local hold = machine.value("hold")
local slowing = machine.value("slowing")
local revs = machine.value("revs")

-- m/s: slower than this with the lever centred the roller is held standing, and faster the engine keeps its rated revs,
-- the game's `kHoldSpeed`.
local ROLLING = 0.5
-- A lever under this is at rest, as a wheel's pedals stand a hair off their stop.
local REST = 0.02
-- The last m/s under the range's speed over which the push fades to nothing.
local TAPER = 0.15
-- m/s the treads run ahead of the ground before their slip takes the engine's power, the soil's `slip_gate`.
local SLIP = 0.5

-- The lever as the drive follows it.
local stroke = 0

function step(dt: number)
	-- Read against 0.5, as a watching game's copy blends it, and written back whole, so a roller taken over mid-blend keeps
	-- no fraction.
	local on = machine.running() and vibrating:get() > 0.5
	if machine.pressed("vibration") then
		on = not on
	end
	vibrating:set(if on then 1 else 0)
	-- The game's rise (`riseTo`): away from rest at a steady rate, back toward it at once, a reversal landing on rest first.
	local lever = machine.lever("throttle")
	if math.abs(lever) < REST then
		lever = 0
	end
	if lever * stroke < 0 then
		stroke = 0
	elseif math.abs(lever) <= math.abs(stroke) then
		stroke = lever
	else
		stroke += math.clamp(lever - stroke, -dt / tune.rise_s, dt / tune.rise_s)
	end
	local way = math.sign(lever)
	local range = machine.lever("range")
	local speed = machine.forward_speed()
	-- All four wheels turn on one shaft, so one tyre's spin is the drive's.
	local tread = machine.signal("rear_right.spin") * tune.tyre_radius
	local governed = range * tune.top_speed
	-- The swell (`flareOf`), from the engine's torque at idle to the lever's as the stroke catches it up.
	local swell = 0
	if stroke ~= 0 then
		swell = (tune.idle_share + (1 - tune.idle_share) * math.min(1, stroke / lever)) ^ 2
	end
	local along = math.max(speed * way, tread * way - SLIP, 0.01)
	local push = math.min(1, tune.power / (tune.rimpull * along))
	drive:set(lever * swell * push * math.clamp((governed - tread * way) / TAPER, 0, 1))
	-- The engine's drag (`engineDragOf`): forward through the range's gear, backward through the last one's.
	local held = 0
	if machine.running() then
		local over = math.max(0, math.abs(tread) - (if lever * tread > 0 then math.abs(lever) * governed else 0))
		local gear = if tread >= 0 then 1 / math.max(range, 0.05) else 1
		held = math.min(1, tune.drag * gear * math.min(1, over / tune.drag_speed) / tune.brake_force)
	end
	if lever == 0 and (math.abs(speed) < ROLLING or not machine.running()) then
		held = math.max(held, tune.hold)
	end
	local brake = machine.lever("brake")
	hold:set(math.max(0, held - brake))
	slowing:set(math.max(held, brake))
	revs:set(if on or lever ~= 0 or math.abs(speed) > ROLLING then 1 else 0)
end
