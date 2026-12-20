--!strict
-- The jaw crusher's render script, on every game that has it, each its own: the swing jaw rocking `tune.swing` degrees
-- either way about its shaft and the flywheels turning on it at `tune.jaw_rpm`, and the hopper swung round its
-- vibrator's circle `tune.shake_mm` across `tune.shake_axis` `tune.shake_hz` times a second, each by its shaft's share,
-- the `[[value]]` the step script spins up with the engine and every game reads, as the game's crusher draws them by
-- its shaft's share (`wheeledCrusherPoses`); and by that share its engine heard at that load, its crushing loop and the
-- rock in the jaw's loop while the jaw chews a rock, as the game's mixer hears its crusher's (`Trailer::engineLoad`,
-- `crush`, `crushRock`); its level button in by the last press of Legs; and its outriggers' rams' middle stages.

local shaft = machine.value("shaft")
local swing = machine.part("swing_jaw")
local flywheels = { machine.part("flywheel_l"), machine.part("flywheel_r") }
local hopper = machine.part("hopper")
local engine = machine.voice("engine_voice")
local crushing = machine.voice("crushing")
local crushingRock = machine.voice("crushing_rock")
local rock = machine.jaw("rock")
local button = machine.part("level_button")
-- Each outrigger's two-stage ram's middle stage, out half as far as its outrigger, as `wheeledCrusherPoses` slides it.
local STAGES = { rl = 1, rr = -1, fl = 1, fr = -1 }
local stages = {}
for k in STAGES do
	stages[k] = machine.part("stage_" .. k)
end
local X = vector.create(1, 0, 0)
local turn, shake, press = 0, 0, 0

function render(dt: number)
	local share = shaft:get()
	engine:load(share)
	crushing:play(share)
	crushingRock:play(if rock:chewing() then share else 0)
	turn = (turn + 2 * math.pi * tune.jaw_rpm / 60 * share * dt) % (2 * math.pi)
	shake = (shake + 2 * math.pi * tune.shake_hz * share * dt) % (2 * math.pi)
	swing:spin(tune.swing * share * math.sin(turn), X)
	for _, f in flywheels do
		f:spin(math.deg(turn), X)
	end
	local axis = vector.normalize(vector.create(0, tune.shake_up, tune.shake_along))
	local u = vector.normalize(vector.cross(axis, X))
	local v = vector.cross(axis, u)
	hopper:slide((u * math.cos(shake) + v * math.sin(shake)) * (0.001 * tune.shake_mm * share))
	-- The level button pressed in its [panel] button_press along -x and eased back over 0.35 s, as the game's
	-- (`stepWheeledCrusher`), wherever Legs was just worked: here where it took, or asked from here.
	if machine.worked("legs") then
		press = 1
	end
	press = math.max(0, press - dt / 0.35)
	button:slide(vector.create(-0.02 * press, 0, 0))
	for k, side in STAGES do
		stages[k]:slide(vector.create(side * 0.5 * machine.joint("out_" .. k), 0, 0))
	end
end
