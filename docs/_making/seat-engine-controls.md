# Seat, Engine, Controls and Panels

## The seat `[[seat]]`

A seat makes the machine one a player sits in and drives, and puts it at the station as a vehicle. One driver's seat a machine; others ride along in `[[passenger_seat]]` rows. A seat needs an `[[engine]]`, which the seat's taking cranks, and a drive: the tracks, or a `[[wheel_drive]]` or `[[road_drive]]` on its axles. The chase camera turns with the seat's body. The machine heads where the seat's body does, on the map and wherever the game asks which way it faces, except on tracks, where it heads where the root does, the body the tracks stand on, so a seat on a house that swings turns the view and not the machine.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | |
| `body` | a body's name | required | The body the seat rides. |
| `eye` | [x, y, z] | required | The driver's eye, where the cab view looks from. |
| `spring` | `{ hz = 0.1 to 20, damping = 0 to 5, travel = 0 to 0.5 m }`, all three required | none | A sprung seat: the eye rides it up and down on the cab's heave. Without it the eye is fixed. |
| `part` | text, 1 to 64 bytes | none | The model's seat part, which the spring slides with the eye (needs `spring` and `[model]`). It must hang from the seat body's part, or for the first body from no body's part. |
| `fov_deg` | 20 to 120 | the player's setting | The cab view's vertical field of view. |
| `chase_focus` | `{ body, at = [x, y, z], up = -5 to 5 m, toward = { body, at = [x, y, z], share = 0 to 1 } }`; `body` and `at` required, `up` 0, `toward` none, and in `toward` all three required | the seat body's origin, 1 m up | What the chase camera looks at: `at` in the item's frame, carried by `body`, `up` metres above it. With `toward`, the camera looks `share` of the way on from there to `toward`'s point, carried by its own body, and orbits about the point under that focus at the height of the root, the first body, so the work an arm reaches out to stays in view without the whole reach dragging the view: the excavator example looks half way from its swing axis to where a bucket hangs on its coupler. |
| `chase_set` | `"work"` or `"drive"` | `"work"` | Which of the player's two chase settings the orbit rests by: work, the diggers' and loaders', or drive, the trucks', haulers' and other road machines'. |
| `chase_speed_full` | 1 to 50 m/s | 10 | The speed at which the orbit's rest has blended fully to its fast pair: 12 for the game's hauler, 25 for its truck, 35 for its snowmobile. |
| `chase_distance_scale` | 0.2 to 2 | 1 | A multiplier on the player's chase distances, whose defaults suit a loader: 0.5 for the game's dirt bike, 1.2 for its hauler, 1.8 for its feeder. |
| `chase_elevation_offset_deg` | -20 to 40 degrees | 0 | Degrees added to the set's resting elevation, parked and at speed alike: 12 for the game's tracked carrier. |
| `face_between` | another body's name | none | The seat faces halfway between its own body's heading and this body's, as the game's articulated wheel loader's driver faces the bucket through a turn: the cab view looks that way and the walker climbs out facing it. The drawn driver sits on the seat's body alone. |
| `tool_forward` | a body's name | none | The body whose forward is the machine's tool heading, which the chase camera heads by where the player's setting asks for it: the front half of an articulated loader. |
| `cab_follow` | [x, y, z] | none | Where the cab view's rest turns when the player's Cab follows the bucket is on: a point in the frame of what the `[bracket]` pins (its bucket's body, a plow's plate), or of the bracket's coupler with nothing pinned. Needs a `[bracket]`; refused beside a `[coupler]`, whose item states no point: its cab view follows what the coupler pins by that tool's own inside, the middle of the pinned bucket's load box, or the coupler's hinge with nothing pinned, as the game's excavator's does. The game's large loader looks at the middle of its bucket's inside, `[0.0, 0.44, 0.7285]`. |
| `float` | a toggle control's name | none | The seat's Float: the toggle the seat card's FLOAT line shows and the game's Float press flips. On an item with a `[bracket]` it is the pinned attachment's, as the game's loaders float their plow alone: while nothing that floats is pinned the press flips nothing and the step script reads the toggle 0, a latch left on as the plow is set down included. |
| `pedals` | `{ throttle, brake, shuttle_brake = 0 to 1 }`; `throttle` an axis control's name and `brake` a hold control's, both required, `shuttle_brake` 0 | none | The seat's driving aids on a machine driven by its `[[motor]]` rows, worked on the two controls before any row or script reads them: `throttle` held backward while the machine rolls forward brakes at its depth until the machine is slow and only then drives back, forward held while it rolls backward brakes at its depth times `shuttle_brake` (0 drives instead), and the player's Direction selector, with its Forward / reverse key and the seat card's DIRECTION line, works here as in the game's wheeled seats. Refused with a `[[wheel_drive]]`, a `[[road_drive]]` or a `[[hydrostatic_drive]]`: the first two name their pedals by their own `throttle` and `brake`, and tracks have none. Neither control is on a `[[panel]]`. |

```toml
[[seat]]
name = "cab"
body = "hull"
eye = [0.0, 1.81, -1.02]
spring = { hz = 1.6, damping = 0.35, travel = 0.03 }
part = "cab_seat_sprung"
fov_deg = 80
chase_focus = { body = "blade", at = [0.0, -0.42, 2.838], up = 1.0 }
float = "float"
```

## Passenger seats `[[passenger_seat]]`

Where another player rides along beside the driver, as in the game's truck's and carrier's other seats. Use offers a player on foot the first free one once the driver's seat is someone else's; the rider sits in it, looks out of it in the cab view, and on leaving steps out along the seat's -x, the machine's right, or wherever there is room. A rider is drawn sitting and is nothing else: no weight, no hold on the machine and no input. Up to 32 rows, on a machine with a `[[seat]]`.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `body` | a body's name | required | The body the seat rides. |
| `at` | [x, y, z] | required | Where the rider sits: the sitting figure is drawn with its origin 0.936 m under this point, facing the body's +z. |
| `sill` | true or false | false | The seat by a window, whose rider rests the right arm on its sill. One seat a machine at most. |

```toml
[[passenger_seat]]
body = "chassis"
at = [-0.45, 0.20, 0.80]
sill = true
```

## The engine `[[engine]]`

The machine's engine, one a machine, cranked when a player takes its seat, or, with `run`, while that signal stands at 0.5 or over, whoever sits where: a machine with no seat starts its engine so, from a switch at a `[[panel]]`. Its revs are what the drive, the pump and the voices run off. On a `[[hydrostatic_drive]]` without a governor it holds its rated revs and lugs down under load; it idles while the drive's levers rest, and while a pump that names the drive has none of its rams' levers held, until the drive's `auto_idle_s` has passed since the last lever. On a `[[wheel_drive]]` it has no governor: its revs are read off the drive's gears, the speed and the pedal, as a converter and an automatic box turn them. On a `[[road_drive]]` it has no governor and no `power`: its revs are its driven wheels' spin through the gear it is in, and its push is the road drive's `engine_torque` at those revs. With no drive it has no governor and no `power`, which only a drive puts down: it idles while it runs, or with `revs` settles toward that share of the way from `idle_rpm` to `rated_rpm`, as a governor settles revs, so a pump or a voice on it hears an engine working. Beside a `[[motor]]` it has no governor and no `power` either: its revs follow the first motor's shaft, or with `revs` settle by the signal as with no drive, whatever the shafts turn at, as a hydrostatic machine's engine does.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | |
| `seat` | the seat's name | none | The seat whose taking cranks it. |
| `run` | a signal, 0 to 1 | none | In place of a `seat`, never beside one: the engine cranks when this rises to 0.5 and stops when it falls under, such as a panel switch's `"switch.value"`. A control it reads works with the engine off, as it has to. |
| `revs` | a signal, 0 to 1 | 0 | With no governor and no drive but a `[[motor]]`: the share of the way from `idle_rpm` to `rated_rpm` the running engine's revs settle toward, such as a `[[value]]` the step script spins up. Beside a motor and left out, they follow the first motor's. |
| `revs_s` | 0.01 to 10 s | 0.4 | Only with `revs`: how long the revs take to close most of the way to it, 63 percent. |
| `start_s` | 0 to 5 s | 0.45 | How long the starter cranks. |
| `idle_rpm` | 300 to 5000 | 900 | Under `rated_rpm`. |
| `rated_rpm` | 500 to 10000 | 2200 | |
| `power` | 1000 to 2000000 W | required on a hydrostatic or wheel drive; none otherwise | The engine's power at the tracks or the wheels. |
| `governor` | table, below | none | The revs a speed range picks, raised as the drive pushes. Not on a wheel drive or a road drive. |
| `flood` | `{ at = [x, y, z], half = [x, y, z] }`, both required, each half 0.01 to 10 m | none | The box the engine draws its air from, its middle `at` in the item's frame and turning with the first body: water over it stalls the engine, a box whole under in 3 s and one half under in 20, as the game's machines' engines do; out of the water it dries in 10 s, and water over less than a tenth of it is no flood. Without it the engine never floods. The game's wheeled crusher's is `{ at = [0.0, 0.845, 0.75], half = [0.35, 0.075, 0.8] }`. |

`governor`:

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `range` | a signal, the select's `position` | required | The speed range the revs follow (see "Controls"). |
| `range_rpm` | one number a select position, each between `idle_rpm` and `rated_rpm` | required | The revs in each range driving free. |
| `demand` | a signal, 0 to 2 | none | What raises the revs, such as the drive's `push`. A pump that names the drive raises them too, by its load, the larger of the two. |
| `load_rpm` | 0 to 10000 | 0 | How far a full `demand` raises the revs over the range's, to `rated_rpm` at most. |
| `demand_free` | 0 to 2 | 0 | The demand under which the revs stay the range's own. Under `demand_full`. |
| `demand_full` | 0.01 to 2 | 0.5 | The demand at which `load_rpm` is whole. |

`demand` comes with `load_rpm`, `demand_free` or `demand_full`, and any of those needs `demand`. An engine has a `seat` or a `run`, or nothing would start it, and never both: it is started from its seat or by a signal.

Outputs: `rpm`, the revs; `running`, 1 while the engine runs and 0 otherwise. On a wheel or road drive `rpm` is written after the physics, so a step script reads last tick's revs and a render or cab script this tick's.

```toml
[[engine]]
name = "engine"
seat = "cab"
start_s = 0.83
idle_rpm = 800
rated_rpm = 2200
power = 150000
governor = { range = "range.position", range_rpm = [1300, 1800, 1800], load_rpm = 500, demand = "drive.push", demand_free = 0.3, demand_full = 0.75 }
```

## Controls `[[control]]`

The seat's controls, and a panel's. Each axis, hold, press or toggle is a row of the player's bindings: it shows on the Controls page, where a player can rebind it, and takes one of the item's 32 control channels in the file's order. A select is the game's own Speed range rows and takes no channel. A control needs something to work it: a seat, a `[[panel]]` that names it, `[hooks]` or `[s_pins]`, an attachment's controls being the seat's of the carrier its bracket or its S70 coupler pins, the game's large loader's or excavator's or an item's (see "Hooks" and "S pins"), or `[tow_eye]`, a towed item's controls off its panels being the seat's of the carrier its eye is coupled to, as an attachment's are (see "The tow eye", and the three-axle tipper in `examples/tipping_trailer`); an attachment and a machine without a seat have no select. Every axis, hold, press and toggle reads 0 while the engine does not run, an attachment's while its carrier's engine does not run or it stands let go, and a towed item's off its panels while its carrier's engine does not run or it stands set down, whatever an engine of its own does; a panel's control reads whatever the engine does, since it may be what starts it, though a ram it asks still moves only while its pump's engine runs. A towed item's controls off its panels are bound and shown on the Controls page under the item's name, as an attachment's are, its panels' controls having no row there, and a `like` row takes its carrier's keys, as an attachment's does: the Rear hydraulics' keys, `like = "machines.outlet"`, O / I by default, are free in every one of the game's seats with a pin hitch but I, which the wheeled seats' Arm reads and the articulated hauler's bed rises on, so pick a towed item's keys with that in mind.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | What signals and scripts name it by. |
| `kind` | `"axis"`, `"hold"`, `"press"`, `"toggle"` or `"select"` | required | An axis reads -1 to 1; a hold 0 to 1; a press 1 on the one tick after it goes down and 0 otherwise; a toggle 1 or 0, latched on and off by each press; a select is the speed range, below. |
| `label` | text, 1 to 64 bytes | required, not on a select | What the Controls page shows. |
| `ends` | two texts, 1 to 64 bytes each | none | An axis's two ends as the Controls page names them, the negative end first. Only on an axis. |
| `key`, `pad`, `stick` | a text, or an array of two texts, 1 to 64 bytes each | none | The control's default bindings on the keyboard and mouse, a gamepad, and joysticks and wheels; two texts are two bindings. A device left out is unbound until the player binds it. |
| `needs` | a condition | none | Only on a control a `[[panel]]` works: it is worked there only while the condition stands (see "Conditions" under "Signals"). While it does not, Use on it and an ask of it from another player do nothing, an axis or a hold reads 0 and a toggle keeps its latch; Use still lands on it, so its prompt can say why. |
| `prompts` | 1 to 8 tables, `{ when, text }` | none | Only on a control a `[[panel]]` works: what the caption says there, the first row whose `when` stands, `when` left out always standing. `when` is a condition or an array of up to 4 that must all stand; `text` one line of 1 to 64 bytes with no control character, or on an axis an array of two, its ends' in `ends`' order. The line is the key and the text, and the text alone while the control's `needs` does not stand; an axis's reads as a trailer's crank does, the plus key and the positive end's text, then the minus key and the negative end's. With none standing the caption says the `label`. |
| `shows` | a condition | none | Only on a press or a toggle a seat works, so on no `[[panel]]`'s control of an item with no `[[seat]]`, a towed item among them: gives the control a line on the seat card, its `label` in capitals, reading "on" and lit while the condition stands (see "Conditions" under "Signals") and "off" while it does not. A click on the line presses the control as its key does, and its key stands on the controls overlay under its `label`. Name what the switch works and not the switch, such as the `[[value]]` a step script flips on the press; a toggle that is its own answer names itself, `shows = "pump.value"`. Several lines stand in the file's order. An attachment's or a towed item's line is on its carrier's seat card while it is pinned or coupled. Keep the label short, since it widens the card. |
| `like` | the id of one of the game's own controls, 1 to 64 bytes | none | In place of `key`, `pad` and `stick`: the control follows that control's bindings, the defaults and the player's own rebinding of it, on each device until the player binds this control itself there; reset, it follows again, and the two are never a conflict; one that follows the loader's or the dozer's arm, bucket or blade follows that seat's Camera stick as well (see "How a binding text reads" below). An attachment's control that follows a control of its carrier's takes its keys, buttons and axes while the carrier pins it: they work the attachment's control and not the carrier's, so a claw's `like = "excavator.thumb"` closes its jaws and leaves the game excavator's thumb still, and an item carrier's control bound to any of the same keys, such as crawler_excavator's Thumb, still on those keys, its own other keys working it as before, until the player binds the attachment's control itself off them or it is let go. Of the same kind, an axis's for an axis, a press's for a press or a toggle and a hold's for a hold, and not a travel control such as `machines.drive` or `machines.steer`. `like = "machines.slew"` follows the Attachment lever. An id the game has not got refuses the mod, naming it. |

Output: `value`, the control's value.

A select (`kind = "select"`) picks the machine's speed range, which the player steps with the game's Speed range keys and sees on the seat card. One a machine.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | |
| `kind` | `"select"` | required | |
| `positions` | 1 to 9 shares, each over 0 and up to 1 | required | Each range's share of the drive's `top_speed`, of a road drive's `max_speed` where it has `range_box`, or on a `[[motor]]` item of the speed the engine's `rated_rpm` rolls its wheels at in each box's fastest forward ratio, forward as the wheels turn at the end of the whole chain. The seat card's RANGE line shows that speed times the share. |
| `start` | whole number, an index of `positions` from 0 | 0 | The range a fresh machine starts in. |

Outputs: `value`, the picked range's share; `position`, its index from 0.

```toml
[[control]]
name = "blade_lift"
label = "Blade lift"
kind = "axis"
ends = ["lower", "raise"]
key = "Down / Up"
pad = "LB + RS y"
stick = "right y"

[[control]]
name = "range"
kind = "select"
positions = [0.4, 0.7, 1.0]
start = 2

[[control]]
name = "float"
label = "Float"
kind = "toggle"
key = "N"
pad = "B"
stick = "right button 4"
```

How a binding text reads:

- An axis's text is `"plus / minus"`: the source for the positive end, then the negative's, as in `"PageUp / PageDown"`. A source that is itself an axis, such as a gamepad stick, may stand alone, and a `-` before it turns it round, as in `"-LS y"`.
- Keyboard: SDL's key names, such as `W`, `Space`, `Left Shift`, `Right Ctrl`, `Left Alt`, `Up`, `PageUp`, `PageDown`, `Home`, `End`, `Insert`, `Delete`, `Keypad 8`; the mouse buttons `LMB`, `MMB`, `RMB`, `Mouse 4`, `Mouse 5`. On an axis a Shift, Ctrl or Alt key may be held before another, `"Left Shift + W"`.
- Gamepad: the buttons `A`, `B`, `X`, `Y`, `Back`, `Start`, `LS click`, `RS click`, `LB`, `RB`, `d-pad up`, `d-pad down`, `d-pad left`, `d-pad right`, and the axes `LS x`, `LS y`, `RS x`, `RS y`, `LT`, `RT`. On an axis a button may be held before another, `"LB + d-pad up"`.
- Joysticks and wheels: a device word, `left`, `right`, `wheel`, `pedals`, `shifter` or `handbrake`, then `button N` (1 to 128), `x`, `y`, `axis N` (3 to 8) or `hat up`, `hat down`, `hat left`, `hat right`; for instance `"right button 2"` or `"left x"`.
- A press, a hold or a toggle takes a single source with nothing held before it.

Which joystick stands for `left`, `right`, `wheel` and the rest is the player's: they give the joysticks roles for the item in its view of the Controls page, as for the game's machines.

A text that does not read is not a refusal: that device is left unbound, with a line in the log. A key the game's own controls use works both at once, and the Controls page marks the conflict. The gamepad's right stick is the exception: in the item's seat, a control whose own `pad` is `RS x` or `RS y` with nothing held before it takes the stick from the camera, while one with a button held before it, `"LB + RS y"`, leaves the camera the stick while that button is up. A control `like` one of the loader's or the dozer's rows, their Arm, Bucket, Blade lift or Blade tilt (`loader.lift`, `loader.curl`, `dozer.lift`, `dozer.curl`), shares the stick as that seat does, by its Camera stick row: by default the stick works the control and looks around while LB is held. A player who had the game before that was the default stays on the older layout, hold LB, until they pick another: in it those rows are `LB + RS` and the stick looks until LB is held. Either way the player's own changes to that seat's rows and its Camera stick carry over.

## The panel `[[panel]]`

A place on the machine where a player on foot works some of its controls: a crusher's control box, a pump's switch. Standing within its `reach` across the ground, and within its `reach_up` up or down, a player works a press or a toggle with Use, each one a thing Use offers there in the panel's order, Next action stepping between them, the prompt saying the control's `prompts` or its `label`, a toggle's with "on" or "off" after it. A machine's panels come first panel first: the first whose `lead` stands, else the one the player stood nearest, which keeps the lead until another stands 0.3 m nearer, so a player between two, or a frame its legs lift, does not swap what a press takes; the rest follow in the file's order, and machines by their nearest panel in reach. The panel's one axis or hold with the Trailer jack keys, as at a trailer's jack, the nearer of the two taking the keys where a jack's crank is in reach too. The machine holds what is worked there: a toggle stays latched after the player walks off, and an axis or a hold goes back to rest as soon as nobody holds it. On a machine with a seat a panel's control also works from the seat, reading whichever of the two is further from rest, a toggle on while either has it on. In a session any player works it, the peer that runs the machine taking the press or the lever from the player's walker standing within its reach. Up to 4 a machine.

Next action has no key on the keyboard until a player binds one, so a second press or toggle on one panel is out of most players' reach. Give each its own panel at the button it is drawn at, half a metre or more apart: the nearer one takes Use, as the crusher's `box` and `button` do once it runs, or the one whose `lead` stands.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | |
| `body` | a body's name | the first | The body the panel is on. |
| `at` | [x, y, z] m, in the item's frame | required | Where the panel stands, measured from as the reach is. |
| `reach` | 0.3 to 5 m | 1.5 | How near a player stands to work it, across the ground. |
| `reach_up` | 0.5 to 5 m | 2.5 | And up or down: the game's crusher's side panel's 2.5, its crank's 2.0. |
| `controls` | 1 to 8 control names | required | The controls it works, each an axis, a hold, a press or a toggle, and each on this one panel. At most one axis or hold a panel, since the walker's Trailer jack keys work one held control at a panel for now, and at most 24 toggles on all the panels together. |
| `lead` | a condition | none | While it stands, Use offers this panel first of the machine's wherever the player stands, the first in the file's order where several stand: the crusher's control box while it is stopped, since its button waits on the engine. |

A machine with no seat, `[hooks]` or `[s_pins]` has every control on a panel, since nothing else could work it.

```toml
[[control]]
name = "switch"
label = "Engine"
kind = "toggle"

[[control]]
name = "lift"
label = "Feeder lift"
kind = "axis"

[[panel]]
name = "box"
body = "frame"
at = [1.2, 1.1, -2.0]
controls = ["switch", "lift"]

[[engine]]
name = "engine"
run = "switch.value"
```

## The travel mix `[[filter]]`

A filter mixes one stick's throttle and steer into a left and a right track lever, as the game's dozer drives, on the player's stick dead band.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | |
| `throttle` | a signal, -1 to 1 | required | Forward and back. |
| `steer` | a signal, -1 to 1 | required | Left and right. |

Outputs: `left` and `right`, the two levers, -1 to 1.

```toml
[[filter]]
name = "travel"
throttle = "throttle.value"
steer = "steer.value"
```

## Values `[[value]]`

A number of the machine's own that its step script sets and everything else reads: other rows as a signal, every script by its handle and every other player's game, as its owner's, as a joint's position goes to them. It is how a law the script keeps reaches the rest, such as a crusher's shaft spinning up with its engine, which the engine's revs, the render script's animation and its sounds all follow.

It holds what the step script last set (`Value:set`), 0 when the machine is built, when it is stood again and once its step script stops. Between two of another player's updates its value is blended as a joint's position is, so on their games a value set from 0 to 1 passes through the numbers between: a script that keeps a flag in one reads it with a threshold, `> 0.5`, never `== 1`. A save keeps it, and a load, like another player taking the machine over, goes on from it: the step script starts afresh, `start("load")` or `start("taken")`, with the value where it stood, so a script that wants it from rest sets it again there, as the example crusher's sets its `shaft` on a load. A machine with a value has a step script. Each value takes one of the machine's 32 state slots (see "Joints").

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | What scripts name it by, `machine.value(name)`, and its signal's unit. |

Outputs: `value`, the number, -1000 to 1000.

```toml
[[value]]
name = "shaft"
```
