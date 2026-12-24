# The Grade Hold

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
