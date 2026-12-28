# Wheel, Frame and Drivetrain Rows

## Wheels `[[wheel]]`

One ground contact, the game's own for a wheel or a track station: it bears on the ground, packs it, shears it, rolls and pushes the body it stands on. Each row is one wheel with figures of its own, under the names of the older `[wheels]` table's keys and with the game's defaults where left out, except two that differ from `[wheels]`: `wear` is 2 where `[wheels]` leaves no mark at 0, and `compact_depth` is 0.6 where `[wheels]` has 0.3, so a wheel that states neither marks and packs the ground as the game's pickup does. A wheel rolls along its mount's z and its strut runs down its mount's y: on a body that is the item's own +z and -y, and on a `[[frame]]` the frame's, so a steered, cambered or raked wheel is a wheel on a frame turned so. Its name is its shaft in the drivetrain (see "The drivetrain"); a wheel no drivetrain row names rolls free.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | Its unit's name, which signals read its outputs by, and its shaft's. |
| `like` | an earlier `[[wheel]]`'s name | none | Copies that row's keys as it read them, its own `like` included; this row's own keys win key by key, a table whole, a `strut` or `tyre` it states drops the other mount it would have copied, and `name` is never copied. Both sides of a machine are written out: there is no mirror. |
| `on` | a body's or a `[[frame]]`'s name | required | What carries it: a body that neither cuts nor bears and is no posed part, or a frame, standing on the body the frame's chain of parents ends in. |
| `at` | [x, y, z], each -20 to 20 m | required | A strut's top, the point its travel is measured down from, or a tyre's hub, in the item's frame at rest with every frame at 0. |
| `strut` | `{ travel = [min, max], freq, damping }` | one of `strut` and `tyre` | A sprung strut: `travel`, 0 to 2 m each, the min not over the max, [0.05, 0.35], how far down from `at` the hub stands, short to long; `freq`, 0.1 to 20 Hz, 2.0, the bounce its spring gives its share of the weight; `damping`, 0 to 5, 0.6, a share of critical. |
| `tyre` | `{ freq, damping, rim_radius }` | one of `strut` and `tyre` | The hub fixed at `at`, the tyre's own give its spring: `freq`, 0.1 to 20 Hz, 2.0; `damping`, 0 to 5, 0.6; `rim_radius`, 0.01 to 3 m and under `radius`, 0.3, where the give stops. A tyre whose `radius` is 0.3 m or less states its `rim_radius`. |
| `radius` | 0.05 to 3 m | required | |
| `width` | 0.05 to 3 m | required | |
| `mass` | 1 to 10000 kg | 200 | How fast it spins up and locks, and its unsprung mass. |
| `friction` | 0.1 to 3 | 1.0 | The rubber's own grip where no soil is under it. |
| `longitudinal_friction`, `lateral_friction` | 0.1 to 5 | 1.0, 1.0 | Its share of the grip under it along its roll and across it. A station's are its track's (see `[[track]]`). |
| `keyed` | 0 to 1 | 0 | How far the tread bites into the ground: 0 a plain tyre, 1 a chained one or a steel shoe. |
| `wear` | whole number, 0 to 7 | 2 | The mark one pass leaves on the ground's surface: 1 light, 2 the game's pickup, 4 the heaviest of the game's machines. At 0 the wheel draws no lane and wears no sod under it. |
| `tyre_pressure` | 10 to 2000 kPa | 300 | A softer tyre stands on a longer patch and sinks less. |
| `shear_gain` | 0.1 to 10 | 5 | How much ground a slipping wheel tears up: 1 the construction machines'. |
| `slide_shear` | 0 to 10 | 0 | How much a wheel sliding across its roll ploughs the strip it sweeps. |
| `compact_depth` | 0.02 to 2 m | 0.6 | How deep its weight packs the ground under it. |
| `rolling_resistance` | 0 to 0.3 | 0.03 | The drag of its rolling, as a share of the weight it carries. |
| `ride_damping` | 0 to 2 | 0 | How much its bounce is calmed, as a share of critical. |
| `flat_length` | 0.05 to 3 m | none | The length of ground it stands on, a track station's share of the belt; left out, a tyre's patch is its load over its `tyre_pressure`. |
| `drum` | `{ berm, beside }` | none | Makes the wheel a roller's rigid steel drum: see below. Both keys may be left out, `drum = {}`. |
| `tread` | `"smooth"` or `"none"` | by the wheel | What it prints in its lane in place of its own pattern: a plain rolled band, or nothing. Left out, a wheel prints lugs, one under 0.2 m wide knobs, a track's station grousers and a drum a smooth band. |

A `drum` stands on a `strut`, never on a `tyre`, and in no track's path. `berm`, 0 to 1, 0.1, is the share of its pressure under which ground gives way to it: ground that carries that share only settles under the drum and is not pushed aside, 1 being a tyre's and 0 a drum that never pushes ground aside. A narrow drum is one wheel. A wide one is two, side by side on struts of their own so it can lean across the ground, as the game's roller's is: each names the other as its `beside`, and the game then reads them as one drum, presses the ground under their seam once and prints one band across both. The two have the same `on` and `radius`, `at`s that differ along x alone, y and z within 0.001 m, and faces that meet: their `at`s half their two widths apart, within 0.01 m.

```toml
[[wheel]]
name = "drum_right"
on = "drum_frame"
at = [-0.525, 0.95, 1.5]
strut = { travel = [0.05, 0.25], freq = 3.0, damping = 0.6 }
radius = 0.75
width = 1.05
mass = 1500
drum = { berm = 0.1, beside = "drum_left" }

[[wheel]]
name = "drum_left"
like = "drum_right"
at = [0.525, 0.95, 1.5]
drum = { berm = 0.1, beside = "drum_right" }
```

A drum's `like` copies `drum` whole, `beside` among it, so the second half states its own. Draw a wide drum's one model part with the rig file's `[[road_wheel]] wheels`, naming both halves' hubs.

A machine has at most 32 wheels, every track's stations among them. Its springs are rated on its standing weight: each wheel carries the share that stands the machine level, the whole mass shared over its grounded wheels, a raised track wheel left out, so that nothing tips it about its centre of mass, as the game's machines' two axle lines are rated, and `machine.rate` adds its point load to it. It is put down with its lowest wheel on the ground at its rest sag.

Outputs: `load`, newtons the ground carries under it, its own weight among them, so a standing machine's wheels sum to its whole weight; `spin`, rad/s, its track's where it is in a path; `slip`, m/s along its roll, plus where the tread runs ahead of the ground; `travel`, m its strut stands in from full length, or its tyre's give; `contact`, 1 standing on something, 0 in the air.

```toml
[[wheel]]
name = "front_left"
on = "kingpin_front_left"
at = [1.0, -0.20, 2.70]
strut = { travel = [0.05, 0.30], freq = 1.5, damping = 0.4 }
radius = 0.55
width = 0.35
mass = 100
ride_damping = 0.3
compact_depth = 0.6

[[wheel]]
name = "front_right"
like = "front_left"
on = "kingpin_front_right"
at = [-1.0, -0.20, 2.70]
```

## Frames `[[frame]]`

A frame is a place on a body or on another frame that the wheels on it are mounted to: fixed, turning about an axis or sliding along one. It is a transform and nothing else: no mass, no body, no shape, nothing the physics pushes. An asked frame goes where its signal says at its rate, whatever stands in its way; a free frame turns as the ground's push on its wheels turns it, as the game's oscillating loader axle and the hauler's walking beams do. One motion a frame; two motions are two frames, the second's `parent` the first.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | Its unit's name: no body, unit row or other frame has it. |
| `like` | an earlier `[[frame]]`'s name | none | Copies its keys as a wheel's `like` does; a `turn` or `slide` it states drops the other, its own `free` drops a copied `ask` and `rate`, and its own `ask` a copied `free`. |
| `parent` | a body's or an earlier `[[frame]]`'s name | required | What it is fixed to and moves on. |
| `at` | [x, y, z], each -20 to 20 m | required | Its origin, the point it turns about or slides from, in the item's frame at rest with every frame at 0. |
| `rot_deg` | [x, y, z], each -360 to 360 degrees | [0, 0, 0] | Its fixed turn on its parent: about x, then about y, then about z, each about the parent's axes. A camber, a raked strut or a pod turned to its own axis. |
| `turn` | `{ axis, min_deg, max_deg }` | none | It turns about `axis`, [x, y, z] in the frame's own axes after `rot_deg`, of any length but none, from `min_deg`, -180 to 0, to `max_deg`, 0 to 180, the two not equal. Turned about +y a positive angle turns a wheel's front to the left, +x. |
| `slide` | `{ axis, min, max }` | none | It slides along `axis` from `min`, -2 to 0 m, to `max`, 0 to 2 m, the two not equal. Not with `turn`. |
| `ask` | a signal, -1 to 1 | required on a `turn` or `slide` that is not `free` | Where it goes: a positive ask is that share of `max_deg` or `max`, a negative one that share of `min_deg` or `min`, 0 its rest. |
| `rate` | 1 to 3600 degrees a second on a turn, 0.01 to 10 m/s on a slide | required with `ask` | How fast it goes there, at most (see "What the running gear does not do yet"). |
| `free` | `{ rate, friction }` | none | On a `turn` alone, in place of `ask` and `rate`: the ground's push on its wheels turns it, the side carrying more rising, as an oscillating axle turns, until they carry alike or it meets its stop. `rate`, 0.01 to 10, 1, how fast it turns with one side carrying the whole; `friction`, 0 to 1, 0.03, the share of the load the imbalance must pass before it turns. A free frame has a wheel under it, on it or on a frame under it. |

A fixed frame, with neither `turn` nor `slide`, states no `ask`, `rate` or `free`. Every moving frame takes one of the machine's 32 state slots (see "Joints"): its place is saved and sent to other players. A frame needs the item to have `[[wheel]]` rows. An item has at most 64 frames.

Outputs: a moving frame's `angle`, degrees, or `travel`, m, where it stands; a fixed frame has none.

```toml
[[frame]]
name = "kingpin_front_left"
parent = "hull"
at = [1.0, -0.20, 2.70]
turn = { axis = [0, 1, 0], min_deg = -26, max_deg = 30 }
ask = "steer.value"
rate = 40

[[frame]]
name = "kingpin_front_right"
like = "kingpin_front_left"
at = [-1.0, -0.20, 2.70]
turn = { axis = [0, 1, 0], min_deg = -30, max_deg = 26 }
```

## Tracks `[[track]]`

A belt over a path of `[[wheel]]` rows, the stations, all turning at one speed: the game's Bandvagn's tracks, sprung road wheels each bearing on its share of the belt, not the dozer's rigid frame. A raised wheel in the path, a drive sprocket or an idler, meets rocks and logs but not the soil, and the belt's ends ramp up to it. A track's name is its shaft in the drivetrain: a diff, a gear or a brake drives it by that name, never by its wheels'.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | Its unit's name and its shaft's: no wheel or other track has it. |
| `like` | an earlier `[[track]]`'s name | none | Copies its keys as a wheel's `like` does. |
| `path` | 2 or more `[[wheel]]` names | required | The wheels it runs over, in order along it, each on a `strut`, each in one path at most. |
| `inertia` | 0.1 to 10000 kg m² | 10 | The belt's and its wheels' spin inertia, as one. |
| `damping` | 0 to 10 a second | 0.5 | The share of its spin it loses a second to its own drag. |
| `longitudinal_friction` | 0.1 to 5 | 1.5 | The belt's grip along its run. |
| `lateral_friction` | 0.1 to 5 | 1.2 | And across it. |

A path wheel whose lowest point at rest, at its spring's sag, stands more than 0.02 m over the lowest path wheel's is raised; the others are grounded and stand on the belt, so they have one `radius`, and a track has two or more of them. A grounded station's shoe is its `flat_length`, best its share of the belt on the ground, about its spacing from the next station. A track whose wheels all stand on one body, on it or on frames that do not move, is a shape on that body too, so the belt meets what it runs into between its stations; one with a station on a moving frame, or across two bodies, has none, and only its stations meet the ground and what is on it. At most 16 tracks.

Outputs: `spin`, the belt's rad/s; `speed`, its shoes' m/s, the spin times the grounded wheels' radius; `load`, newtons its wheels carry together; `contact`, how many of its wheels stand on something.

```toml
[[track]]
name = "left_track"
path = ["left_sprocket", "left_road_a", "left_road_b", "left_road_c", "left_road_d", "left_idler"]
inertia = 20
lateral_friction = 1.0

[[track]]
name = "right_track"
like = "left_track"
path = ["right_sprocket", "right_road_a", "right_road_b", "right_road_c", "right_road_d", "right_idler"]
```

## The drivetrain `[[motor]]`, `[[gear]]`, `[[diff]]`, `[[clutch]]`, `[[brake]]`

The rows that drive and brake the `[[wheel]]` and `[[track]]` rows: each joins shafts by name, so they draw any drivetrain as a tree from the engine down. A shaft is a plain name: a wheel's or a track's, which turns that wheel or belt, or a new name a row's `out` gives a shaft of its own, such as `"crank"` or `"prop"`. Shafts are never written as signals: a signal key takes `"<unit>.<output>"`, a shaft key a bare name.

- A shaft is the `out` of one row at most, and the `in` of any number: several rows taking one shaft as their `in` share its torque evenly and turn as one, a rigid tee.
- A wheel or a track is never an `in`: it is where a shaft ends. A wheel in a track's path is no shaft at all; its track is.
- A shaft no wheel or track names is the `in` of a row, so every shaft ends at the ground, and no chain of rows comes back to a shaft above it.
- A gear turns its `in` `ratio` times for one turn of its `out`, so 4 is a reduction that turns four times the torque out; a diff turns its `in` `ratio` times the mean of its two `out`s. A negative ratio turns its `out` the other way. Each ratio is 0.01 to 100 either way, and the ratios multiplied together from a motor's `out` or a brake's `on` down to each wheel or track, through every ratio a box may pick, are within 10000 to 1 either way.

A wheel and a track no row names rolls free. Each row's `name` is a unit's name, unique across every unit row, and each kind has at most 64 rows. Each row takes a `like`, an earlier row of its own kind, as a wheel's does; a gear's own `ratio` or `ratios` drops the other.

`[[motor]]` is the engine's torque on a shaft: its revs are that shaft's spin, read up from the wheels through the ratios, between its engine's `idle_rpm` and `rated_rpm`, and its torque follows its curve at those revs, tapering to nothing at `rated_rpm`, times the throttle, while the engine runs. Its spin inertia reaches the wheels through the ratios, shared evenly over the wheels and tracks it drives, and each of them spins no faster than `rated_rpm` through its own ratios, so one wheel spinning on an open differential stops at the speed both would have at `rated_rpm`. Its `inertia` is 0.6 where left out, the game's pickup's, where a `[[road_drive]]`'s `engine_inertia` is 2. A negative throttle turns it backward at the same torque, so a machine reverses with no reverse gear; a throttle against the shaft's spin is not tapered at `rated_rpm`, so a machine rolling past it can still be driven back. Its engine has no `governor`; the engine's revs, its readout and its sounds follow the first motor's, unless the engine states `revs`. With `revs` they follow that signal, for a machine whose engine runs at the revs its driver sets while its pumps turn the wheels, and the motor is what it was: its torque and its `rpm` are read at its own shaft. A motor is a drive, so a seat on `[[wheel]]` rows needs one.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | |
| `engine` | the `[[engine]]`'s name | required | |
| `out` | a shaft | required | The crank. |
| `throttle` | a signal, -1 to 1 | required | The pedal, backward below 0. |
| `torque` | 1 to 100000 N m | required | At the curve's peak. |
| `torque_curve` | three numbers, 0 to 2 | [0.8, 1.0, 0.8] | The torque's share at idle, at its peak and at `rated_rpm`. |
| `torque_peak_at` | 0.01 to 0.99 | 0.66 | Where between idle and `rated_rpm` the peak stands. |
| `inertia` | 0 to 100 kg m² | 0.6 | The flywheel's, the game's pickup's by default, felt at the wheels through the ratios squared: 1.5 through a first gear of 4.5 and a differential of 6.8 weighs on each of two tracks as 7.8 t would, and such a machine never spins them. |

Outputs: `rpm`, its revs; `torque`, N m it put on its shaft this tick, negative backward.

`[[gear]]` is a fixed ratio or a box of them. With `ratios` and a `select`, the signal's value rounded picks one, 1 the first, and 0 or a number past the list is neutral, which turns nothing below it. With `ratios` and no `select` the box shifts itself, from its first ratio: up once the motor's revs pass `shift_up_frac` of its engine's `rated_rpm`, down once they fall under `shift_down_idle` times its `idle_rpm` and only where the lower ratio leaves the revs under the shift-up point, and after a shift down under more than half throttle not up again for `shift_hold_s`, so a climb that pulls it down holds the lower gear. A box that shifts itself has every ratio forward.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | |
| `in`, `out` | shafts | required | |
| `ratio` | -100 to 100, 0.01 or more either way | one of `ratio` and `ratios` | One fixed ratio. |
| `ratios` | 1 to 9 numbers, each as `ratio` | one of `ratio` and `ratios` | The box's ratios, lowest gear first. |
| `select` | a signal, 0 to 9 | none | Picks a ratio of `ratios`, 1 the first and 0 neutral. |
| `shift_up_frac` | 0.1 to 1 | 0.85 | Only on a box that shifts itself. |
| `shift_down_idle` | 0 to 5 | 1.5 | Only on a box that shifts itself. |
| `shift_hold_s` | 0 to 30 s | 3 | Only on a box that shifts itself. |

Outputs: `gear`, 1 its first ratio, 2 its second, 0 neutral; `ratio`, the one in use, 0 in neutral.

`[[diff]]` shares its `in` between two shafts, which may turn at different speeds, half its torque to each: an open differential, so one that spins on mud takes all the speed and the other no more torque than it. `limited_slip` sends the whole to the slower once one turns that many times faster, as a road drive's does; `lock` turns the two as one while it stands.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | |
| `in` | a shaft | required | |
| `out` | two shafts, [a, b] | required | |
| `ratio` | -100 to 100, 0.01 or more either way | 1 | The final drive. |
| `limited_slip` | 1 to 10 | none | How many times faster one side turns before the torque goes to the other. |
| `lock` | a signal, 0 to 1 | none | Locked while it stands at 0.5 or over: both sides turn at one speed. |

`[[clutch]]` joins its two shafts while it is engaged and cuts them while it is open: one engaged turns its `out` with its `in`, one to one.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | |
| `in`, `out` | shafts | required | |
| `engage` | a signal, 0 to 1 | required | Engaged while it stands at 0.5 or over. |

`[[brake]]` holds shafts against turning, through the ratios below them to their wheels and tracks: a brake on a wheel or a track holds it alone, one on a shaft above a diff holds both its sides, and one above a gear in neutral holds nothing.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | |
| `on` | 1 to 64 shafts | required | |
| `torque` | 0 to 1000000 N m | required | On each shaft at an ask of 1. |
| `ask` | a signal, 0 to 1 | required | How much of it is on. A control it reads works with the engine off, cranking or stalled, so a driver can always brake. The most any brake asks lights the brake lamps, and an empty seat's `unseated` brake does not. |
| `rise_s` | 0 to 5 s | 0 | The seconds a whole `ask` takes to come on; let go, the brake is off at once, and an empty seat's `unseated` is on at once. |
| `unseated` | 0 to 1 | 1 | How much is on while nobody sits in the seat, in place of `ask`: 1 a parking brake that holds an empty machine, 0 one that lets it roll. On a machine with no seat the ask alone. |

`[[diff]]`, `[[clutch]]` and `[[brake]]` have no outputs.

```toml
[[motor]]
name = "diesel"
engine = "engine"
out = "crank"
throttle = "throttle.value"
torque = 1300
torque_curve = [0.8, 1.0, 0.85]
torque_peak_at = 0.55
inertia = 0.4

[[gear]]
name = "box"
in = "crank"
out = "prop"
ratios = [4.5, 2.6, 1.6, 1.0]

[[diff]]
name = "rear"
in = "prop"
out = ["left_track", "right_track"]
ratio = 6.8
lock = "diff_lock.value"

[[clutch]]
name = "front_drive"
in = "prop"
out = "front_prop"
engage = "four_wd.value"

[[diff]]
name = "front_axle"
in = "front_prop"
out = ["front_left", "front_right"]
ratio = 12.47

[[diff]]
name = "second_axle"
like = "front_axle"
out = ["second_left", "second_right"]

[[brake]]
name = "service"
on = ["front_left", "front_right", "second_left", "second_right", "left_track", "right_track"]
torque = 5000
ask = "brake.value"
unseated = 1
```

## Exciters `[[exciter]]`

The eccentric shaft that vibrates a roller's drum. While it runs, its drums pack the ground under them toward the density that ground reaches vibrated, past what their weight alone packs it to, by the time they stand over it, so a slow pass packs more than a fast one; with `level_s` they even the ground across under them too. It draws nothing and makes no sound: give the sound a `[[loop_voice]]`, and shake the drawn frames and drums from the render script with `Body:nudge`, as the `drum_roller` example does.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | |
| `on` | 1 to 8 `[[wheel]]` names | required | The drums it is in, each a wheel with `drum` and in one exciter at most. Name both halves of a wide drum. |
| `run` | a signal, 0 to 1 | required | Running while it stands at 0.5 or over. |
| `pack_s` | 0.01 to 10 s | required | How long it takes to close most of the gap to the vibrated density, 63 percent of it: shorter packs faster. |
| `level_s` | 0.01 to 10 s | none | How long it takes to even most of the ground across under the drum; left out, it evens nothing. |

An exciter puts nothing on the seat card: the control that switches it has its line there by its own `shows` (see "Controls"), as the `drum_roller` example's Vibration has. In the seat of any machine with a drum the card shows GROUND, with nothing to write for it: the material under the drum, how packed it is of the best it reaches under that drum, and whether it is packing, needs vibration, is too wet or is done. A drum in no exciter is never told it needs vibration: the ground is done where its weight alone has packed it as far as it goes.

An item has at most 8 exciters, and an exciter has no outputs. It runs on its signal alone: a seat's control stands at 0 while the engine does not run, so a toggle's exciter stops with the engine, but one on a `[[value]]` or on 1 stops only when its signal does. Every player's game sees whether it runs, whatever its signal is.

```toml
[[exciter]]
name = "drum_shaft"
on = ["drum_right", "drum_left"]
run = "vibration.value"
pack_s = 0.1
level_s = 0.3
```

A step script reads any output by its name, `machine.signal("front_left.load")` (see "The calls"), and every output is a signal any row's input may name, such as a frame asked by a wheel's `travel`.

## Running gear recipes

Each is a few rows; `examples/running_gear` has them whole, and `examples/drum_roller` a roller: a drum of two halves, an exciter and a drive its step script meters.

A tyre steered at its kingpin: a frame turning about its upright at the hub, the wheel on it at the same point, so the tyre turns on its own patch.

```toml
[[frame]]
name = "kingpin_left"
parent = "hull"
at = [1.0, -0.20, 2.70]
turn = { axis = [0, 1, 0], min_deg = -30, max_deg = 30 }
ask = "steer.value"
rate = 40

[[wheel]]
name = "front_left"
on = "kingpin_left"
at = [1.0, -0.20, 2.70]
strut = { travel = [0.05, 0.30] }
radius = 0.55
width = 0.35
```

Ackermann: the inner wheel of a turn turns further than the outer, so each side's limits differ. Steering left, ask +1, the left wheel is the inner: `max_deg = 30` on the left kingpin and `max_deg = 26` on the right, mirrored to the other side, as the half-track's first axle.

```toml
turn = { axis = [0, 1, 0], min_deg = -26, max_deg = 30 }  # the left kingpin
turn = { axis = [0, 1, 0], min_deg = -30, max_deg = 26 }  # the right kingpin
```

Several steered axles, each at its own angle: one `ask` on every kingpin, each axle's limits its own. The half-track's second axle turns 16 degrees to the first's 30.

Counter-steer on a rear axle: its kingpins asked by the same signal, about the upright reversed, so a full left ask turns the rear wheels to the right.

```toml
turn = { axis = [0, -1, 0], min_deg = -15, max_deg = 15 }
ask = "steer.value"
```

Crab and counter-steer at a switch: the rear kingpins turn as the front about +y, asked by a `[[value]]` the step script sets from the steer, the same way for crab and the other way for counter-steer.

```toml
[[value]]
name = "rear_steer"

[[frame]]
name = "rear_kingpin_left"
parent = "hull"
at = [1.0, -0.20, -2.0]
turn = { axis = [0, 1, 0], min_deg = -15, max_deg = 15 }
ask = "rear_steer.value"
rate = 30
```

```lua
local rear = machine.value("rear_steer")

function step(dt: number)
	local steer = machine.lever("steer")
	rear:set(if machine.lever("crab") > 0.5 then steer else -steer)
end
```

A walking beam: a free frame turning about the item's x through the beam's pivot, a wheel at each end; it tips until both carry alike, as the hauler's tandem does.

```toml
[[frame]]
name = "left_beam"
parent = "frame"
at = [1.0, -0.40, -3.0]
turn = { axis = [1, 0, 0], min_deg = -15, max_deg = 15 }
free = { rate = 0.6 }

[[wheel]]
name = "left_mid"
on = "left_beam"
at = [1.0, -0.40, -2.3]
tyre = { freq = 2.0, damping = 0.6, rim_radius = 0.35 }
radius = 0.6
width = 0.5

[[wheel]]
name = "left_rear"
like = "left_mid"
at = [1.0, -0.40, -3.7]
```

A pendulum axle: a free frame turning about the item's z through the axle's pin, one wheel each side, as the wheel loader's oscillating rear axle.

```toml
turn = { axis = [0, 0, 1], min_deg = -8, max_deg = 8 }
free = { rate = 1.0, friction = 0.03 }
```

Camber: a fixed frame turned by `rot_deg` about the item's z, the wheel on it. Turned +3 degrees, a left wheel's top leans in, toward -x, and its strut leans with it; the right wheel's frame turns -3.

```toml
[[frame]]
name = "camber_left"
parent = "hull"
at = [1.0, -0.20, 2.70]
rot_deg = [0, 0, 3]
```

A camber on a steered wheel is two frames, the kingpin's turn first and the camber's frame on it.

A half-track: tyres on kingpins in front, and a `[[track]]` each side behind them over a raised sprocket, road wheels on struts and a raised idler, a motor driving the tracks through a diff and, through a clutch, the front axle at the tracks' speed (its ratio the tracks' times the tyres' radius over the road wheels'). `examples/running_gear`'s `half_track.toml` is one whole.

Skid steer: the two tracks on one open diff, each with a brake of its own worked by its own hold control, so a held track stops and the other drives the machine round it. A steering brake lets the machine roll when nobody is in the seat, `unseated = 0`, and a service brake on both holds it.

```toml
[[brake]]
name = "left_steer"
on = ["left_track"]
torque = 6000
ask = "steer_left.value"
unseated = 0

[[brake]]
name = "right_steer"
like = "left_steer"
on = ["right_track"]
ask = "steer_right.value"
```

An ATV on track pods: four short tracks, each on a free frame pitching about the item's x over its middle road wheel, so a pod follows the ground; the front pods' frames are children of kingpin frames that steer them.

```toml
[[frame]]
name = "front_left_steer"
parent = "hull"
at = [1.25, -0.25, 1.6]
turn = { axis = [0, 1, 0], min_deg = -30, max_deg = 30 }
ask = "steer.value"
rate = 30

[[frame]]
name = "front_left_pod"
parent = "front_left_steer"
at = [1.25, -0.25, 1.6]
turn = { axis = [1, 0, 0], min_deg = -20, max_deg = 20 }
free = { rate = 1, friction = 0.03 }
```

Part-time four-wheel drive: the front axle's diff behind a `[[clutch]]` a toggle engages, as in the example above; open, the front wheels roll free.

A diff lock: `lock = "diff_lock.value"` on the `[[diff]]`, a toggle's value. Locked, a wheel or track on ice turns with the one that grips, and the machine climbs on the one with grip.

A manual box: `ratios` with a `select`. The step script keeps the gear in a `[[value]]` that two press controls step, 0 neutral.

```toml
[[value]]
name = "gear_lever"

[[gear]]
name = "box"
in = "crank"
out = "prop"
ratios = [5.0, 3.0, 1.8, 1.0]
select = "gear_lever.value"
```

```lua
local lever = machine.value("gear_lever")
local gear = 1

function step(dt: number)
	if machine.pressed("shift_up") then gear = math.min(gear + 1, 4) end
	if machine.pressed("shift_down") then gear = math.max(gear - 1, 0) end
	lever:set(gear)
end
```

An automatic box: `ratios` and no `select`, every ratio forward; tune its shifts with `shift_up_frac`, `shift_down_idle` and `shift_hold_s`.

Reverse: a negative `throttle` turns the motor backward, so a box needs no reverse ratio. A box with a `select` may have one, a negative ratio in its list.

A parking brake: a `[[brake]]` on every wheel and track with `unseated = 1`, its default, holds the empty machine where its driver left it; with `unseated = 0` it rolls once the driver leaves.

## What the running gear does not do yet

- A frame moves each of its wheels' hubs at most 0.01 m a tick, whatever its `rate`: at the game's 60 ticks a second 0.6 m/s at the hub, so a wheel at its kingpin steers at any rate and one 1 m from the frame's axis at most 34 degrees a second; at the 30 ticks a second a player may choose, half that, 0.3 m/s and 17 degrees a second. A free frame is held the same way.
- A frame's own motion is not felt by the ground: a tyre swept round by a steer scrubs nothing and pushes nothing, as the game's truck's front wheels do not.
- The tyres' collision shapes, what rocks and logs meet, stay where the wheels stand at rest, as the loader's oscillating axle's do; only the soil contact follows a frame.
- A track with a station on a moving frame, or across two bodies, is no shape: rocks and logs meet its stations alone.
- A track draws no tread: its wheels are drawn, as the game's own wheels where no model draws them, and a model's parts, but no belt.
- A track is the Bandvagn's belt with its faults: its stations each bear on the soil for their own shoe, and a belt between them carries nothing.
- A clutch is engaged or open, with no slip between, and a motor has no engine braking or drag: a machine with the throttle let go rolls on until its brakes or the ground stop it.
- Ackermann is a wheel's limits, right at full lock alone, not a solved geometry.
- A free frame turns; a free slide is not in the format.
- An item with a `[tow_eye]` stands on the older rows: a trailer on `[[wheel]]` rows is refused until it can be rated against the eye.
- A machine on two wheels, or whose wheels stand on one line across it, cannot stand level on its springs alone: they are rated as if it did, and where its centre of mass stands off that line they carry about half its weight, so it sags.
- On another player's game the machine's running gear is its owner's, its frames where its owner's stand, and its readbacks are rough: each standing wheel's `load` an even share of the weight, a tyre's `spin` its hub's speed over its radius with no `slip`, a track's its stations' mean, a gear's `gear` and `ratio` 0, its first motor's `rpm` the engine's revs, or 0 where the engine has its own `revs`, and every motor's `torque` 0.
