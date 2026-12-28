# Scripts

A script is a Luau file (https://luau.org) that gives a machine the laws that are its own: how a blade levels as its arms lift, when it floats, how a grade servo moves its rams, what its cab shows and how hard it sounds like it works. Everything the game does for every machine, the rams' hydraulics, the engine, the tracks in the soil, the grade sticks, towing and the player's controls, stays the game's, in the rows.

## Three entry points

An item names its scripts in one table, `[scripts]`, each key optional and each a plain `.luau` file name beside the item, 1 to 64 bytes; the table names at least one. Each script runs in a Luau state of its own that shares no variable with the others.

```toml
[scripts]
step = "crawler_dozer.luau"
cab = "crawler_dozer_cab.luau"
render = "crawler_dozer_render.luau"
```

| Key | Its function | Runs on | When | For |
|---|---|---|---|---|
| `step` | `step(dt)` | the one game that simulates the machine: in single player yours, in a session the game of the player driving it | each tick, before the rams and the physics | what the machine does: asking its rams, its valves' float, its set axes, a grade servo |
| `render` | `render(dt)` | every game that has the machine, the driver's and every watching game | each tick, after the physics | what is heard or seen of it from anywhere: its voices, and parts drawn outside the cab |
| `cab` | `cab(dt, fresh)` | only a game whose eye is in this machine's cab: its driver's in the cab view, a passenger's, or a recording played back from a cab view | each tick, right after `render` | what is seen only from the seat: the parts `[model] inside` names |

An attachment's step script runs, while its carrier's bracket pins it, on the game that simulates the carrier, each tick right after the carrier's own rams; its controls are that seat's, and `machine.running()`, `rpm()`, `stalled()` and `occupied()` read the carrier's engine and seat. Let go, it runs on the game that simulates the attachment, its controls reading 0. An attachment has no cab script.

`dt` is the tick's length in seconds. `fresh` is true on the cab script's first tick after the eye was elsewhere, when whatever it tracked from tick to tick is stale; the example shows its levers where they stand at once rather than easing them from where the eye left them.

Each may have an optional `start(how)`, run once after its file's top level has run, before its first tick, `how` saying why the script's state begins on this game:

| `how` | When |
|---|---|
| `"site"` | The machine was built from a row of the site and the run starts fresh: a new game on the site, or a scenario. |
| `"new"` | It was built in play: ordered and delivered, or built again by the game's own cycles. |
| `"stood"` | The game stood it again after it had begun: a respawn, a recovery or a call. Every joint is back at its `start`, its `[tow_eye] jack` wound to the ground, every `[[panel]]` toggle off and every `[[value]]` 0. A carrier's respawn placing what is on its pin keeps them. |
| `"load"` | A save was loaded: the machine stands as saved, its toggles and values as they were. |
| `"taken"` | This game took the machine over from another player's, as it stood there. |
| `"view"` | A render script on a game that only shows the machine, and every cab script, which begins when the eye enters the cab rather than with the machine. |

The step script hears all but `"view"`. Begun on a site's start or a save's load, its `start(how)` runs before anything reads the machine, a prompt included, so what it latches and sets (`machine.latch`, `Value:set`) stands from the first moment a player sees it; built, taken over or stood again in play, at its next tick. The render script `"view"` or the reason the machine began with on the game that runs it, kept through a respawn, since the render script's state is not made again. A `start()` with no parameter still runs. A script whose file has no global function of its own entry point is stopped at load, and so is one that defines another entry point's function: a step script with a `render` or `cab`, a render script with a `step` or `cab`, a cab script with a `step` or `render`.

The game compiles every script when the mod loads, so a script that does not compile refuses the mod, with its line. A script's variables are neither saved nor sent: loading a save or a player joining runs each file and its `start(how)` again from the beginning, another player's game taking the machine over runs the step script afresh there, and a respawn runs it afresh where it is simulated, unless it has stopped, which it stays. The cab script's state is made when the eye first enters this machine's cab and dropped when it enters another mod machine's cab with a cab script.

**Why separate scripts.** On a game that only watches the machine, `step` never runs, and only one game at a time is in a given cab. Were the functions in one file, a variable `step` sets would be nil or stale wherever only `render` runs, and a sound that read it would play something the driver never heard, on the watching games alone. Kept apart, the render script plays only from the machine's readings below, which every game has, so every game hears the same machine, and a mistake shows on your own game first.

## Tuning figures, `[tune]` and `tune`

The item's own figures, the numbers its scripts use, are declared in `[tune]` and read by every script as `tune.<name>`.

```toml
[tune]
hold_gain = { value = 10.0, min = 0.0, max = 50.0 }
hold_release = { value = 0.1, min = 0.0, max = 0.5 }
```

Each entry is `name = { value, min, max }`, all three numbers required, `value` within `min` to `max` and `min` not over `max`. A name is 1 to 64 characters of `A`-`Z`, `a`-`z`, `0`-`9` and `_`, not starting with a digit. At most 64 entries. `min` and `max` are the range a tuning slider would span. The scripts read each value rounded to the game's single precision.

`tune` is a read-only table: a script cannot write it, and reading a name it lacks, `tune.hold_gian` say, stops the script with "no tune entry 'hold_gian'", so a misspelt figure fails at its first read on your own machine. Read `tune.x` where you use it, each tick; do not copy it into a local at the file's top level. To change a figure, edit `value` in the item file and press RELOAD on the main menu's Mods page.

## The calls

Everything is in the world's axes, +y up, in metres, seconds and newtons, and in degrees where a joint's or a part's turn is meant, unless it says otherwise. Vectors are Luau's `vector` type: `vector.create(x, y, z)`, with `+ - * /`, `vector.dot`, `vector.cross`, `vector.normalize` and `vector.magnitude`.

Where: "anywhere" means any script's top level, `start()`, `step`, `render` and `cab`; "step", "render" and "cab" mean only inside that function. A call anywhere else is an error that stops the script, on every game alike, so a misplaced call fails on your own first run.

A script reaches a unit through a handle, made once by name, usually at the file's top level: `machine.ram("lift_ram")`, `machine.body("hull")`, `machine.part("cab_tiller")`. A name that names nothing stops the script where the handle is made. Keep the handles; making one again returns the same handle.

**The machine**

| Call | Where | Returns |
|---|---|---|
| `machine.lever(name)` | step | A control's value by its name: an axis -1 to 1, a hold 0 to 1, a toggle 1 or 0, a select its range's share. A seat's control reads 0 while nobody works the seat or the engine does not run; a control on a `[[panel]]` is read whatever runs. An error on a press. |
| `machine.pressed(name)` | step | True on the one tick after the press control `name` went down, however long it is held. A seat's press reads false while the engine does not run; one on a `[[panel]]` is read whatever runs. An error on a control that is no press. |
| `machine.worked(name)` | anywhere | True in the script's one call after the `[[panel]]` control `name` was worked on this game: where the machine runs, when a player's Use or lever there took, its own or asked by another player; on the asking player's game, at once when it asked. The step and the render script each see a work once, though they run at different points of the tick, and several works between two calls read as one. An error on a control no panel works. |
| `machine.release(name)` | step | Lets a toggle control's latch go, as the game's dozer drops its Float on a raise of the blade. This tick still reads it latched; from the next it reads 0, and a `[[panel]]`'s toggle, which the machine holds, is off from the end of this step. An error on a control that is no toggle. |
| `machine.latch(name)` | step, and the step script's `start(how)` | Latches a `[[panel]]` toggle on, as a player's Use there would, whatever its `needs` says, which gates players alone, and without counting toward `machine.worked`: the wheeled crusher's Legs latched at a site's start. This tick still reads it off; from the next it reads 1. An error on a control that is no toggle, and on a seat's toggle, which the game holds off its driver's key: a script may let one go but not set it. |
| `machine.toast(text)` | step | Shows the driver one line, an attachment's or a coupled trailer's its carrier's driver: at most 64 bytes, cut past that, and one a second, a sooner one dropped. Empty text or a control character is an error. Also written to the log. |
| `machine.running()` | anywhere | Whether the engine runs. |
| `machine.engine()` | anywhere | `"off"`, `"cranking"` or `"running"`. |
| `machine.rpm()` | anywhere | The engine's revs, 0 with none. |
| `machine.stalled()` | step | Whether water has flooded and stalled the engine with someone in the seat. |
| `machine.occupied()` | step | Whether someone sits in its seat; always false on a machine with no seat, whatever its engine's switch says, but an attachment, which reads its carrier's seat. |
| `machine.load()` | anywhere | 0 to 1: how hard the engine works, the larger of `pump_load` and `drive_load`. |
| `machine.pump_load()` | anywhere | 0 to 1: what the rams draw on the pump. Levers at rest draw nothing, however hard the machine drives. |
| `machine.drive_load()` | anywhere | 0 to 1: what the drive asks of the engine. |
| `machine.throttle()` | anywhere | -1 to 1: the drive's `pedal`, the track lever pushed furthest this tick, times the range's share, or on a drivetrain the throttle asked of the `[[motor]]` asked the most. |
| `machine.braking()` | anywhere | Whether the brake is on, as the brake lights show it. |
| `machine.brake_share()` | step | 0 to 1: how much of the brake is on. |
| `machine.speed()` | anywhere | m/s the first body moves at, any way. |
| `machine.forward_speed()` | anywhere | m/s the first body moves at along its forward, negative backing. |
| `machine.track_speed()` | anywhere | Each belt's speed, m/s, left then right, as two numbers. An error on a machine without tracks. |
| `machine.top_speed()` | anywhere | The drive's `top_speed`, a road drive's `max_speed`, or a `[[motor]]` item's forward speed at its engine's `rated_rpm`, each box in its fastest forward ratio, m/s. Forward is how the wheels turn at the end of the whole chain: over a gear or a diff with a negative ratio, a box's negative ratios are its forward ones. Where no ratio drives forward, it is the fastest in reverse. |
| `machine.start_range()` | anywhere | The share of `top_speed` the select's `start` position gives, 1 on an item with no select: the range another player's game, which knows only the machine's motion, reads its belts against, as the excavator example's copy branch does. |
| `machine.cut_force()` | anywhere | Newtons the ground pushes back on its cutting bodies and on what its `[bracket]` or its `[coupler]` pins with, as the World booked them last tick. |
| `machine.towing()` | anywhere | Whether its hitch has a trailer coupled. |
| `machine.coupled()` | anywhere | Whether a pin holds its own `[tow_eye]`: it is coupled to a carrier. |
| `machine.pin_load()` | anywhere | kg the eye of the trailer on its hitch leaves on the pin, what the trailer's tyres do not carry, with its load; 0 with nothing coupled. A watching game weighs the load it has, which reads low while another player's grains are still loose in the bed. |
| `machine.rate(kg, at)` | step | Rates the springs of its two axle lines as if `kg` more, 0 to 100000, stood at the point `at` of its first body's frame (+x its left, +y up, +z forward), within 20 m of its origin on each axis, as well as its own bodies: a fifth wheel's trailer nose, a load the rows do not weigh. Kept until set again; `rate(0, at)` is the build's rating, which the machine is back on when the script starts and once it stops. Calling it again with the same figures does nothing. An error on a machine with tracks, one with no `[[axle]]` and a towed one, whose tyres are rated on what its eye leaves them. Not saved and not sent: the script rates it again as it runs, after a load, on the game that takes the machine over, and nowhere else. |
| `machine.chains()` | step | Each tow chain or winch line end hooked on it, as a list of tables: `point`, its `[[recovery]]` number from 1, `pull`, newtons at that end, and `toward`, the unit vector the chain leaves it along. Only chains this game solves. |
| `machine.chain_pull([n])` | step | Newtons the chains hooked on recovery point `n`, from 1, pull it with, or with no `n` the most on any of them; 0 with none hooked. An error on a number that names no point. |
| `machine.contacts()` | step | Every contact point the physics solved on any of its bodies last tick, as a list of tables, strongest first, and how many there were: at most 256 are listed, so a second value larger than the list's length says some were left out. The fields are below. |
| `machine.impacts()` | anywhere | What happened to the machine since this script's last call, as a list, below. |
| `machine.wet()` | anywhere | 0 to 1: how much its tracks splash through standing water, each game's own; 0 while a recording plays. |
| `machine.is_copy()` | anywhere | True on a game that only watches the machine, where `step` does not run. |
| `machine.stream_held()` | anywhere | True on a watching game in a tick whose stream held its last sample, so a value worked out from tick to tick should start again; false on the simulating game. |
| `machine.time()` | anywhere | Seconds since the script started on this game, a tick at a time. Not the same on two games. |

**Joints**

A joint is named by its row's name, or a gimbal's ram axis by `<joint>.<axis>`. Positions are in the file's units: degrees, or metres on a slider. `machine.joint` also reads an articulation's axis by `<articulation>.<axis>`, such as `"hitch.steer"`: the child body's turn on the parent about that axis, in degrees, signed as its `min_deg` and `max_deg` are; the other joint calls read joints alone.

| Call | Where | Returns |
|---|---|---|
| `machine.joint(name)` | anywhere | Its position, or an articulation axis's turn; -180 to 180 degrees on a hinge that `turns`. An error on a name that is neither a joint nor an articulation's axis. |
| `machine.joint_speed(name)` | anywhere | Its speed over the last tick, the file's units a second; on a hinge that `turns`, the shorter way round. |
| `machine.joint_range(name)` | anywhere | Its two stops, as two numbers; -180 and 180 on a hinge that `turns`. |
| `machine.joint_load(name)` | anywhere | 0 to 1: the share of its ram's relief the ram pushed with over the last tick, of its `brake` while the brake holds; 1 when asked on against its stop; 0 for a joint with no ram and for a posed joint, which pushes nothing. |
| `machine.joint_ask(name)` | anywhere | -1 to 1: what its ram's valve asks this tick, a share of its rate; 0 for a joint with no ram. |
| `machine.axis(name)` | anywhere | A gimbal's set axis by `<joint>.<axis>`, an `Axis` handle. An error on an axis with a ram. |
| `Axis:set(value, rate)` | step | This tick's target of the set axis, degrees and degrees a second. A tick whose step does not set it keeps its value at rate 0. While a plow is pinned on a `[bracket]` hanging from its gimbal, the axis stands at its `reads` hinge's measured angle at this rate instead. |

**Rams**

| Call | Where | Returns |
|---|---|---|
| `machine.ram(name)` | anywhere | The `[[ram]]` row's handle, `Ram`. |
| `Ram:ask(share [, gain])` | step | Asks the ram this tick in place of its row's `ask`: `share` -1 to 1 of its rate, times `gain`, 0 to 4, which defaults to the seat's Hydraulic speed; 1 runs it at its rated rate whatever the seat says. A control the script reads and passes on comes whole off a key, where a ram's own `ask` control comes at one over the Hydraulic speed, so pass 1 where a key should run the ram at its rated rate. A ram not asked by the script this tick takes its row's ask. Asked nothing while the pump's engine does not run. An error on a ram with no pump, and after `Ram:command` in the same step. |
| `Ram:float()` | step | Puts the ram's valve in its float position this tick: relieved at its `float_relief`, or its motor let go and its child carried at its `float_carry`, asked nothing, the load resting on what the tool stands on. It and `Ram:ask` each take the other's place, the later standing. An error on a ram with neither, and after `Ram:command` in the same step. |
| `Ram:command()` | step | The stroke and the rate, in the joint's units and those a second, the rams will drive this ram to this tick given what this step has asked it so far. Ask it first: an ask after reading the command is an error. `level:set(lift:command())` keeps a set axis turning with a ram exactly. A ram that shares its pump's `power` is the exception: its command takes the pump's share as it stood last tick, so while the share is changing the command is a step behind the ram. |
| `Ram:stroke()` | anywhere | The stroke the ram was last driven to; on a copy, the angle its owner streamed, which can stand a hair past a stop: clamp it to `Ram:range()` for the stroke the owner's ram holds, or read `machine.joint` for the copy's own joint. |
| `Ram:rate()` | anywhere | Its full rate, `rate_deg` or `rate`. |
| `Ram:range()` | anywhere | Its joint's two stops. |

**Values**

| Call | Where | Returns |
|---|---|---|
| `machine.value(name)` | anywhere | The `[[value]]` row's handle, `Value`. |
| `machine.signal(name)` | step | The number the signal `name`, `"<unit>.<output>"`, stands at as the rows left it, such as a wheel's `"front_left.load"`: one a later row writes this tick reads last tick's (see "Signals and their order"). An error on a name that is no signal. |
| `Value:set(x)` | step, start | Sets the value to `x`, a number clamped to -1000 to 1000, from this step on, kept until set again; a number that is not finite is refused. 0 when the machine is built or stood again and once the step script stops; a load and a take-over keep it. Set in the step script's `start(how)`, it stands before anything reads the machine, a prompt included. |
| `Value:get()` | anywhere | The value as it stands: on the game simulating the machine, what the step script last set, read in the step after the set; on another player's game, its owner's. |

**Belts**

| Call | Where | Returns |
|---|---|---|
| `machine.belt(name)` | anywhere | The `[[belt]]` row's handle, `Belt`. |
| `Belt:run(share)` | step | Runs the belt at `share`, 0 to 1, of its `speed` from this step on, held until set again, whether or not the engine runs. 0 when the script starts and once it stops. |
| `machine.intake(name)` | anywhere | The `[[intake]]` row's handle, `Intake`. |
| `Intake:run(share)` | step | The share, 0 to 1, of its `rate` it may take, kept until set again, whether or not the engine runs: 0 switches it off. 0 when the script starts and once it stops; it takes only while its belt moves with room. |
| `machine.shaker(name)` | anywhere | A `[[shaker]]` row's handle, `Shaker`. |
| `Shaker:run(share, boost)` | step | The share, 0 to 1, it shakes at, and `boost`, 0 to 4 and 1 where left out, on its kick alone: its kick is `hop_mps` times the share times the boost and its spin `hop_spin` times the share, kept until set again, whether or not the engine runs. 0 when the machine is built, when the script starts and once it stops, the boost 1. The game's crusher boosts its kick twice over once its jaw has starved. |
| `Shaker:rocks()` | anywhere | The rocks lying in its box at its last tick, one another player's game holds left out while it stands still; 0 on another player's game. |
| `machine.jaw(name)` | anywhere | The `[[jaw]]` row's handle, `Jaw`. |
| `Jaw:run(share)` | step | The share, 0 to 1, the jaw works at: how fast it works a rock it breaks and chews one onto its belt, kept until set again, whether or not the engine runs. 0 when the script starts and once it stops; it works only while its belt moves. |
| `Jaw:chewing()` | anywhere | Whether it holds a rock it chews. On another player's game, its owner's. |
| `Jaw:took()` | step | Whether it took a rock whole at its last tick. |
| `Jaw:broke()` | step | Whether it broke a rock at its last tick. |

**The grade hold**

| Call | Where | Returns |
|---|---|---|
| `machine.grade(name)` | anywhere | The `[[grade_hold]]` row's handle, `Grade`. |
| `Grade:engaged()` | step | Whether the hold is on and its engine runs; false after this step's `let_go`. |
| `Grade:locked()` | step | Whether its tilt is locked to the held cross grade; false on a hold without `tilt_lock`. |
| `Grade:error()` | step | Metres the edge's middle must rise to stand on the held surface plus the offset; 0 while not engaged. |
| `Grade:cross_error()` | step | Metres the edge's +x end stands over where the held cross grade would have it; 0 while not engaged. |
| `Grade:let_go()` | step | Lets the hold go at once, as a hand past the release does: the rest of the step reads it disengaged, and the machine lets it go before its rams move. |

**Bodies**

| Call | Where | Returns |
|---|---|---|
| `machine.body(name)` | anywhere | A body's handle, `Body`. |
| `Body:position()` | anywhere | Its origin, metres from the site's origin. |
| `Body:up()`, `Body:forward()`, `Body:right()` | anywhere | Its axes as unit vectors; `right` is the machine's right, -x in the item file. |
| `Body:velocity()`, `Body:spin()` | anywhere | m/s and rad/s; a posed part's, its carrier's motion at its origin and its joints' on it besides. |
| `Body:height([at])` | anywhere | Metres of its origin over the ground beneath it, or of the point `at` in its own frame (+x its left, +y up, +z forward) over the ground beneath that point, as `Body:water` reads one; a point more than 100 m from the origin on any axis reads the origin's. A towed item reads where its tyres touch so, each tyre's point at its frame's ground line. |
| `Body:mass()` | anywhere | Its mass from the file, kg; 0 for a posed part. |
| `Body:carry(share)` | step | The share, 0 to 1, of its shapes' `carries` velocity what lies on them is carried at, kept until set again; 0 when the script starts and once it stops. |
| `Body:com()` | anywhere | Its centre of mass, metres from the site's origin; a posed part's, its origin. |
| `Body:water([at])` | anywhere | Metres of water standing over the ground at its origin, or at the point `at` in its own frame (+x its left, +y up, +z forward), 0 dry, and whether that point is under the water's surface, as two values. A point more than 100 m from the origin on any axis reads 0 and false. Each game's own water. |
| `Body:ground([at])` | anywhere | The name of the material on top of the ground under its origin, or under the point `at` in its own frame (+x its left, +y up, +z forward), such as `"snow"` or `"gravel"`, nil off the map and for a point more than 100 m from the origin on any axis. Each game's own ground. |
| `Body:nudge(by [, wheels])` | render | Draws the body moved by the vector `by`, metres in its own frame (+x its left, +y up, +z forward), at most 0.05 long, kept until nudged again: an engine's or a roller's shake. With it go its part and what hangs from it, the rig's rows on its frames, on the first body the parts no body draws and the tracks, and on the seat's body the driver. Its wheels, those a `[[road_wheel]]` or a `[[rigid_axle]]` draws, stay on the ground unless `wheels`, a vector as `by` is, moves them; other bodies stay where they are, each nudged by itself. A longer vector is refused. It is a drawing alone, each player's own, neither saved nor sent: nothing in the physics moves, nor does the cab view's eye, so the cab shakes round it. A body drawn as its boxes, with no model, is not moved. |
| `Body:touching()` | step | The material its cutting edge presses this tick: the ground's top material where it presses hardest, `"rock"` for a stone, nil touching nothing. Nil always for a body that does not cut. |
| `Body:contacts()` | step | `machine.contacts()` for this body alone, and how many there were. |
| `Body:asleep()` | step | Whether the physics has put it to sleep: an asleep body's contacts are not solved, so it lists none until something wakes it. |
| `Body:bears(at, across, along)` | step | Whether the underside of a box on the body bears on something: its middle `at` in the body's own frame and its half extents `across` its x and `along` its z, 0 to 100 m. True where any of nine points across it, its corners, its edges' middles and its middle, stands within 1 cm of the ground beneath it, or where a slab 1 cm deep under it meets a solid other than the machine's own bodies: a rock, a log, a prop or another machine. The game's wheeled crusher asks it of each leg's pad and of its jack's foot, and the crusher example asks it the same. `at` more than 100 m from the origin on any axis is an error. |

**The model and the cab**

| Call | Where | Returns |
|---|---|---|
| `machine.part(name)` | anywhere | A model part's handle, `Part`. An error on a part something else poses: a body's, a gimbal axis's, the rig's, a wiper, the seat's spring part, a `[[key_fob]]` row's part, a recovery point's ring, or the driver's rim or shift lever. A driver's hand's `roller` gives a handle that only `Part:roll` takes. |
| `Part:roll(share)` | cab | Rolls a driver's hand's `roller` `share` of the way across, -1 to 1, kept until rolled again: the thumb's end crosses toward its stick's `_grip_thumb_roll` mark at 1, back past its rest at -1, and the roller spins as far. An error on any other part. |
| `Part:turn(a [, b])` | render or cab | Turns the part `a` degrees about the way to its `<part>_axis` part and `b` about its `<part>_axis2`, kept until turned again. A part with no `_axis` part turns about its own up; `b` is ignored without an `_axis2`. The cab script turns only parts `[model] inside` names, the render script only parts it does not; a turn on the other side's part is an error, and so is a turn on a driver's hand's `roller`. The driver's hands and feet follow the parts they hold. |
| `Part:spin(a, axis)` | render or cab | Turns the part `a` degrees about the vector `axis` in its parent's frame, at its origin, kept until spun again, in place of `Part:turn`: a part whose model has no `<part>_axis` part, such as a crusher's swing jaw about its shaft. The same parts as `Part:turn`, on the same side of the cab. |
| `Part:slide(by)` | render or cab | Moves the part by the vector `by`, metres in its parent's frame, each axis within 10 m, kept until slid again, over any turn: a hopper's shake. The same parts as `Part:turn`. |
| `Part:show(on)` | render or cab | `false` leaves the part, and what hangs from it as `leave_out` counts it, out of the drawing, and `true` draws it again, kept until told again: a screen's symbol lit only while what it stands for is on. Every part is drawn when the script starts. It is each player's own drawing, neither saved nor sent, and the part still turns and slides while it is not drawn. The same parts as `Part:turn`. |
| `Part:press(share)` | render | Brings a driver's thumb `share` of the way down onto the button of the stick its hand holds, 0 to 1, kept until pressed again, 0 until then: how far it goes is the hand's `press` in `[[driver]]`. The part may be one `[model] inside` names, since the driver is seen from outside too. It is each player's own drawing, neither saved nor sent. An error on a part no hand with a `press` holds. |
| `machine.hands()` | cab | The driver's hands, a `Hands` handle, where this game simulates the machine; nil on a game that only watches it, a passenger's, a played recording or a seat the host has not yet handed over. Ask it each tick. |
| `Hands:lever(name)` | cab | `machine.lever(name)` as the step read it this tick. An error on a press. |
| `Hands:travel()` | cab | The two track levers the drive was given this tick, -1 to 1, left then right. |
| `Hands:brake()` | cab | 0 to 1: the brake as this tick left it. |
| `Hands:range()` | cab | The seat's speed range among the select's `positions`, counted from 1, and how many positions there are, as two numbers: the position nearest the seat's share, as the engine's governor picks it. An error on an item with no select. |
| `machine.stick(name)` | anywhere | Where this game's player's bindings put control `name` on a cab's two sticks: the axis, 1 the left stick fore and aft, 2 aside, 3 and 4 the right stick's, and the sign that tips it fore or to the left for a positive value, as two values; nil for a control bound to neither, and for the select. The game itself keeps such a lever at its own place on the stick; your script decides, and the examples leave a stick at rest for a control that is on none. A roller does otherwise: see `machine.roller`. |
| `machine.roller(name)` | anywhere | Which hand's thumb roller this game's player's joystick bindings put control `name` under, whatever device they play with: the hand, 1 the left and 2 the right, by the joystick its first joystick binding is on, and the sign that crosses the thumb to the driver's right for a positive value, as two values. Any axis control bound on a joystick answers that joystick's hand, not only one meant for a roller: a boom on the right stick's y answers 2. A control the player has bound to no joystick keeps the hand and sign its own `stick` texts in the item file give it, as the game's excavator keeps its thumb under the right thumb; nil only for a control whose file and bindings both name no joystick, and for the select. The excavator example rolls its Thumb control's lever on that hand's roller. |

**Voices**

| Call | Where | Returns |
|---|---|---|
| `machine.voice(name)` | anywhere | A voice row's handle, `Voice`, by its `name`: the `[[engine_voice]]`, the `[[klonk]]` or a `[[loop_voice]]`. |
| `Voice:load(share)` | render | The engine voice's heard load, 0 to 1, kept until set again. Never set, or with the render script stopped, it hears its engine's own load. An error on a klonk or a loop voice. |
| `Voice:hit(hard)` | render | A klonk this tick, 0 to 1, such as a ram stopping: the mixer plays the hardest hit it was given since its last. An error on an engine voice or a loop voice. |
| `Voice:land(hard)` | render | A landing klonk this tick, 0 to 1: played as a hit, it arms the tool's rattle `rattle_s` later. An error on any voice but a klonk. |
| `Voice:wiggle(hard)` | render | A pinned klonk's bucket wiggled this tick, 0 to 1, its tilt jerking: the mixer plays the hardest since its last as a wiggle, or a clonk where the klonk has no `wiggles`, the stronger of it and the hits choosing. An error on any voice but a klonk, and on a klonk that is not `pinned`. |
| `Voice:play(share)` | render | A loop voice's level, 0 to 1, times its `gain`, kept until set again, eased over the row's `ease_s`. Its rise from 0 plays the row's `start` take, if it has one. Never set, or with the render script stopped, it is silent. An error on any other voice. |

A contact's table, from `machine.contacts()` and `Body:contacts()`:

| Field | What it is |
|---|---|
| `body` | The name of its body. |
| `at` | The world point, metres from the site's origin. |
| `normal` | The unit normal, pointing out of what it met into the body. |
| `force` | Newtons along `normal` the contact pushed the body with. |
| `friction` | The friction on the body, a vector of newtons. |
| `depth` | Metres the body stood into what it met when the contact was found. |
| `fresh`, `speed` | Whether the contact is new this tick, and the m/s the two closed at along `normal` where it is; `speed` is 0 on a contact that lasts. |
| `against` | What it met: `"ground"`, `"edge"` (the map's cut face), `"rock"`, `"tree"`, `"wood"` (a felled trunk or log), `"prop"`, `"pipe"`, `"machine"` or `"body"` (anything else). |
| `material`, `yielded`, `cap`, `area` | Against the ground only: the ground's top material at the point; whether the ground gave way there under a cutting body; the most newtons the ground could push back there before giving way, -1 where it does not give; and the square metres the point stood for, 0 on a body that does not cut. |
| `machine`, `other_body` | Against a machine: its kind or item, and the name of its body where it is a mod's. |

The contacts are kept for a machine only once its script has called `machine.contacts()` or `Body:contacts()`, from the next tick on: the first call lists none. Its tracks are not in them, since the game's soil contact carries those.

`machine.impacts()` lists what happened to the machine since the same script's last call, one table an event, each heard once: landings, then crashes, then bangs, then splashes, each oldest first, empty for none. Every event has `kind` and `speed`, m/s. `"landing"`: its first body came down on the ground, the downward speed it lost in a tenth of a second. `"crash"`: the whole speed its first body lost in a tenth of a second, into the ground or a wall; `corner` the most any corner of its first body lost that tick, which a topple onto its side shows where its middle stops little; `material` the ground's top material under the first body and `water` the metres of water standing there. `"bang"`: another machine's body met one of its, their closing speed; `body` its own body's name, `machine` the other's kind or item, and `other_body` that body's name where it is a mod's. `"splash"`: one of its bodies fell into water, its downward speed; `body`, `mass` the kg falling in and `deep` the water's depth there. These are what every game knows of the machine, so a watching game's render script reads them too. The first call in each script hears nothing and starts the count; a recording playing hears none.

**What a watching game reads.** A watching game runs no physics of its own for the machine, so contacts and chains are `step`'s alone. Every "anywhere" reading but `is_copy`, `stream_held`, `time`, `wet`, `impacts`, `stick`, `pin_load` and a body's `water` and `ground`, which each game reads off its own world and player, is the same on each game, but some come over the network rounded, such as `drive_load` to a 255th and `cut_force` to 100 N. Write a render script that does not depend on more than that.

A name that names nothing, or an argument of the wrong type, is an error. A write past its range is clamped and one that is not a finite number is ignored; each is told once in the log.

## The libraries

The standard libraries are Luau's base, `coroutine`, `table`, `string`, `math`, `utf8`, `bit32`, `buffer` and `vector`, without `table.move`, `getfenv`, `setfenv` and `gcinfo`. There is no `os`, `io`, `debug` or `require`, and the globals and libraries are frozen. `print` writes a line to the game's log, `mod <id>: print: <text>`, its values apart by a space, at most 200 bytes a line and ten lines a second; a byte under 0x20 or 0x7f in the line, a print's or an error's, is written `?`. `math.random` gives the same numbers on every game and every run. `typeof` names a handle's kind: `Body`, `Ram`, `Belt`, `Intake`, `Jaw`, `Shaker`, `Value`, `Axis`, `Grade`, `Part`, `Hands` or `Voice`. The example's scripts start with `--!strict`, Luau's strict type checking.

## Budgets and failures

Each call into a script has a budget, counted at every loop and function call and for every 64 bytes its memory grows: 10000 for a `step`, 2000 for a `render` or a `cab`, and 100000 for a file's top level and `start()` together. Each call also has a time on its thread's clock: 20 ms for a `step`, `render` or `cab`, and 200 ms for the top level and `start()` together. A script's ticks together may take at most 150 ms of that clock in any second, which at 60 ticks a second is 2.5 ms a tick. Each script's memory is at most 4 MB, its own.

A script that errors where it does not catch the error, runs past its budget or its time, or reaches its memory is stopped for good on that game, with one line in the log: `mod <id>: script <file> stopped, the machine goes on without it: <reason>`, the reason naming the file and line where it can. A script that catches the budget's error cannot carry on. Each script stops alone, and the machine goes on as its rows make it:

- A stopped step script asks nothing more: each ram takes its row's `ask`, so the machine still drives and works by hand; its set axes keep their last values; the grade hold has no servo; its belts stop, its intakes, jaw and shakers stop running, its shapes carry nothing, its `[[value]]`s read 0, and its axle lines' springs are rated as the machine was built.
- A stopped render script sets nothing more: the engine voice hears its engine's own load, and the klonk and the loop voices are silent. A body it nudged is drawn in its place again and a thumb it pressed is up, while a part it turned, spun, slid or hid stays as it left it.
- A stopped cab script turns no parts.

A stopped script runs afresh when the machine is built again, as when the site is loaded again, and on another player's game that takes the machine over.
