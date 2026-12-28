# Model, Lamps, Hoses, Driver and Screens

## The model `[model]`

Without a model a machine is drawn as its boxes. With one, the bodies and gimbal axes that name a `part` are drawn by those parts, the rig file's rows draw what they pose, and the model's other parts follow the part they hang from. A body that names a `part`, or that a `frames` entry names, is drawn by the model alone, its boxes hidden; and where the rig draws road wheels or belt shoes, the game draws no wheels or stations of its own. See "Models" for how to make and pack one.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `file` | the plain name of a `.mesh` beside the item, 1 to 64 bytes | required | The packed model. |
| `axes` | three of `"forward"`, `"back"`, `"left"`, `"right"`, `"up"` and `"down"` | `["left", "up", "forward"]` | What the model's +x, +y and +z are in the item's frame. A right-handed turn, never a mirror: +x across +y must be +z. The dozer's model is built `["forward", "left", "up"]`. |
| `offset` | [x, y, z] | [0, 0, 0] | Where the model's origin stands in the item's frame. |
| `rot_deg` | [x, y, z] degrees | none | The model turned further about the item's axes after `axes`, as a box's `rot_deg` turns. An attachment drawn by one part of another machine's model stands that part in its body's frame; the excavator's bucket hangs on its coupler 2.83 degrees open, which the digging bucket's `[2.8313038, 0, 180]` takes out with the half turn of its body's frame. |
| `rig` | the plain name of a `.toml` beside the item | none | The rig file: the drawn belt shoes, track wheels, cylinders, hoses and the rows a machine poses by number (see "The rig file"). Not `mod.toml`, the item's own file or the walk surface. |
| `walk` | the plain name of a `.toml` beside the item | none | The walk surface (see "Models"). Not `mod.toml` or the item's own file. |
| `coarse` | the plain name of a `.coarse` beside the item | none | The far copy, drawn at a distance (see "Models"). |
| `inside` | 1 to 64 part names or name beginnings, each 1 to 64 bytes | none | The cab's inside: every part whose name, or an ancestor's, begins with an entry is drawn only in the cab view, and only the cab script turns it. Each entry must begin some part's name. |
| `lit` | 1 to 64 part names or name beginnings | none | Parts drawn self-lit, as a gauge's needle glows. Each entry must begin some part's name. |
| `color` | [r, g, b], each 0 to 1 | the game's | The body colour, the `paint` slot. |
| `trim` | [r, g, b] | worked out from `color` | The `trim` slot's colour. |
| `station_color` | [r, g, b] | dark grey | The colour the game draws the stations and shoes in where the rig draws none. |
| `[model.paint]` | a table of area = [r, g, b] | none | A colour for each paint area of the model; each key, 1 to 31 bytes, names an area the model has. |
| `frames` | 1 to 64 frames, each `{ body, at }` or `{ tailgate }` | none | The frames the rig file's rows name by number, from 0 in this order (see "The rig file"): `{ body, at }` the body's own frame moved to `at`, a point of the item's frame at rest, the body's `origin` where `at` is left out; `{ tailgate }` the `[[tailgate]]` of that name, its gate as it swings. |
| `see` | true or false | false | The model's glass drawn so the driver shows through it from outside, as a cab with an inside is. Needs `inside`. |
| `leave_out` | 1 to 64 part names or name beginnings | none | Parts never drawn, with everything hanging from them but a part one of this item's bodies, a gimbal axis or the seat draws: what the model carries for another machine to draw, such as a bucket the bracket's attachment draws itself, or, on an attachment drawn by one part of its carrier's model, the carrier. Each entry must begin some part's name. |
| `leave_out_named` | 1 to 64 part names | none | As `leave_out`, but each entry is a whole part name, so `["bucket"]` leaves out the part named `bucket` and what hangs from it and draws `bucket_rod`, which `leave_out = ["bucket"]` would leave out too. Each entry must name a part. |
| `[model.part_color]` | a table of part = [r, g, b] | none | A part drawn in a colour of its own: its paint, trim and steel all as trim in that colour, over `[model.paint]` and a player's paint job; the parts under it keep theirs. The game's loaders draw their bracket so. |
| `walk_bodies` | 1 to as many body names as the item has | the item's bodies in order | The body each of the walk surface's `body` numbers stands for, from 0: for a walk file made for another machine whose bodies come in another order. |

The game's paint shop does not offer a mod's machine: its colours are its `color` and `[model.paint]`, the same on every player's.

Each part is named by one row at most: a body's `part`, a gimbal axis's `part`, the seat's `part` or the tailgate's `part`. A part the rig file poses cannot be any of those. The parts the game itself moves, the seat's `part`, the driver's `rim` wheel and `shift` lever, a `[[key_fob]]`'s `part` and a `[[recovery]]` point's `ring`, are each one row's too, and none of them is a body's, a gimbal axis's, a wiper or a part the rig file poses.

```toml
[model]
file = "dozer.mesh"
walk = "dozer.walk.toml"
coarse = "dozer.coarse"
rig = "dozer_rig.toml"
axes = ["forward", "left", "up"]
offset = [0.0, -0.98, 1.558]
inside = ["cab_blade", "cab_console", "cab_dash", "cab_fittings", "cab_gaskets", "cab_headliner", "cab_key", "cab_needle", "cab_overhead", "cab_pedal", "cab_pillar", "cab_seat", "cab_storage", "cab_tiller"]
lit = ["cab_needle"]
color = [0.88, 0.62, 0.10]
trim = [0.33, 0.34, 0.37]
station_color = [0.16, 0.16, 0.17]

[model.paint]
hood = [0.88, 0.62, 0.10]
blade = [0.88, 0.62, 0.10]
```

## Lamps, wipers and exhaust

All five need `[model]`. The game lights a machine's lamps, sweeps its wipers, blows its smoke and turns its warning light by the same rules for every machine: the example's lamps burn by night while the seat is taken, its wipers wipe while it rains or paint is on the glass with someone in the seat, and its smoke leaves the stack while the engine runs; a warning light glows on its lens while it is switched on, and a warning lamp in the cab while its state is on and someone sits in the machine.

`[[lamp]]`, up to 64:

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `part` | a part that draws something | required | The part the lamp is on. |
| `kind` | `"tail"`, `"marker"` or `"backup"` | a headlight | |
| `at` | [x, y, z] | required | The lamp, in that part's frame, the model's axes. |
| `aim` | [x, y, z], not zero | required | The way the light leaves. |

`[wipers]`:

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `sweep_deg` | 1 to 180 | required | How far each wiper sweeps. |
| `period_s` | 0.1 to 10 s | required | One sweep and back. |

The wipers are the model's parts whose names begin with `wiper` (and do not end in `_axis`), such as `wiper` or `wiper_left`, each turned about its own origin; a model with none is refused.

`[exhaust]`:

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `part` | a part that draws something | required | |
| `at` | [x, y, z] | required | The stack's mouth, in that part's frame. |
| `aim` | [x, y, z], not zero | required | The way the smoke leaves. |

`[warning_light]`, a rotating light's lens:

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `part` | a part that draws something | required | The part the lens is on. |
| `at` | [x, y, z] | required | The lens's middle, in that part's frame. |

`[[tell_tale]]`, up to 64 warning lamps in the cab:

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `part` | a part name or name beginning that some drawn part's name begins with | required | The lamp's parts, which glow while its state is on. |
| `when` | `"park_brake"` or `"warning_light"` | required | The state it shows: the parking brake set, or the warning light turning. |

An item with a `[warning_light]` takes the game's Warning light switch in its seat, on the player's binding and the action wheel, which turns the light and lights a `warning_light` warning lamp; the parking brake's lamp lights while the parking brake is set.

```toml
[[lamp]]
kind = "backup"
part = "ext_rear_work_light_left"
at = [-3.741, 0.57, 2.96]
aim = [-1.0, 0.0, -0.40]

[wipers]
sweep_deg = 93
period_s = 1.3

[exhaust]
part = "ext_exhaust"
at = [-0.90, -0.27, 3.03]
aim = [0.0, -0.7, 0.7]
```

## Hoses `[[hose]]`, `[hose_look]`

Hydraulic hoses bent between two parts of the model as they move, drawn as the game's excavator draws its own: each a tube from a fitting on one part to a fitting on another, leaving each fitting along its way out, hanging as its length lets it and laid again whenever either part moves. A hose is drawn only; nothing meets it. Both tables need `[model]`. These are the item file's tables, not the rig file's `[[hose]]` (see "The rig file"), which skins a hose part between two anchors.

`[[hose]]`, up to 64, their lengths together at most 64 m:

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `from` | a part's name, 1 to 64 bytes | required | The part the first fitting is on. |
| `at` | [x, y, z], each -20 to 20 m | required | The first fitting's end, in that part's frame, the model's axes. |
| `out` | [x, y, z], not zero | required | The way the hose leaves the first fitting. |
| `to` | a part's name, 1 to 64 bytes | required | The part the second fitting is on. |
| `to_at` | [x, y, z], each -20 to 20 m | required | The second fitting's end, in that part's frame. |
| `to_out` | [x, y, z], not zero | required | The way the hose leaves the second fitting. |
| `length` | 0.05 to 4 m | required | The hose's length: longer than the fittings stand apart, it hangs; shorter, it is drawn stretched. |
| `radius` | 0, or 0.005 to 0.1 m | 0 | The hose's radius, or with a guard the guard's; 0 takes `[hose_look]`'s. |
| `guard` | true or false | false | Wound in a spiral guard. |
| `guard_color` | [r, g, b], each 0 to 1 | `[hose_look]`'s | This hose's guard colour; only with `guard = true`. |

Each part must be a part of the model. A part the rig file poses, a cylinder's barrel or a pinned ram's, is a fine end: its fitting rides the barrel as it swings between its pins. A hose whose part is not drawn, one `leave_out` or `leave_out_named` leaves out, one hidden by its rig row or one a script's `Part:show` hides, is not drawn either.

`[hose_look]`, the look every hose shares:

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `radius` | 0.005 to 0.1 m | 0.022 | A hose's radius where its row says 0. |
| `pitch` | 0, or 0.02 to 0.5 m | 0.045 | One turn of a guard's spiral; 0 draws every hose bare. |
| `gap` | 0 to 0.9 | 0.25 | The share of a turn the guard leaves open, the hose showing through. |
| `handle` | 0.05 to 1 | 0.4 | How straight a hose leaves its fittings: the curve's run out of each, a share of how far apart they stand. |
| `color` | [r, g, b], each 0 to 1 | near black | The hose. |
| `guard_color` | [r, g, b], each 0 to 1 | yellow | The guard. |

The ends' steel ferrules are drawn on every hose. The game's excavator's hoses to and from its tiltrotator, strapped to the rocker, are not in the format.

```toml
[hose_look]
radius = 0.02
pitch = 0.05
color = [0.07, 0.07, 0.075]
guard_color = [0.95, 0.72, 0.08]

[[hose]]
from = "house"
at = [-0.0813, 0.3574, 0.7644]
out = [0.0, 0.8539, 0.5205]
to = "boom_barrel_l"
to_at = [-0.2732, -0.1524, 0.62]
to_out = [0.0, 0.0, -1.0]
length = 0.905
radius = 0.0263
guard = true
guard_color = [0.55, 0.56, 0.58]
```

## What hangs in the cab `[[key_fob]]`

Anything hung in the cab and swung by its motion as every cab's fob in the game is: the ignition key's fob, a shoulder belt, a curtain. Up to 8 a machine, each its own part, which needs `[model]`.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `part` | a part of the model | required | What hangs, from its origin. The model must have a part named `<part>_tip`, its foot as it hangs at rest; one named `<part>_face` stops it where it would meet a panel. Where the model has a part named `<part>_hinge`, the part is held at both ends, as the game truck's shoulder belts are: it turns only about the line from its origin to that mark, and its own stiffness holds it toward the way it was modelled, as gravity holds a fob down. It hangs from a body's part, not under a gimbal axis's, and no script turns it. No two rows name one part. |
| `length` | 0.005 to 0.5 m | required | The pendulum's length, which sets how fast it swings. |
| `damping` | 0 to 2 | required | |
| `max_deg` | 1 to 180 | required | How far it swings from the way it hangs at rest. |

```toml
[[key_fob]]
part = "cab_key_fob"
length = 0.045
damping = 0.08
max_deg = 100

[[key_fob]]
part = "cab_belt_l"     # with cab_belt_l_tip and cab_belt_l_hinge in the model: held at both ends
length = 0.08
damping = 0.15
max_deg = 35
```

## The driver `[[driver]]`

The figure the game draws in the seat while someone sits in it, on every player's game and in the cab view, its head at the eye, its hands and feet on the model's parts as the cab script last turned them. One a machine, which needs the seat and `[model]`.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `seat` | the seat's name | required | |
| `clip` | text, 1 to 64 bytes | required | The game's sitting animation the figure plays, such as `"Drive_Dozer"`. |
| `on` | the seat's `part` | required | The part it sits on, which the seat's spring slides. A bench with no spring of its own names its part by a spring of `travel = 0`, which slides nothing. |
| `hands` | two `{ part, mark }`, the left hand's then the right's | required | Each hand on a part, at the mark: the model must have a part named `<part>_<mark>`. A mark named `grip` is held round its handle. A hand may also say `spinner = true`, riding the part round on a spinner knob without turning with it, swivelling on a stem along the part's axis, as a hand on a steering wheel's knob does (not on a `grip`), and `ball = true`, laid over a ball rather than closed round a bar. The right hand on a `rim` may say `shift = { part, reach_s, throw_s, sweep_deg, pull_deg, lift }`, below. One hand may instead work a bank of `levers`, below. A hand on a `grip` may say `roller` and `thumb`, or `press`, below. |
| `feet` | two `{ part, mark }`, the left foot's then the right's | required | The same for the feet. An empty table, `{}`, is a foot resting on the floor where the clip has it. A foot may say `cross = { part, mark, lift }`: it steps across to that part's mark while the brake is asked more than the throttle, and back, about two thirds of the way in a tenth of a second, lifted `lift` metres, 0 to 0.3, at the middle of the way so it steps over. |
| `turns` | a table of at most 32 joints of the figure, each `[x, y, z]` degrees, -180 to 180 | none | Turns laid on the clip's joints, about each joint's own x, then y, then z: an arm's before its hand is carried to its hold, a finger's or a thumb's after the hand has closed. A name the figure has no joint of turns nothing. Written as a `[driver.turns]` table after the row. |
| `rim` | a table of the figures below | none | Both hands on a steering wheel's rim, hand over hand, as the game's truck's driver's: the two hands on one part, each at a mark of its own where it holds at home, neither a spinner, a ball or a `grip`. The part is turned by the driver, not by a script: toward `wheel_ratio` times the `[[road_drive]]`'s steer, clockwise from the seat for a turn to the right, about its `<part>_axis`. The hands keep the wheel while the road drive's steer control is held and go home when it is let go. Needs a `[[road_drive]]`. Written as a `[driver.rim]` table after the row. |

The rim's figures are the game's `[cab]` keys of the same names, each where left out the game's default, a truck's driver turning right pushing with the left hand from 10 o'clock over the top and pulling with the right in short strokes from 2:

| Key | Range | Default | Meaning |
|---|---|---|---|
| `wheel_ratio` | 0 to 40 | 15 | Radians the wheel turns a radian of the front wheels' steer. |
| `wheel_rate_deg` | 100 to 2000 | 365 | The most degrees a second the drawn wheel turns, trailing the steer where it is quicker. |
| `wheel_accel_deg` | 0 to 6000 | 0 | Degrees a second each second the wheel speeds up and slows down at the most; 0 turns it at a steady speed. |
| `hand_over_deg` | 0 to 150 | 120 | How far past the top the pushing hand is carried before it goes home. |
| `hand_down_deg` | 30 to 180 | 105 | How far past the top the pulling hand is, on its own side, before it takes the rim at home again. |
| `hand_gap_deg` | 0 to 90 | 30 | How far from the other hand a hand going home keeps. |
| `hand_move_s` | 0.05 to 1 | 0.22 | Seconds a hand takes from the rim to the rim. |
| `hand_home_s` | 0.05 to 2 | 0.5 | Seconds a hand going home with the wheel let go takes across it, a shorter way less. |
| `hand_rest_open` | 0 to 1 | 0.6 | How far the hands open resting on the rim with the wheel let go. |
| `hand_shuffle_deg` | 0 to 90 | 0 | Where set, how far either side of the top no hand holds: the hands shuffle, each on its own side down to `hand_down_deg`, none going over the top. |
| `hand_top_deg` | 0 to 120 | 0 | How far past the top, on its turn's side, a hand has all of its `hand_top_l` or `hand_top_r`. |
| `hand_top_l`, `hand_top_r` | `[x, y, z]` degrees, -180 to 180 | `[0, 0, 0]` | Each hand's turn about its grip mark on top of the rim's carry, about the rim's own axes there (along the rim clockwise, out along the spoke, along the column away from the driver), none at home. |
| `hand_fast_from` | 50 to 1000 | 200 | Degrees a second of the wheel up to which the hands keep the cycle as set. |
| `hand_fast_at` | 100 to 1500 | 365 | And from which they crank hardest. |
| `hand_down_fast_deg` | 60 to 180 | 150 | The pulling hand's stroke there. |
| `hand_move_fast_s` | 0.05 to 1 | 0.14 | A move's seconds there. |
| `hand_lift_over` | 0 to 0.3 m | 0.06 | How far toward the driver a moving hand rises at its middle reaching back over the other arm. |
| `hand_lift_under` | 0 to 0.3 m | 0.02 | And going under it, or home. |
| `hand_open` | 0 to 1 | 0.8 | How far a moving hand opens at its middle. |
| `hand_elbow` | 0 to 1 | 0.6 | How far each elbow is drawn down and out to its own side from where the clip bends it. |

The right hand's `shift` throws a lever between forward and reverse, as the game's truck's driver throws its column selector: asked the other way, with both hands holding the rim, the right lets go, reaches the lever's handle, throws it, and goes back to the rim, the left alone holding meanwhile. It is asked by the sign of the road drive's throttle, on another player's copy by the way the machine rolls past half a metre a second. The lever `part` is turned by the driver, not by a script: `sweep_deg` about its `<part>_axis` from forward's place to reverse's, and pulled `pull_deg` about its `<part>_axis2` at the middle of a throw; the hand holds it round its handle by the marks `<part>_grip`, which the model must have, `<part>_grip_up` and `<part>_grip_back`, as a mark named `grip` is held. The figures are the game's `[cab] shift_*` keys, each the game's default where left out:

| Key | Range | Default | Meaning |
|---|---|---|---|
| `part` | a part of the model | required | The lever, built standing in forward's place. |
| `reach_s` | 0.05 to 1.5 | 0.25 | Seconds the hand takes between the rim and the lever's handle, either way. |
| `throw_s` | 0.05 to 2 | 0.3 | Seconds a throw takes, from one place to the other. |
| `sweep_deg` | -60 to 60 | 16 | Degrees the lever turns about its axis from forward to reverse. |
| `pull_deg` | 0 to 30 | 6 | Degrees it is pulled about its second axis at a throw's middle, over the gate. |
| `lift` | 0 to 0.2 m | 0.04 | How far toward the driver and out from the wheel's hub the hand is carried at the middle of its way, clear of the rim. |

Every hand's and foot's part, and a crossing's, hangs from the same part as the seat's part, or from a part standing where that one stands in the model at rest (the same place and turn, the model's root counting as a part at its origin unturned): the holds are found in the seat's parent's frame, so the two parents must not move against each other. The game's truck's bench hangs from its body at the model's origin and its steering wheel and pedals from the root, which the loader takes.

```toml
[[driver]]
seat = "cab"
clip = "Drive_Dozer"
on = "cab_seat_sprung"
hands = [{ part = "cab_tiller", mark = "grip" }, { part = "cab_blade_stick", mark = "grip" }]
feet = [{ part = "cab_pedal_decel", mark = "pad" }, { part = "cab_pedal_brake", mark = "pad" }]
```

A wheeled machine's driver, the left hand on the steering wheel's spinner knob and the right foot crossing from the throttle to the brake:

```toml
[[driver]]
seat = "cab"
clip = "Drive_Hauler"
on = "cab_seat"
hands = [{ part = "cab_wheel", mark = "knob", spinner = true, ball = true }, { part = "cab_lever_hoist", mark = "knob", ball = true }]
feet = [{}, { part = "cab_pedal_accel", mark = "pad", cross = { part = "cab_pedal_brake", mark = "pad", lift = 0.05 } }]

[driver.turns]
LeftArm = [-7.86, -2.66, -3.26]
RightHand = [18.09, -26.09, 7.58]
```

A hand's `levers` puts it on a bank of 2 to 8 levers, each `{ part, ask, ram }`, as the game's large loader's right hand works its arm's, bucket's and attachment levers: it goes to the lever worked the most once the one it is on is let go, over a quarter second, lifted `lift` metres (0 to 0.3) at the middle of the way so it reaches over rather than sliding through. `ask`, required, is the signal that lever is worked by, its control's `value`; the hand follows what the driver asks even while the grade hold drives the arm. On another player's game, where there are no hands, a lever counts as worked by how fast its `ram`'s joint moves against the ram's full `rate`; a lever with no `ram` counts as still there. The hand then says `mark`, the mark it holds on every lever, which each lever's part must have as `<part>_<mark>`, and may say `ball`; it says no `part`, `spinner` or `shift`. The levers themselves are turned by the cab script, and the hand holds each where the script last left it.

A wheel loader's driver, the left hand on the steering wheel's spinner and the right on the lever being worked:

```toml
[[driver]]
seat = "cab"
clip = "Drive"
on = "cab_seat"
hands = [
  { part = "cab_wheel", mark = "knob", spinner = true, ball = true },
  { mark = "knob", ball = true, lift = 0.06, levers = [
    { part = "cab_lever_lift", ask = "lift.value", ram = "lift_ram" },
    { part = "cab_lever_tilt", ask = "tilt.value", ram = "tilt_ram" },
    { part = "cab_lever_aux", ask = "slew.value" },
  ] },
]
feet = [{}, { part = "cab_pedal_throttle", mark = "pad", cross = { part = "cab_pedal_brake", mark = "pad", lift = 0.05 } }]
```

A hand round a joystick's `grip` may say `roller`, a part: the thumb roller on the stick's head, which the hand's thumb rolls across, as an excavator's joysticks carry one for the attachment levers. The game carries the roller with its stick and spins it as far as the thumb crosses it; the cab script says how far with `Part:roll`, and may not turn it. The roller must hang from the same part as its stick, its origin at its hub; it spins about the way to its `<roller>_axis` part, or about its own up where it has none, as a turned part does. The stick must have the two marks the thumb's pad crosses it between, `<stick>_grip_thumb` and `<stick>_grip_thumb_roll`. A grip hand may also say `thumb`, its thumb's own pose on the stick's head, in place of the game's joystick thumb: `angles = [across, in, knuckle, end]`, required, the root's `twist` and the knuckle's and end joint's `knuckle_turn` and `end_turn`, each `[twist, across]`, 0 where left out, every figure degrees, -180 to 180, the figures the game's excavator states for its own thumbs. Rolled, the thumb swings about its root so its end crosses toward the `_grip_thumb_roll` mark.

A `grip` hand with neither may say `press = { reach_deg, bend_deg }`, its thumb pressing the button on the stick's head at the `<stick>_grip_thumb` mark, which the model must have. The thumb rests as the hand's shape has it, and the render script brings it down with `Part:press` on the hand's part: at a whole press its root may swing `reach_deg` and its joints bend `bend_deg` toward the button, each required, 0 to 120, at half a press half as far. The game's roller's are 60 and 70. The timing is the script's, and the thumb is seen from the cab and from outside.

The excavator example's driver, each thumb on its stick's roller:

```toml
[[driver]]
seat = "cab"
clip = "Drive_Excavator"
on = "cab_seat_sprung"
hands = [
  { part = "cab_stick_l", mark = "grip", roller = "cab_roller_l", thumb = { angles = [-28.9, -1.4, -2.0, -11.0], twist = -28.3, knuckle_turn = [-8.1, 3.1], end_turn = [-61.9, 17.7] } },
  { part = "cab_stick_r", mark = "grip", roller = "cab_roller_r", thumb = { angles = [-31.1, 3.8, -1.9, -21.9], twist = -28.6, knuckle_turn = [-9.5, -5.1], end_turn = [-34.4, 21.7] } },
]
feet = [{ part = "cab_travel_l", mark = "pad" }, { part = "cab_travel_r", mark = "pad" }]
```

A truck's driver on its bench, both hands on the steering wheel's rim and the right throwing the column selector:

```toml
[[seat]]
name = "cab"
body = "chassis"
eye = [0.42, 0.92, 0.62]
spring = { hz = 1.6, damping = 0.35, travel = 0.0 }
part = "cab_seat"

[[driver]]
seat = "cab"
clip = "Drive_Truck"
on = "cab_seat"
hands = [{ part = "cab_wheel", mark = "grip_l" }, { part = "cab_wheel", mark = "grip_r", shift = { part = "cab_shifter" } }]
feet = [{}, { part = "cab_pedal_throttle", mark = "pad", cross = { part = "cab_pedal_brake", mark = "pad", lift = 0.05 } }]

[driver.rim]
wheel_ratio = 5.3
```

## The grade screen and light bars `[[screen]]`, `[[light_bar]]`

The game's grade tablet in the cab, showing the grade hold's readout and a rev dial, laid on a model part as the dozer's is, or the game's excavator's display with `page = "dig"`; and light bars, columns of seven lamps that show how far an end of the edge stands off grade: three red chevrons over grade, the green dash on it, three blue under it. One screen a machine, which needs `[model]`; up to 16 bars, which need the screen.

`[[screen]]`:

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | |
| `page` | `"grade"` or `"dig"` | `"grade"` | The page it shows: the dozer's grade page, or the excavator's dig page, the arm and the pinned tool from the side over the ground and the grade the hold follows, the teeth's depth, their cut or fill to grade and their reach, over the revs. The dig page draws the game's excavator's own tracks, house and cab round your arm, at its scale, from 3.3 m behind the swing axis to 11.5 m ahead, whatever the size of your machine: a smaller or larger excavator gets that body under its own arm, and teeth reaching past 11.5 m leave the page. |
| `anchor` | a part that draws something | required | The part whose surface the screen is drawn on. It hangs from a body's part. |
| `marks` | three part names | required on the dig page, refused on the grade page | The dig page's middle and the ends of its half width and height, parts hanging from `anchor`; the page is laid on end, its width running down the display, as the game's excavator's on its house's `cab_screen` marks. |
| `needle` | a part | required on the grade page, refused on the dig page | A dial's needle whose pivot and axis the page is laid off: the pivot is on the page and the axis its normal. The page's right is the machine's right, -x, laid flat on the page, whatever `[model] axes`, so the axis cannot run within 2.5 degrees of the machine's left-right line: a screen facing straight to a side is refused. It hangs from the same part as `anchor`. |
| `from_needle` | [x, y, z], each -0.3 to 0.3 m | required on the grade page | The screen's middle off the needle's pivot, on the page. |
| `half` | [w, h], each 0.01 to 0.3 m | required on the grade page | Its half width and height. |
| `hold` | the grade hold's name | required | On the grade page one with a `body`: a hold without one has no readout to show. On the dig page one with `keeps`, whose joints are the arm it draws; the tool is what the coupler pins, drawn from its load box, none with nothing pinned. |
| `rev` | a signal, 0 to 20000 | required | The revs its dial shows, normally the engine's `rpm`. |
| `rev_full` | 1000 to 20000 | required | The revs at the dial's full scale. |
| `gauge_s` | 0.001 to 5 s | required | How long the dial takes to follow. |

`[[light_bar]]`:

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `screen` | the screen's name | required | The bar stands in its frame: +x the driver's right, +y up the page, +z toward the driver. |
| `hold` | the grade hold's name | required | One with a `body`, as the screen's. A bar stands on the grade page alone. |
| `end` | `"left"` or `"right"` | required | The edge's end it shows. |
| `at` | [x, y, z], each -0.6 to 0.6 m | required | The bar's middle in the screen's frame. |
| `turn_deg` | -60 to 60 | required | Its turn about the screen's up, toward the seat. |
| `height` | 0.02 to 0.4 m | required | |
| `width` | 0.01 to 0.1 m | required | |
| `step` | 0.005 to 0.3 m | required | How far off grade each further lamp lights. |

```toml
[[screen]]
name = "grade_screen"
anchor = "cab_dash"
needle = "cab_needle_rev"
from_needle = [-0.105, 0.072, 0.0035]
half = [0.146, 0.096]
hold = "hold"
rev = "engine.rpm"
rev_full = 2500
gauge_s = 0.15

[[light_bar]]
screen = "grade_screen"
hold = "hold"
end = "left"
at = [-0.40, 0.33, -0.10]
turn_deg = 20
height = 0.28
width = 0.05
step = 0.05
```
