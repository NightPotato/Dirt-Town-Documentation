--!strict
-- The drum roller's render script, the item's [scripts] render: what is heard and seen of it from anywhere. render(dt) runs once a
-- tick on every game that has the roller, its driver's and every watching game's, after the physics, in a Luau state of
-- its own that reads none of the step script's variables. It reads only what every game has, so every game hears and
-- sees the same roller.
--
-- The compacting voice follows the vibration's switch: its row plays the exciter's spin-up as the share rises from 0 and
-- runs it into the loop. The asphalt's loop plays over that loop while either half of the drum is on paving.
--
-- The drawn shake follows the switch too, coming up with the exciter and dying away after it. The drum's 31 Hz is past
-- what 60 frames a second can show, so the swing turns over every tick: up or down by a random share, with a little fore
-- and aft, the drum most, its frame less and the rear frame on its mounts least, the cab and its driver with it. It is a
-- drawing alone: Body:nudge moves nothing in the physics.
--
-- As the switch goes either way the driver's right thumb comes down on the drive lever's button and goes back.

local vibrating = machine.value("vibrating")
local drumFrame = machine.body("front")
local rearFrame = machine.body("rear")
local lever = machine.part("cab_drive_lever")
local engine = machine.voice("engine_voice")
local compacting = machine.voice("compacting")
local asphalt = machine.voice("asphalt")

-- What the game hears as asphalt, data/audio.toml [steps] asphalt, by the material's name.
local PAVED: {[string]: boolean} = {asphalt = true, concrete = true, ice = true}
-- Seconds into the exciter's start take that the asphalt's loop comes in, so that it is up as the take's last 0.2 s of its
-- 1.73 fade into the compacting loop.
local SPUN_UP = 1.45

local running = 0
-- The shake's level, 0 to 1, and which way the last swing went.
local level, way = 0, 1
-- The switch as last seen, and the seconds since it last went on or off.
local seen, since = false, 9

-- Whether the middle of one half of the drum, `side` m to the drum frame's left, is over paving.
local function paved(side: number): boolean
	local under = drumFrame:ground(vector.create(side, 0, tune.drum_ahead))
	return under ~= nil and PAVED[under] == true
end

local function shake(dt: number, on: boolean)
	local rest = if on then 1 else 0
	level += (rest - level) * (1 - math.exp(-dt / (if on then tune.shake_rise_s else tune.shake_fall_s)))
	way = -way
	-- Metres a millimetre at full, up the frame and along it.
	local swing = vector.create(0, way * (0.6 + 0.4 * math.random()), 0.3 * (2 * math.random() - 1)) * (level / 1000)
	drumFrame:nudge(swing * tune.frame_mm, swing * tune.drum_mm)
	rearFrame:nudge(swing * tune.rear_mm)
end

local function ease(x: number): number
	x = math.clamp(x, 0, 1)
	return x * x * (3 - 2 * x)
end

local function press(dt: number, on: boolean)
	since = if on ~= seen then 0 else since + dt
	seen = on
	local reach, hold = tune.press_reach_s, tune.press_hold_s
	lever:press(if since < reach then ease(since / reach) else 1 - ease((since - reach - hold) / reach))
end

function render(dt: number)
	local on = vibrating:get() > 0.5
	running = if on then running + dt else 0
	compacting:play(if on then 1 else 0)
	asphalt:play(if running > SPUN_UP and (paved(-tune.drum_side) or paved(tune.drum_side)) then 1 else 0)
	engine:load(machine.drive_load())
	shake(dt, on)
	press(dt, on)
end
