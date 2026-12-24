# Hitch and Tow Eye

## The hitch `[[hitch]]`

A pin hitch, which the game's trailers' drawbar eyes couple to, and every item's `[tow_eye]`. One a machine, which needs a seat. In a session, a player who is not the host asks the host for a trailer standing within `ask_reach` of the pin, and the host takes it back once none of that player's machines is within `keep_reach`.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | |
| `body` | a body's name | required | |
| `at` | [x, y, z] | required | The pin. |
| `ask_reach` | 0.5 to 50 m | 4 | |
| `keep_reach` | 0.5 to 100 m, at least `ask_reach` | 8 | |
| `couple` | a signal, 0 to 1 | required | Its rise past 0.5 couples the trailer standing at the pin, or sets down the one it has. |
| `brake` | a signal, 0 to 1 | required | How hard the trailer is braked while the seat is taken; with the seat empty it is braked as `unseated` says. |
| `unseated` | `"whole"` or `"brake"` | `"whole"` | With the seat empty, the trailer braked whole, as the game's dozer brakes it, or by `brake` as when the seat is taken, as the game's articulated hauler and truck brake it with their rear wheels. |
| `outlet` | a signal, -1 to 1 | none | The rear outlets' spool a coupled tipping trailer's ram, or a towed item's `pump = "outlets"` ram, works off: up past 0 raises its bed, down lowers it, while the engine runs. The radial menu's Rear hydraulics run works it too. |
| `takes` | a list of `"trailer"`, `"bale_trailer"`, `"forward_station"`, `"wheeled_crusher"` and `"screener"`, each once | the first three | What the pin takes of the game's trailers, and of the mods' trailers those whose `[tow_eye] like` it names: the station board shows those as hitched by driving up to them, and a site that starts the machine with one on its pin must name one it takes. It does not decide what Hitch couples: the pin couples any trailer whose eye stands within reach of it, as the game's pins do. The truck's pin takes the first three; the articulated hauler's and the big loader's take all five. |

Output: `coupled`, 1 while a trailer is coupled and 0 otherwise.

A drawbar's nose weight is carried on springs rated for the machine alone, as the game's carriers' are. A fifth wheel is a pin over or just ahead of the rear axle, under a semi-trailer whose `[tow_eye]` stands high on its frame's nose with `reach_y` to suit the heights the two stand at, and whose `yaw_max_deg` may go up to 170 so the tractor can turn under it; the tractor's step script rates its springs for the trailer's nose. The eye's load, `machine.pin_load()`, is what the trailer's tyres do not carry, its mass ahead of its tyres' middle, at most four fifths of the trailer's mass, which the trailer's tyres are rated against in the same way; `machine.rate(kg, at)` rates the axle lines as if that load stood at the pin, the `[[hitch]]`'s `at` restated, and costs nothing while its arguments stay the same, so the script calls it every tick, as the trailer is coupled, set down or loaded. The tractor in `examples/semi_trailer` does it so:

```lua
local pin = vector.create(0, 0.35, -1.25)

function step(dt: number)
	machine.rate(machine.pin_load(), pin)
end
```

Only the pin's body is kept from meeting the coupled trailer, so the tractor's cab and frame must clear the trailer's neck at every yaw it is meant to reach. `examples/semi_trailer` is such a pair: its tractor unit is one body, which no coupled trailer meets, and its semi-trailer's `yaw_max_deg = 120` stops the box's side some 0.44 m behind the cab.

```toml
[[hitch]]
name = "hitch"
body = "hull"
at = [0.0, -0.18, -2.342]
ask_reach = 4.0
keep_reach = 8.0
couple = "attach.value"
brake = "drive.brake"
```

## The tow eye `[tow_eye]`

A tow eye makes the item a towed machine, the other side of a pin hitch, as the game's trailers are: a pin couples it, the game's machines' and every item's `[[hitch]]`, by its eye, draws it onto the pin and sets it down, and its carrier's brake brakes its tyres while it is coupled. It is only the eye: everything else a trailer has is the item's own rows. A drawbar is a box in the frame's `shape`; a jack is a foot body on a slider moved by a `[[ram]]` with `pump = "hand"`, asked by an axis on a `[[panel]]` at the crank, and wound up once coupled by a step script reading `machine.coupled()`, and the eye's `jack` names that slider so a set-down winds it to the ground; a tipping bed is a body on a hinge with a `[[container]]` that tips on it and a `[[ram]]` with `pump = "outlets"` and no `ask`, which the carrier's rear outlets' spool works (see "Rams"); and any other hydraulic function is a `[[ram]]` with `pump = "outlets"` and an `ask`, fed by the carrier's pump while it is coupled and its engine runs, asked by a `[[control]]` on no panel, which is the carrier's seat's while it is coupled, as an attachment's controls are, or by one on a `[[panel]]` or by its step script. Those seat controls are bound and shown on the Controls page under the item's name and take their carrier's keys through `like`, the Rear hydraulics' O / I free in the game's pin-hitch seats but I, the hauler's bed (see "Controls"). The figures are the game's trailer files' `[frame]` keys and meanings, in the item's frame. A `yaw_max_deg` past about 90, for tight reversing or a fifth wheel, turns the item's frame into its carrier's: only the pin's own body is kept from colliding with the towed item, so past that the two frames meet unless the item's neck is shaped to clear them.

`[tow_eye]` replaced the `[drawbar]` of the game's release of 2026-12-18: an item with a `[drawbar]` is refused, naming `[tow_eye]`. Its jack is now a body on a slider `[[joint]]` worked by a `[[ram]]` with `pump = "hand"` or `pump = "outlets"`, as above.

The eye is on the root, the frame. The item stands on one axle line or more, any mix of plain `[[axle]]` rows and `[[bogie]]` rows, a tandem, a tridem, a tandem bogie beside a tag axle, all tyre-mounted on the frame, with the game's trailers' convention: the frame's origin stands on the ground under the middle of its tyres, so the mean z of its every wheel is 0 and every hub stands the tyres' `radius` up, each within 1 mm. For one line that is the line at z 0, a bogie's middle being its two axles', with its hubs the radius up, a bogie's two axles standing at one height. The rating is simple: each tick the eye takes its share of the weight, every body weighing at its centre of mass and a container's load at its load point, and every tyre is rated alike on what the eye leaves them, whatever line it is on; the tyres are sprung and share it out by their own give. Plain axles are rigid in the frame, so several of them all bear only on a frame that stands about level: put the eye at the height of the pin that tows it, where a walking beam would turn to keep a pitched tandem's four tyres down. The tyres are braked at `[wheels] brake_torque`; nothing drives them. A site's row, a delivery and a respawn set it down as the game sets its trailers down, every joint at its `start`: with a `jack`, that slider wound down to meet the ground under its foot and the frame pitched onto it as the game's trailer stands on its jack, else level on its tyres, and it settles from there on whatever its bodies stand on. The stand reads the jack's foot off the jack body's boxes as they stand at the slider's 0, and the drawbar's front underside, which it stands the nose on where the ground rises under it, off the frame's box reaching furthest forward. While the eye stands too high or too low for a pin, the prompt says to retract or extend its support leg, as it says of the game's trailers; the crank, its motion and its prompt stay the item's own rows. Beside the eye an item may have any row but a `[[seat]]`, since a coupled machine is worked from its carrier's seat, which runs it, and a `[[track_pair]]`, since it stands on its tyres; with `[hooks]` or `[s_pins]` it is an attachment, and never towed.

A towed item is at the forward station among the trailers, by its `name`: ordered, it is delivered standing beside the station as the game's trailers are, at their delivery price, and sent back as they are. It is `like` one of the game's trailers, and the pins that take that trailer take it: the station shows it as hitched by driving up on those carriers, and a carrier's row may start it coupled only on one of them. Hitch itself couples it on any pin its eye stands within reach of, as it does the game's trailers. A site's or a scenario's `[[attachment]]` row of its id stands it, and a carrier's row starts it coupled on its pin by naming the item's id as its `trailer`, where the game's trailer is `trailer = "hitched"`. `examples/tipping_trailer` is the game's tipping trailer written so, and its second item, the three-axle tipper, a trailer of its own on three axle lines with two functions worked from the carrier's seat and no model, the place to start a trailer of your own.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `eye` | [x, y, z], z over 0 | required | The eye, on the pin when coupled. |
| `reach` | 0.01 to 2 m | 0.3 | How far the eye may stand off the pin across the ground and still couple. |
| `reach_y` | 0.01 to 2 m | 0.5 | And up or down. A coupling draws it up or down onto the pin at 0.10 m/s. |
| `draw_rate` | 0.01 to 5 m/s | 0.5 | How fast a coupling draws the eye onto the pin across the ground. |
| `yaw_max_deg` | 1 to 170 | 75 | The eye's turn on the pin each way about the pin, independent of pitch and roll. The semi-trailer in `examples/semi_trailer` turns 120. |
| `pitch_max_deg`, `roll_max_deg` | 1 to 89 | 30, 20 | The eye's pitch and roll on the pin each way, which bound each other: the two limits are one elliptical cone. |
| `like` | `"trailer"`, `"bale_trailer"`, `"forward_station"`, `"wheeled_crusher"` or `"screener"` | `"trailer"` | The game's trailer whose pins take it: the game's machines' pins that take that trailer, and every `[[hitch]]` whose `takes` names it. The wheeled crusher's and the screener's eyes stand for the articulated hauler's and the big loader's higher pins, not the truck's. |
| `jack` | a joint's name | none | The slider whose child is the leg the nose stands on set down: hanging from the root, its axis straight down, [0, -1, 0], from 0 wound up to its `max`, and nothing hanging from its child. |

```toml
[tow_eye]
eye = [0.0, 0.55, 4.05]
reach = 0.3
reach_y = 0.5
```

A second hydraulic function worked from the carrier's seat, beside the tip ram the spool works, the three-axle tipper's cover:

```toml
[[control]]
name = "cover"
label = "Cover"
kind = "axis"
ends = ["close", "open"]
key = "PageUp / PageDown"

[[ram]]
name = "cover_ram"
joint = "cover"
pump = "outlets"
ask = "cover.value"
rate_deg = 12
relief = 8000
```
