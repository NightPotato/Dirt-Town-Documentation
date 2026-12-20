# Tracks, Wheels and Drives

## Tracks `[[track_pair]]`

Two tracks under the first body, the root, each a belt over a row of stations, the game's own soil contact: they bear on the ground, pack it, shear it and push the machine. One row is the pair: the left track stands at `x`, the right mirrored at -x, and every other figure is both tracks'. One pair a machine. The root does not cut. Tracks are driven by a `[[hydrostatic_drive]]`, which a pair needs.

The stations are fixed to a rigid frame, the game's dozer's undercarriage, and the whole frame is solved at once against the ground, with the dozer's tread hold that keeps a standing machine still while it works. A machine that works a heavy arm off its tracks, as the game's excavator does, can hold its stations down with `ground_hold` and let them bear inside the same solve as its joints with `bearing_rows`, so a lever's start and stop rock it less.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | |
| `x` | 0.1 to 5 m | required | The left track's middle across the root; the right track's is at -x. |
| `axle_y` | -20 to 20 m | required | The station hubs' height. |
| `stations` | whole number, 2 to 16 | required | Stations a track, standing `spacing` apart along z about z = 0. |
| `spacing` | 0.05 to 3 m | required | |
| `radius` | 0.05 to 1.5 m | required | The stations' radius. |
| `width` | 0.05 to 2 m | required | The track's width. |
| `seat` | 0.0005 to 0.02 m | 0.002 | How far the shoes bed in under the standing machine. |
| `friction` | 0.1 to 3 | 1.0 | The shoe's own grip where no soil is under it, on rock, a deck or a log. |
| `keyed` | 0 to 1 | 0 | How far the shoes' grousers bite into the ground: 0 a plain rubber pad, 1 steel grousers, as the dozer's. |
| `shear_gain` | 0.1 to 10 | 1 | How much ground a slipping track tears up: 1 the construction machines'. |
| `wear` | whole number, 0 to 7 | 3 | The mark one pass leaves on the ground's surface: 1 light, 4 the heaviest of the game's machines; 0 none. |
| `flat_length` | 0.05 to 3 m | `spacing` | The length of ground each station's share of the belt stands on. |
| `longitudinal_friction` | 0.1 to 5 | 1.5 | The belt's grip along its run. |
| `lateral_friction` | 0.1 to 5 | 0.75 | And across it. |
| `rolling_resistance` | 0 to 0.3 | 0.05 | The drag of rolling, as a share of the root's weight, or of its `roll_mass` where it states one. |
| `compact_depth` | 0.02 to 2 m | 0.6 | How deep the machine's weight packs the ground under it. |
| `ground_hold` | 0 to 3 | 0 | How hard each station holds onto the ground under it as it starts to lift, as a share of its standing load, fading out over 5 cm: a game stabiliser that keeps a working machine from rocking onto its end stations. 0 none; the game's excavator holds 2. |
| `bearing_rows` | true or false | false | Whether a standing machine's stations bear in the same solve as its joints, so the ground answers an arm's push on the tick it comes, as the game's excavator's do. Left out, they bear before it, as the game's dozer's do. |

```toml
[[track_pair]]
name = "tracks"
x = 1.08
axle_y = -0.58
stations = 8
spacing = 0.445142857
radius = 0.4
width = 0.84
seat = 0.002
friction = 1.0
keyed = 1.0
shear_gain = 1
wear = 3
flat_length = 0.445142857
longitudinal_friction = 2.25
lateral_friction = 1.0
rolling_resistance = 0.05
compact_depth = 0.6
```

## Wheels `[wheels]`, `[[axle]]`, `[[bogie]]`

Wheels on axles, the game's own soil contact for a wheeled machine: each wheel bears on the ground, packs it, shears it and rolls. A machine rolls on its tracks or on its axles, not both. An axle is a pair of wheels across a body; a bogie is a walking beam each side over two axles of one body, which turns until its two wheels carry alike, as the hauler's tandem does. One tyre-mounted axle may oscillate, as the wheel loader's rear axle does: rigid between its tyres, it turns on a pin along the machine so both tyres stay down on rough ground. Without a `[[wheel_drive]]` the wheels have no drive or brake and roll free.

The springs are set from where the machine's weight stands between its two axle lines: each axle that is no bogie's is a line, and each bogie is one line half way between its axles. A machine on axles has exactly two lines; a towed one, with `[tow_eye]`, one (see "The tow eye"). Each wheel's spring carries its line's share over the line's wheels, standing level and empty.

An item whose first axle is a strut axle under the root is put down with its root's origin at the height a game machine on those struts stands at rest: the wheel's radius, plus the strut's travel, less how far the spring sags under its share, less the axle's height on the root. One whose first axle is tyre-mounted is put down as the game's wheel loader is: the wheel's radius, less how far the tyre gives under its share, less that axle's height in the item's frame.

`[wheels]` holds the figures every wheel shares, the game's `[wheels]` and `[soil]` keys.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `radius` | 0.05 to 3 m | required | The tyre's radius. |
| `width` | 0.05 to 3 m | required | The tyre's width. |
| `mass` | 1 to 10000 kg | 200 | A wheel's mass: how fast it spins up and locks. |
| `suspension_min`, `suspension_max` | 0 to 2 m | 0.05, 0.35 | A strut's travel, the min not over the max. |
| `suspension_freq` | 0.1 to 20 Hz | 2.0 | A strut's spring, as the bounce it gives its share of the weight. |
| `suspension_damping` | 0 to 5 | 0.6 | Its damper, as a share of critical. |
| `tyre_freq`, `tyre_damping` | 0.1 to 20 Hz, 0 to 5 | 2.0, 0.6 | A tyre-mounted wheel's give, its spring and damper; a strut's tyre drawn so. |
| `ride_damping` | 0 to 2 | 0 | How much a wheel's bounce is calmed, as a share of critical: 0 none, the large loader's 0.6, the hauler's and the truck's 0.3. |
| `rim_radius` | 0.01 m to under `radius` | 0.3 | Where a tyre's give stops. |
| `friction` | 0.1 to 3 | 1.0 | The rubber's own grip where no soil is under it. |
| `keyed` | 0 to 1 | 0 | How far the tread bites into the ground rather than slipping at the rubber: 0 a plain tyre, 1 a chained one, the large loader's, which grips on snow and ice. |
| `longitudinal_friction`, `lateral_friction` | 0.1 to 5 | 1.0, 1.0 | The tyre's share of the grip under it, on soil and on a solid alike, along its roll and across it: under 1 a tyre spins and slides sooner, the game's truck's 0.5 each. |
| `wear` | whole number, 0 to 7 | 0 | The mark one pass leaves on the ground's surface; 0 none. |
| `tyre_pressure` | 10 to 2000 kPa | 300 | A softer tyre stands on a longer patch and sinks less. |
| `shear_gain` | 0.1 to 10 | 5 | How much ground a slipping tyre tears up: 1 the construction machines'. |
| `slide_shear` | 0 to 10 | 0 | How much a tyre sliding across its roll ploughs the strip it sweeps and throws it, on top of its spin's: 0 none, the game's truck's 1. |
| `color` | [r, g, b], each 0 to 1 | dark grey | The tyres' colour: the model's `tyre` slot, and the game's own wheels where no model draws them. Not with `[model] station_color`. |
| `rolling_resistance` | 0 to 0.3 | 0.03 | The drag of rolling, as a share of the weight the wheels carry. |
| `compact_depth` | 0.02 to 2 m | 0.3 | How deep the machine's weight packs the ground under it. |
| `brake_torque` | 1 to 1000000 N m | 3000 | Only beside `[tow_eye]`: the brake on each tyre, which its carrier's brake works while it is coupled and which is held on whole set down. A driven machine's brakes are its drive's. |

Each `[[axle]]` is one pair, the right wheel (-x) first. The wheels are numbered body by body: a body's axles in the order its rows come, and the bodies in the order of their first row, so a wheel loader whose front axle comes first has its front pair first even on a rear root.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | What a bogie names the axle by. |
| `body` | a body's name | required | The body it is fixed to; not a body that cuts or bears. |
| `z`, `y` | -20 to 20 m | required | The axle's middle along and up the item's frame at rest. |
| `track` | 0.2 to 10 m | required | From one wheel's middle to the other's. The first axle's is the machine's track. |
| `mount` | `"strut"` or `"tyre"` | `"strut"` | A strut: the wheel slides on a spring under the axle. A tyre: the hub is fixed there and the tyre's own give is the spring. |
| `oscillate` | a table, below | none | The axle turns on a pin along the machine, over its middle. Only on a tyre-mounted axle that is no bogie's, and on one axle a machine. |

An axle's `oscillate` is the game's wheel loader's rear axle, its keys the game's own. The axle turns by the moment its two tyres' forces put about the pin, once that passes the pin's friction, until it meets its stop. On a bank, as the body leans past `roll_spring_from_deg`, a spring starts to turn the axle back so it holds the body's lean, whole by `roll_spring_to_deg`; on the level it does nothing.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `pivot_y` | -20 to 20 m | required | The pin's height in the item's frame at rest, above the hubs on a loader. |
| `roll_max_deg` | 0 to 60 | 8 | How far the axle turns either way. |
| `roll_rate` | 0.01 to 10 rad/s | 1.0 | How fast it turns with one tyre carrying the pair's whole load. |
| `roll_friction` | 0 to 1 | 0.03 | The share of the pair's load its tyres' imbalance must pass before the pin turns. |
| `roll_spring` | 0 to 1000 | 0 | The spring's share of the pair's standing load at half the track per radian of axle; 0 a free pin. |
| `roll_spring_from_deg`, `roll_spring_to_deg` | 0 to 90, the second past the first | 8, 15 | The body's lean where the spring starts and where it acts whole. |

Each `[[bogie]]` is a walking beam each side.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | |
| `axles` | two axles' names | required | The front axle first, then the one behind it: neighbouring rows of one body, alike in `y`, `track` and `mount`, and on no other bogie. |
| `pitch_max_deg` | 0 to 60 | required | How far a beam turns either way. |
| `rate` | 0.01 to 10 rad/s | required | How fast a beam turns with one wheel carrying the pair's whole load. |

```toml
[wheels]
radius = 0.84
width = 0.60
mass = 400
suspension_min = 0.0
suspension_max = 0.20
suspension_freq = 2.2
suspension_damping = 0.6
tyre_freq = 2.2
tyre_damping = 0.6
rim_radius = 0.3175
friction = 1.0
wear = 4
tyre_pressure = 300
shear_gain = 1
color = [0.16, 0.17, 0.18]
rolling_resistance = 0.03
compact_depth = 0.6

[[axle]]
name = "front_axle"
body = "tractor"
z = -0.425
y = -0.2613
track = 2.18

[[axle]]
name = "mid_axle"
body = "trailer_frame"
z = -3.87
y = -0.4613
track = 2.18
mount = "tyre"

[[axle]]
name = "rear_axle"
body = "trailer_frame"
z = -5.68
y = -0.4613
track = 2.18
mount = "tyre"

[[bogie]]
name = "tandem"
axles = ["mid_axle", "rear_axle"]
pitch_max_deg = 20
rate = 0.6
```

## The hydrostatic drive `[[hydrostatic_drive]]`

The tracks' drive: a hydrostatic pump and a travel motor a belt, run off the engine, each belt following its own lever. One a machine, on the track pair.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | |
| `engine` | the engine's name | required | |
| `tracks` | the track pair's name | required | |
| `left` | a signal, -1 to 1 | required | The left (+x) belt's lever. |
| `right` | a signal, -1 to 1 | required | The right (-x) belt's lever. |
| `brake` | a signal, 0 to 1 | no brake | |
| `range` | `{ share = a signal 0.01 to 1 }` or `{ speed = a signal 0.01 to 1 }`, one of the two | the full speed | The speed range, its share of `top_speed`, normally a select's `value`. With `share`, as the game's dozer's, the range caps how far the levers stroke the pumps, so a low range is a finer lever with the same push. With `speed`, as the game's excavator's travel gear, the range is the travel motors' speed: the levers stroke whole at every range, so one track at full lever and the other at half still turn, a low range slower. |
| `mass` | `"body"` or `"machine"` | `"body"` | What the belts' push is sized to move. `"body"`: the body the tracks stand on, the rest following through its joints, as the game's dozer, whose hull is most of its weight. `"machine"`: a machine whose upper works are held to the tracked body turns as one mass, every body and what its bracket pins, as the game's excavator: while each `brake` ram on a joint of the tracked body holds (none swinging) and until the machine has come to rest with both levers let go, when the tracks' own body holds it again; a light undercarriage under a heavy house turns slowly and slips on `"body"`. |
| `rimpull` | 1000 to 2000000 N | required | Both belts' push together at a stall. |
| `top_speed` | 0.1 to 20 m/s | required | |
| `stroke_s` | 0 to 5 s | 0.3 | How long the pumps take to follow a lever. |
| `brake_rise_s` | 0 to 5 s | 0.1 | How long the brake takes to come on. |
| `pivot_speed` | 0.05 to 1 | 1 | The share of the top speed the belts run at turning about one held track. |
| `turn_speed` | 0.05 to 1 | 1 | The share when counter-rotating. |
| `load_sense` | 0 to 1 | 0 | How far the pumps make up the speed a load takes off the machine: 1 holds its speed into a push, as the game's dozer does; 0 lets a load slow it. |
| `auto_idle_s` | 0 to 10 s | 0 | How long the engine's governor holds its revs off idle after the last lever is let go, a belt's or a pump's that names this drive, through a work cycle's pauses: a real machine's auto-idle. 0 drops to idle at once. |

Outputs: `left_speed` and `right_speed`, each belt's speed in m/s; `speed`, the machine's, m/s; `push`, the belts' push as a share of their full push; `load`, 0 to 1, how hard the drive works the engine; `brake`, 0 to 1, the brake as it stands; `pedal`, -1 to 1, the lever pushed furthest: with `range = { share }` times the range's share, with `range = { speed }` the lever alone.

```toml
[[hydrostatic_drive]]
name = "drive"
engine = "engine"
tracks = "tracks"
left = "travel.left"
right = "travel.right"
brake = "brake.value"
range = { share = "range.value" }
rimpull = 390000
top_speed = 2.6
stroke_s = 0.52
brake_rise_s = 0.1
pivot_speed = 0.44
turn_speed = 0.28
load_sense = 1.0
```

## The wheel drive `[[wheel_drive]]`

The wheels' drive, the game's own for its wheeled machines: an engine through a torque converter and a box of gears to every wheel of its axles on one shaft, with a service brake, a parking brake and the engine's drag on a closed pedal. One a machine, never beside a hydrostatic drive, on an engine with no governor. The pedal flares the converter over `rise_s`, the brake comes on over `brake_rise_s`, and with the pedal up and the machine slow a held brake keeps it standing. The brake pressed at a standstill, or pressed under way and held until the machine is slow, sets the parking brake; the pedal releases it, and `park` pressed at a standstill sets or releases it too. A released parking brake with nobody in the seat lets the machine roll. Going up a slope the engine's power grows by `climb_boost` times the climb's sine. The speed range is the seat's select: its positions are shares of `top_speed`.

The seat's reverse assist works on `throttle` and `brake` where both are controls' values: reverse held while rolling forward brakes at the pedal's depth until the machine is slow, and forward held while rolling backward brakes at the pedal's depth times `shuttle_brake`. The brake and `park` work while the engine is off.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | |
| `engine` | the engine's name | required | |
| `axles` | the axles' names | required | The axles it drives, every one on one shaft: their wheels must come one after another in the machine's numbering of its wheels (see `[[axle]]`). |
| `throttle` | a signal, -1 to 1 | required | The pedal, reverse below 0. |
| `brake` | a signal, 0 to 1 | no brake | The service brake. |
| `park` | a signal, 0 to 1 | no press | The parking brake's press. |
| `rimpull` | 1000 to 2000000 N | required | The wheels' push together at a stall. |
| `top_speed` | 0.1 to 60 m/s | required | In the top range. |
| `rise_s` | 0 to 5 s | 0 | How long the pedal's drive takes to come in. |
| `brake_rise_s` | 0 to 5 s | 0 | How long the brake takes to come on. |
| `climb_boost` | 0 to 10 | 0 | How far the power grows up a slope. |
| `engine_brake` | 0 to 1 | 0 | A drag on the machine with the pedal up, as a share of its weight. |
| `engine_drag` | 0 to 2000000 N | 0 | The engine's drag at the wheels where they overrun the pedal's speed. |
| `engine_drag_speed` | 0.01 to 20 m/s | 2 | How far over the pedal's speed that drag is whole. |
| `engine_drag_downshift` | 0.01 to 1 | 1 | The lowest share of `top_speed` the box shifts down to on overrun, rolling forward. |
| `shuttle_brake` | 0 to 1 | 0 | The share of the brake forward held while rolling backward brakes at. 0 drives instead. |
| `stall_rpm` | 0, or between the engine's `idle_rpm` and `rated_rpm` | 0 | The revs the converter lets the engine run to standing with the pedal down. |
| `gear_ratios` | 1 to 9 numbers, 0.01 to 100 | [1.8] | The forward gears, lowest first; the revs are read through them. |
| `reverse_ratios` | 1 to 9 numbers, -100 to -0.01 | [-1.8] | The reverse gears. |
| `differential_ratio` | 0.1 to 200 | 25 | The final drive. |

Outputs: `speed`, the machine's, m/s, and `load`, 0 to 1, the drive's push over its rimpull, both read after the physics; `brake`, 0 to 1, the brake its wheels were given, the parking brake's and the drag's included; `pedal`, -1 to 1.

```toml
[[wheel_drive]]
name = "drive"
engine = "engine"
axles = ["front_axle", "mid_axle", "rear_axle"]
throttle = "throttle.value"
brake = "brake.value"
park = "park.value"
rimpull = 150000
rise_s = 0.5
brake_rise_s = 0.1
climb_boost = 6.0
top_speed = 14.0
engine_drag = 35000
engine_drag_speed = 2.0
engine_drag_downshift = 0.45
shuttle_brake = 0.70
stall_rpm = 1500
gear_ratios = [6.0, 3.4, 2.0, 1.1]
reverse_ratios = [-1.1]
differential_ratio = 25
```

## The road drive `[[road_drive]]`

The game's truck's drive whole: a steered front axle, an engine whose torque goes through a box of three or so gears chosen off the machine's speed to the driven wheels, a service brake, a parking brake and a handbrake on the wheels behind the first axle. One a machine, never beside a hydrostatic or wheel drive, on an engine with no governor and no `power`. The first of its `axles` steers: both its wheels turn at one angle, moving toward the ask's share of `steer_max_deg` at `steer_rate` and back to straight at the same rate when the ask is let go. The axles after it are driven, the first with them where `four_wheel_drive` is set, all on one shaft; with each pair of wheels on its own differential, `limited_slip` sends the torque to the slower wheel of a pair once one spins that many times faster. The gear goes up once the revs pass `shift_up_frac` of the engine's `rated_rpm` and down once they fall under `shift_down_idle` times its `idle_rpm`, both read off the machine's speed, not the wheels' spin; the revs are the driven wheels' spin through the gear, and the engine's torque at them is `engine_torque` times the torque curve's share there, tapering to nothing at `rated_rpm`. The drive tapers off over the last metre a second under `max_speed`. With the pedal up and the machine slow, someone in the seat, a held brake keeps it standing; the brake pressed at a standstill, or pressed under way and held until the machine is slow, sets the parking brake, and the pedal releases it, as `park` pressed at a standstill sets or releases it too.

The seat's reverse assist works on `throttle` where it is a control's value: reverse held while rolling forward brakes at the pedal's depth until the machine is slow, and then backs it; forward held while rolling backward drives, as the game's truck does. The assist's brake goes to the `brake` control where `brake` is one, and otherwise straight to the drive, so a seat with no brake control of its own brakes by the pedal alone, as the game's truck's seat does, whose Brake key is the handbrake: give that key to `park`. `brake` and `park` work while the engine is off.

Its `axles` must be the machine's first wheels in their order: the first axle the steered one, wheels 0 and 1, the next wheels 2 and 3, and so on, the wheels numbered as `[[axle]]` says. Two or more axles; a third and more are driven with the second, as a 6x4's rear axles on one shaft.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | |
| `engine` | the engine's name | required | |
| `axles` | two or more axles' names | required | The steered axle, then the driven ones, the machine's first wheels in that order. |
| `throttle` | a signal, -1 to 1 | required | The pedal, reverse below 0. |
| `brake` | a signal, 0 to 1 | no brake | The service brake. |
| `park` | a signal, 0 to 1 | no press | The parking brake's press, and the handbrake on the driven axles behind the first. |
| `steer` | a signal, -1 to 1 | no steer | The steer, a share of the lock, plus to the left as a `[[steer]]`'s `ask`. |
| `steer_max_deg` | 1 to 60 degrees | 35 | The lock, each way. |
| `steer_rate` | 0.05 to 20 radians a second | 1.5 | How fast the wheels turn at a full ask. |
| `brake_torque` | 0 to 200000 N m | 3000 | Each road wheel's brake. |
| `max_speed` | 0.1 to 60 m/s | 15 | The drive tapers off under it. |
| `range_box` | true or false | false | A range box behind the gears, worked by the item's select: each position is its share of `max_speed`, and a lower range pulls that much harder. Without it a select does nothing to a road drive. |
| `four_wheel_drive` | true or false | false | The first axle is driven too. |
| `limited_slip` | 1 to 10 | 1.1 | How many times faster one wheel of a pair spins before the torque goes to the other; 1 is an open differential. |
| `engine_torque` | 1 to 100000 N m | 800 | The engine's torque at its peak. |
| `torque_curve` | three numbers, 0 to 2 | [0.8, 1.0, 0.8] | The torque's share at idle, at its peak and at `rated_rpm`. |
| `torque_peak_at` | 0.01 to 0.99 | 0.66 | Where between idle and `rated_rpm` the peak stands. |
| `shift_up_frac` | 0.1 to 1 | 0.85 | The share of `rated_rpm` a gear shifts up past. |
| `shift_down_idle` | 0 to 5 | 1.5 | How many times `idle_rpm` a gear shifts down under. |
| `engine_inertia` | 0 to 100 kg m2 | 2 | The flywheel's, felt at the driven wheels through the gear. |
| `gear_ratios` | 1 to 9 numbers, 0.01 to 100 | [1.8] | The forward gears, lowest first. |
| `reverse_ratios` | 1 to 9 numbers, -100 to -0.01 | [-1.8] | The reverse gear, the first of them. |
| `differential_ratio` | 0.1 to 200 | 25 | The final drive. |

Outputs: `speed`, the machine's, m/s, and `load`, 0 to 1, the drive's push over what the engine's torque in first gear pushes, both read after the physics; `brake`, 0 to 1, the brake the second axle's wheels were given, the service brake's, the standing hold's, the parking brake's and the handbrake's most, which a `[[hitch]]` brakes its trailer with as the game's truck does; `pedal`, -1 to 1. Another player's game reads the steer off the machine's state; a script has no reading of it: the steering wheel is turned by the driver's `rim` (see "The driver `[[driver]]`").

```toml
[[road_drive]]
name = "drive"
engine = "engine"
axles = ["front_axle", "rear_axle"]
throttle = "throttle.value"
brake = "brake.value"
park = "park.value"
steer = "steer.value"
engine_torque = 650
gear_ratios = [4.0, 2.4, 1.5]
reverse_ratios = [-4.0]
differential_ratio = 5.5
four_wheel_drive = true
limited_slip = 1.4
steer_max_deg = 35
steer_rate = 2.0
brake_torque = 5000
max_speed = 28
shift_up_frac = 0.95
engine_inertia = 0.6
```

## The grade hold `[[grade_hold]]`

The game's grade hold on a cutting edge: the grade sticks, the seat's grade rows (hold, lock, offset, area) and the AUTO line, which hold a surface for the edge to follow, and whose captions name the tool the blade, or the bucket where the edge is what the bracket or the coupler pins. The hold measures; the step script moves the rams to follow it (`machine.grade`), or the row's `servo` does by the game's wheel loaders' law, or by the game's excavator's with `keeps`, so a grade hold needs a step script or a servo. One a machine.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | |
| `body` | a body's name | required, optional with `edge = "pinned"` | The body whose pitch and roll its readout reads, normally the hull. A pinned edge's hold without one has no readout, as the game's loaders. |
| `edge` | `{ body, across = [1, 0, 0] or [-1, 0, 0], width = 0.1 to 20 m }`, all required, or `"pinned"` | required | The edge: the lowest corner of `body`'s shapes across their middle, running along that body's x, `across` the way toward its +x end and `width` its length. `"pinned"`, on an item with a `[bracket]`, is the edge of what the bracket pins, the game's own: a bucket's or the flipper's cutting lip, a fresh level take holding the bucket's bottom; with a plow, the forks, the jib or nothing pinned there is no edge, so Hold grade is refused and a hold that is on lets go. On an item with a `[coupler]` it is the cutting lip of the tool the coupler pins, the game's buckets or an item with `[s_pins]`, along that tool's own x; none with nothing pinned. |
| `engine` | the engine's name | required | The hold is engaged only while it runs. |
| `tilt_lock` | true or false | false | Whether the Tilt lock can lock the tilt to the held cross grade. Refused with a `servo`, which levels no cross grade. |
| `step` | 0.005 to 0.1 m | 0.02 | How far a press of Hold offset down or up moves the hold's offset. |
| `offset_max` | 0.1 to 5 m | 3.0 | How far the offset goes either way. |
| `releases` | a toggle control's name | none | The toggle a take of the hold lets go, such as Float. |
| `servo` | a table, below | none | The game's wheel loaders' servo in place of a script's, with `edge = "pinned"` on a bracket's tool, or with `keeps` the game's excavator's on a coupler's. |

The `servo` drives one ram while the hand works a second that moves the edge too, the loader's lift under the hand's curl: the driven ram is asked at its full rate whatever the Hydraulic speed to keep the edge on the held surface through the hand's lever and the machine's own pitch and heave, and the second is slowed only as far as the driven one cannot cancel it. The driven ram's hinge, its pivot and axis, and the second ram's joint's pivot, which the first carries and which keeps the tool's attitude, as the loader's Z bar does, give the edge's rise per radian of each. The hand's levers are the two rams' rows' asks; a step script's `Ram:ask` of either takes the servo's place, and its `Ram:command` of the driven ram reads the servo's ask. A drive lever past `release` lets the hold go. Taken on a tool rolled back more than `tip_deg` above the held surface's slope, the servo tips it down to that on the second ram, the driven one cancelling the tip so the edge comes down onto the level from above; a curl lever past `release` ends the tip. While the step script is stopped there is no edge, since the servo assumes the attitude a script's levelling keeps.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `drives` | a pumped ram's name, on a hinge | required | The ram the hold drives, the lift. |
| `slows` | a pumped ram's name, on a hinge or a gimbal's axis, another | required | The ram the hand works that the hold slows, the curl. |
| `gain` | 1 to 40 | 10 | The share of the driven ram's full rate asked per metre the edge stands off the held surface (the game's `hold_gain`). |
| `release` | 0 to 0.3 | 0.1 | The share of a full lever a drive lever must pass to let the hold go (`hold_release`). |
| `ride` | 0 to 1 | 0 | The share of the machine's own rise at the edge the hold cancels at 60 Hz, half that at 30 (`hold_ride`). |
| `tip_deg` | 0 to 30 degrees | 0 | The tip a take gives a rolled back tool, 0 none (`hold_tip_deg`). |

```toml
[[grade_hold]]
name = "hold"
body = "hull"
edge = { body = "blade", across = [1.0, 0.0, 0.0], width = 4.08 }
engine = "engine"
tilt_lock = true
releases = "float"
step = 0.02
offset_max = 3.0
```

A wheel loader's, on its bucket, its servo the game's large loader's:

```toml
[[grade_hold]]
name = "hold"
edge = "pinned"
engine = "engine"
releases = "float"
servo = { drives = "lift_ram", slows = "tilt_ram", gain = 5, release = 0.1, ride = 0.5, tip_deg = 10 }
```

With `keeps`, the servo is the game's excavator's, on what the `[coupler]` pins: the hold drives the boom (`drives`) to keep the tool's lip on the held surface and the bucket ram (`keeps`, the coupler's own ram) to keep the tool's attitude, the turns of the boom, the arm and the bucket together, taken as the servo comes in; a `keeps` lever past `release` trims that attitude with the hold kept. The arm (`slows`) and the swing (`swing`) stay the hand's, slowed only as far as the boom cannot cancel what they do, each by what its ram has lately really moved, so a ram stalled against the ground or held at its stop is not cancelled. The `drives` ram's own lever past `release` lets the hold go once it has stood inside the band since the take, and never while Hold grade's held row has the hold. `press` keeps the hold from pressing the tool down onto ground it cannot cut harder than `press` newtons per metre still to go, so a swing still swings; 0 presses at the boom's rating.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `drives` | a pumped ram's name, on a hinge | required | The boom. |
| `keeps` | the `[coupler]`'s ram | required | The bucket ram, which keeps the pinned tool's attitude. |
| `slows` | a pumped ram's name, on a hinge | required | The arm, the hinge between `drives` and `keeps`, each carrying the next, about the bucket's axis where the boom turns about the opposite. |
| `swing` | a pumped ram's name, on a hinge | none | The swing, the hinge that carries the boom's parent, slowed as the arm is; the one ram of the servo that may turn for ever (`turns = true`). |
| `gain` | 1 to 40 | 10 | The share of the boom's full rate asked per metre the lip stands off the held surface, and the attitude's own per radian (the game's `hold_gain`, 2 on its excavator). |
| `release` | 0 to 0.3 | 0.1 | The share of a full lever the boom's lever must pass to let the hold go, and the bucket's to trim (`hold_release`). |
| `press` | 0 to 2000000 N/m | 0 | `hold_press`: the most the hold presses the tool onto ground it cannot cut, per metre still to go. |

`ride` and `tip_deg` are the loaders' and refused beside `keeps`, as `tilt_lock` is; `swing` and `press` are refused without it. The excavator's, on what its coupler pins:

```toml
[[grade_hold]]
name = "hold"
edge = "pinned"
engine = "engine"
servo = { drives = "boom_ram", keeps = "bucket_ram", slows = "stick_ram", swing = "swing_ram", gain = 2, release = 0.1, press = 300000 }
```
