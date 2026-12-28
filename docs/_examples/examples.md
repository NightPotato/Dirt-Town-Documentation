# The Examples

Eight of the zip's ten examples are machines of the game written as mods, their figures those of the machines you drive in the game, each with the game's own model and recordings, the roller's drive its law written in a script of its own (see "drum_roller"), and `examples/tipping_trailer` holds one machine of its own beside the game's, a three-axle tipper drawn as its boxes. The ninth, `examples/semi_trailer`, is two machines of its own drawn the same way, a tractor unit and the tipping semi-trailer it carries on its fifth wheel, and the tenth, `examples/running_gear`, three machines of its own on the running gear's rows. Copy any of them into your mods folder and it is at the station beside the game's own. Between them every row kind in this guide is used, and their files are commented row by row. Read them beside this guide, and start a mod of your own from the one nearer to it.

## crawler_dozer

`examples/crawler_dozer` is the game's crawler dozer, at the station as "Crawler dozer": a machine on tracks that pushes with a blade. It shows tracks and their hydrostatic drive, a blade on a four-axis gimbal worked by four rams, a cutting body, the grade hold and its screen and light bars, and all three scripts: a step script for the blade's level, float and grade servo, a render script for how hard the engine is heard to work, and a cab script.

| File | What it is |
|---|---|
| `mod.toml` | The manifest: the mod's id, name and its one item. |
| `crawler_dozer.toml` | The item file: three bodies (hull, push frame, blade), a hinge and a four-axis gimbal, four rams on one pump, a rigid track pair and its hydrostatic drive, the engine and its governor, the seat and eleven controls, the travel mix, the grade hold, the pin hitch, three recovery points, the model and its colours, six lamps, wipers, the exhaust, the key fob, the driver, the grade screen and two light bars, and five voice rows. |
| `crawler_dozer.luau` | The step script: the grade hold's servo, the blade's float, and the linkage that keeps the blade level as the arms lift. |
| `crawler_dozer_render.luau` | The render script: how hard the engine is heard to work, and when the blade klonks on its pins. |
| `crawler_dozer_cab.luau` | The cab script: the tiller, blade stick, pedals and rev needle, as seen from the seat. |
| `dozer.mesh` | The packed model. |
| `dozer.coarse` | The model's far copy, drawn at a distance, the bytes `tools/mod_coarse.py` makes from `dozer.mesh` (see "The far copy"). |
| `dozer.walk.toml` | The walk surface a player on foot stands and climbs on (see "The walk surface"). |
| `dozer_rig.toml` | The rig file: the drawn belt shoes, track wheels, cylinders and hoses. |
| 42 `.wav` files | The engine loops and start, the relief valve, the track hits and beds, the blade's klonks and the horn. |

## articulated_hauler

`examples/articulated_hauler` is the game's articulated hauler, a six-wheeled dump truck, at the station as "Articulated hauler", the game's own hauler's name, so the station lists the two alike. It shows what the dozer does not:

- Wheels on axles: three `[[axle]]` rows sharing one `[wheels]` table, the rear two on a `[[bogie]]` of walking beams, driven through a `[[wheel_drive]]` with its gears, brakes and parking brake.
- An articulation: the `hitch` joint between the tractor and the trailer frame, steered on its upright axis by a `[[steer]]` that the seat holds where the keys leave it, and free in roll on the other, righted by a `[[roll_spring]]`.
- A bed: a body with a `hopper` shape that bears on the ground without cutting it, a `[[container]]` that carries what is poured into it and sells it, and a chain `[[tailgate]]` the station may take off.
- A tipping ram that feels its load: the bed's `[[ram]]` on a hinge, its `load` adding what the bed carries to what the ram moves.
- A machine with no step script: everything it does is its rows' units, and its one script is the cab's.
- The rig file's `[[road_wheel]]`, `[[rigid_axle]]`, `[[beam]]`, `[[pinned_ram]]`, `[[posed]]` and `[[chain]]` rows, drawn off the `[model] frames` the item hands them.
- The `[[bed_voice]]`, `[[jolt_voice]]` and `[[drive_voice]]` rows: the bed's klonks and loops, the chassis' jolts, and the driveline, air brake and rolling.

| File | What it is |
|---|---|
| `mod.toml` | The manifest: the mod's id, name and its one item. |
| `articulated_hauler.toml` | The item file: three bodies (tractor, trailer frame, bed), the articulated hitch and the bed's tip hinge, six wheels on three axles, the rear two on walking beams, the wheel drive, the steer and the roll spring, the engine, one pump and the tip ram, the container and its tailgate, the seat and seven controls with the speed range, the pin hitch, five recovery points, the model and its colours, six lamps, the warning light and its two tell-tales, wipers, the exhaust, the key fob, the driver and six voice rows. |
| `articulated_hauler_cab.luau` | The cab script: the steering wheel, the dump and gear levers, the pedals and the two needles, as seen from the seat. |
| `hauler.mesh` | The packed model. |
| `hauler.coarse` | The model's far copy, the bytes `tools/mod_coarse.py` makes from `hauler.mesh`. |
| `hauler.walk.toml` | The walk surface, its tailgate's hulls leaving with the gate. |
| `hauler_rig.toml` | The rig file: the wheels, axles, walking beams, tip rams, the two halves, the bed, the tailgate and its chains. |
| 19 `.wav` files | The engine loops and start, the relief valve, the bed's klonks and lowering loop, the jolts, the air brake, the horn and the tyres rolling on gravel. |

## flatbed_truck

`examples/flatbed_truck` is the game's pickup truck, a four-wheel-drive truck with a flat deck, at the station as "Flatbed truck". It shows what the dozer and the hauler do not:

- A road drive: a `[[road_drive]]` on two `[[axle]]` rows on struts, the front pair steered at one angle by the Steer control and all four driven through three gears chosen off the speed. The seat's Brake / handbrake control is its `park`, the handbrake on the rear wheels, which at a standstill sets or releases the parking brake, as the game's truck's Brake key does.
- A winch on the front bumper: `[winch]`, worked from the seat by the Winch control and on foot by the remote that hangs on the cab's side.
- A `[deck]` that carries a dirt bike nobody rides, and a `[[passenger_seat]]` on the bench's other half, its rider's arm on the window sill.
- Tow rings: four of its seven `[[recovery]]` points name a ring of the model, which hangs on its pin and swings by the `[rings]` figures.
- Shoulder belts held at both ends: two `[[key_fob]]` rows on parts the model gives a `_hinge` mark.
- The driver's hands on the steering wheel's rim, hand over hand, by `[driver.rim]`, and the right hand throwing the column selector between forward and reverse by its `shift`.
- The chase camera's seat keys `chase_set` and `chase_speed_full`, which rest its orbit by the player's drive setting and blend it to the fast pair by 25 m/s.
- A rig file written by hand: the game's truck poses its wheels in its own code, so `truck_rig.toml`'s four `[[road_wheel]]` rows are the example's own.

| File | What it is |
|---|---|
| `mod.toml` | The manifest: the mod's id, name and its one item. |
| `flatbed_truck.toml` | The item file: one body (the chassis), four wheels on two axles, the engine and the road drive, the seat and six controls, the passenger seat, the pin hitch, the winch, the deck, seven recovery points and their tow rings, the model and its colours, thirteen lamps, the warning light and its two tell-tales, wipers, the exhaust, two shoulder belts, the driver on the rim and three voice rows. |
| `flatbed_truck_cab.luau` | The cab script: the pedals and the two needles, as seen from the seat. The steering wheel and the selector are the driver's. |
| `truck.mesh` | The packed model. |
| `truck.coarse` | The model's far copy, the bytes `tools/mod_coarse.py` makes from `truck.mesh`. |
| `truck.walk.toml` | The walk surface. |
| `truck_rig.toml` | The rig file: the four road wheels at their hubs, the front pair turned by the steer. |
| 12 `.wav` files | The engine loops and start, the parking brake's click, the tyres rolling on gravel and the horn. |

## wheel_loader

`examples/wheel_loader` is the game's large wheel loader, an articulated loader that works the game's own buckets and tools on a bracket, at the station as "Large wheel loader", the game's own large loader's name, so the station lists the two alike. It shows what the other three do not:

- A bracket that works the game's own attachments: `[bracket]` on the coupler body pins the large bucket it starts with, lets it go and draws it home again with the Attachment lock, and takes from the station every tool its `takes` names, the planing and rock buckets, the angle plow, the flipper bucket, the pallet forks and the jib among them. None of them is the item's: each is a machine of the game's that the bracket holds.
- An arm and a curl held level: the `lift` hinge starts at `start_deg`, half its lower stop, and the `bracket_mount` gimbal's `level` axis, set by the step script to the lift ram's command, keeps the bracket's attitude through a lift, its `curl` the second ram's stroke; the curl's rod is read against what the script set (`rod = "set"`) and its stops are joint limits (`hard_stops`), as the game's tilt hinge's are. Both rams `yield` to a load past their rating, and `hung_reach` adds what is pinned to what they move.
- A rear axle that rocks on a pin over its hubs, `oscillate` on its `[[axle]]` row, and a front and rear half that roll on their own masses, `roll_mass`.
- The grade hold on what the bracket pins: `[[grade_hold]] edge = "pinned"` holds the pinned bucket's lip by the game's loaders' own servo, `servo`, working the lift and slowing the curl, with no step script of its own.
- Float with a plow pinned: the lift ram's `float_carry` and `float_damping`, the step script lowering the arm until the plow meets the ground and then floating it.
- A seat that faces halfway between the halves (`face_between`), a chase camera that follows the tool (`tool_forward`) and a cab view that follows the bucket (`cab_follow`), and a driver whose right hand crosses between three levers, `levers` on its `[[driver]]` hand.
- Parts drawn off joints rather than bodies, `drawn = "joint"` on the arm and the bracket, and the model's bucket left out (`leave_out`), since the pinned bucket draws itself.
- The rig file's `[[driveshaft]]`, `[[tp_linkage]]` and `half_turn` on a `[[road_wheel]]`, and the rear axle as a `[[beam]]` rolled by the oscillating axle's angle.
- The `[[ram_voice]]` row, the boom's raise and lower loops off the lift ram, and a `[[klonk]] pinned`, the bucket's clonks, wiggles and slams heard off whatever the bracket pins, struck by the render script's `Voice:hit` and `Voice:wiggle`.

| File | What it is |
|---|---|
| `mod.toml` | The manifest: the mod's id, name and its two items, the loader and its bucket. |
| `wheel_loader.toml` | The item file: four bodies (rear half, front half, arm, bracket), the articulated hitch, the lift hinge and the bracket's gimbal, four wheels on two axles, the rear one oscillating, the wheel drive and the held steer, the engine, one pump and the lift and tilt rams, the bracket, the seat and twelve controls with the speed range, the grade hold and its servo, the pin hitch, seven recovery points, the model and its colours, eight lamps, the warning light, wipers, the exhaust, the driver and six voice rows. |
| `wheel_loader.luau` | The step script: the bracket's level through a lift, and the float's lowering and let go. |
| `wheel_loader_render.luau` | The render script: how hard the engine is heard to work, and when the bucket clonks, wiggles and lands. |
| `wheel_loader_cab.luau` | The cab script: the steering wheel, the three levers, the pedals and the two needles, as seen from the seat. |
| `large_loader.mesh` | The packed model. |
| `large_loader.coarse` | The model's far copy, the bytes `tools/mod_coarse.py` makes from `large_loader.mesh`. |
| `large_loader.walk.toml` | The walk surface, its hulls laid on the four bodies by `walk_bodies`. |
| `wheel_loader_rig.toml` | The rig file: the four wheels at their hubs, the rear axle, the lift, tilt and steer cylinders, the driveshaft and the TP linkage between the arm and the bracket. |
| `bucket.toml` | The second item, `wheel_loader_bucket`: the game's large bucket as an attachment, one body of its boxes, `[hooks]` and `[bucket]`, drawn by the model's bucket with the loader's far copy, and its lifting hook (see "Making an attachment"). It hangs on a bracket, scoops, and is held to grade and ridden up by rocks at its lip, and it is at the station among the attachments as "Large bucket". |
| 24 `.wav` files | The engine loops and start, the relief valve, the boom's hydraulic loops, the bucket's clonks, wiggles and slams, the parking brake, the tyres rolling on gravel and the horn. |

## crawler_excavator

`examples/crawler_excavator` is the game's excavator, a tracked machine whose house turns all the way round on its slew ring and digs with an arm, at the station as "Crawler excavator". It shows what the other four do not:

- A house that turns for ever: the `slew` hinge has `turns = true` and no stops, and the swing ram's `brake` lets the house coast at the ram's relief once its lever is let go and holds it where it comes to rest, as the game's swing brake does. While it holds and the machine has not settled, the tracks turn the whole machine as one mass, the house and arm with the base (`mass = "machine"` on the `[[hydrostatic_drive]]`).
- An arm in one plane: the boom, stick, thumb and bucket hinges, whose stops need not hold the pose the file draws, and two `[[plane]]` rows holding the stick and the coupler in the house's plane. The house and the arm `bears` on the ground without cutting it, the house with its own edge and `under_friction`, and the coupler `meets` the thumb, the one pair of its own bodies that collide.
- A pump whose rams share its power: `[[pump]] power` with its swash time `swash_s`, so the boom, stick and bucket slow one another when all three are asked at once; the swing and the thumb are `own_flow`, beside the share. Each arm ram's spool opens over `rise_s`. The pump names the drive, so a lever holds the engine off idle and the arm's load raises the revs, and the drive's `auto_idle_s` lets them back down after the last lever.
- The undercarriage of a machine that works off its tracks: the `[[track_pair]]`'s `ground_hold` and `bearing_rows`, the root's `roll_mass` and the travel range as the motors' speed, `range = { speed = ... }`.
- A thumb that grips: its ram `yields` when let go, its column following the rod, and `grip_hold_deg` holds it closed on what it has stopped against; its body's `grip_friction` is the tines' grip.
- An S70 quick coupler, `[coupler]`, that pins the game's excavator buckets and every item with `[s_pins]`, lets them go and draws them home with the Attachment lock control, its wedge drawn by the lock's stroke. It starts with the game's digging bucket.
- The grade hold on what the coupler pins, the game excavator's own servo: `servo` with `keeps`, the boom driven to keep the tool's lip on the held surface and the bucket ram to keep its attitude, the arm and the swing slowed. The cab's display shows the dig page, `[[screen]] page = "dig"`.
- Its arm drawn as the game's: the four arm bodies `drawn = "joint"`, the rig file's bucket rocker and link (`[[rocker_link]]`) and five cylinders with `across`, the coupler in the Tool coat (`tool_coat`), the model's bucket and its linkage left out by `leave_out_named`, and twenty hoses, `[[hose]]` and `[hose_look]`.
- A chase camera that looks half way to the bucket, `chase_focus` with `toward`, a driver whose thumbs roll the joysticks' rollers (`roller` and `thumb` on its hands), and a cab script that tips the joysticks as the player's bindings lay the arm on them (`machine.stick`, `machine.roller`).
- A `[[klonk]]` with `bangs`, so a hard knock on the boom, the stick or the thumb rings the arm's own klonk. Like the hauler it has no step script.
- A second item, `bucket.toml`, the game's digging bucket as a tool of the S70 standard: `[s_pins]` and `[bucket]`, each tooth and the lip's chisel with its own cutting edge (`sharpness`, `bevel` and `cut_margin` on the box), drawn by the excavator's model turned into the bucket's frame by `[model] rot_deg` (see "Making an attachment").
- A third item, `rock_claw.toml`, the game's rock claw as a tool of the S70 standard with parts on joints: a frame with `[s_pins]` and no `[bucket]`, a rotor on a `turns` hinge and two jaws on hinges on the rotor, each on a ram the carrier's pump feeds, worked by two controls that take the game's Thumb and Tiltrotator turn keys by `like`, and the game claw's catch of what its jaws clamp, `[catch]` (see "S pins" and "Catch").

| File | What it is |
|---|---|
| `mod.toml` | The manifest: the mod's id, name and its three items, the excavator, its digging bucket and its rock claw. |
| `crawler_excavator.toml` | The item file: six bodies (base, house, boom, stick, thumb, coupler), the turning slew and four arm hinges, two planes, a rigid track pair and its hydrostatic drive, the engine, one pump and five rams, the quick coupler, the seat and eleven controls with the travel range, the travel mix, the grade hold and its servo, the dig screen, five recovery points, the model and its colours, fourteen lamps, the warning light, wipers, the exhaust, twenty hoses, the driver and five voice rows. |
| `crawler_excavator_render.luau` | The render script: how hard the engine is heard to work, and when the arm klonks on its pins. |
| `crawler_excavator_cab.luau` | The cab script: the two joysticks and their rollers and the travel levers, as seen from the seat. |
| `excavator.mesh` | The packed model. |
| `excavator.coarse` | The model's far copy. |
| `crawler_excavator.walk.toml` | The walk surface. |
| `crawler_excavator_rig.toml` | The rig file: the drawn belt shoes and track wheels, the bucket's rocker and link and the five cylinders. |
| `bucket.toml` | The second item, `crawler_excavator_bucket`: the game's digging bucket as an S70 tool, one body of its 21 boxes, `[s_pins]` and `[bucket]`, drawn by the excavator's model with every part but the bucket left out. Every S70 coupler pins it, and it is at the station among the attachments as "Digging bucket". |
| `rock_claw.toml` | The third item, `crawler_excavator_claw`: the game's rock claw as an S70 tool of four bodies, its frame, rotor and two jaws, on three hinges with a ram each and two controls, catching what its jaws clamp, drawn by the claw's own model. At the station among the attachments as "Rock claw". |
| `rock_claw.mesh` | The rock claw's packed model. |
| `rock_claw.coarse` | Its far copy. |
| `rock_claw_rig.toml` | The claw's rig file: its two jaw rams, each barrel on the rotor and each rod on its jaw (`rod_on`). |
| 40 `.wav` files | The engine loops and start, the relief valve, the track hits and bed, the arm's klonks and the horn. |

## tipping_trailer

`examples/tipping_trailer` is the game's tipping trailer, a tandem-axle farm tipper that a machine with a pin hitch tows, at the station among the trailers as "Tipping trailer". It has no seat, no engine, no pump and no sounds: it is worked from its carrier's seat and by a player on foot at its jack's crank, and a short step script winds its jack up once it is coupled. It shows what the other five do not:

- A tow eye, `[tow_eye]`, which makes the item a towed machine, `like = "trailer"` the game's tipping trailer, so the station fits it where it fits that one: its eye, how far off a pin it still couples (`reach`, `reach_y`) and how fast it is drawn on, and how far it turns on the pin. Its tyres' brake is `[wheels] brake_torque`, which the carrier's brake works while it is coupled and which stands on set down. The drawbar itself is a box in the frame's `shape`.
- A jack made of ordinary rows: a `jack` foot body on a posed `leg` slider under the frame, a part of the frame's one body as the game's jack's foot is, drawn by the model's `jack_leg` part, a `[[ram]]` with `pump = "hand"` that moves it with no engine, asked by an axis control on a `[[panel]]` at the crank, which a player on foot works with the Trailer jack keys, and a step script, `tipping_trailer.luau`, that winds it all the way up from the moment it is coupled until a hand takes the crank, reading `machine.coupled()`. The eye's `jack` names the slider, so wherever it is set down or respawned the leg is wound to the ground as the game's trailer's is, 0.30 m on flat ground.
- A frame on one axle line: two `[[axle]]` rows of undriven tyres on a `[[bogie]]`'s walking beams, the frame's origin on the ground under the tandem's middle, its tyres rated on the weight the eye leaves them.
- In its second item, the three-axle tipper below, three plain axle lines, two more hydraulic functions worked from the carrier's seat, and a machine with no model.
- A box tipped from the carrier's seat: the bed is a body on the `tip` hinge and its `[[ram]]` has `pump = "outlets"`, so the carrier's rear outlets raise and lower it while it is coupled and it holds where it stands set down.
- A plain box for its load, `[[container]] box`, and a tailgate that is a body on a hinge of its own, held shut by the container's `gate` until the box tips past `latch_deg` and hanging free past that, so the load pours out under it.
- Plates that stand on a heap they tip onto: the bed's and the tailgate's `cut` with `push = false`, and `tool_coat = false`, so they wear the body's colour and not a tool's dirt. The tailgate states its `inertia`.
- A rig file that draws the tip ram's six stages between two of the model's `frames`, a `[[telescope]]` row.
- Three `[[recovery]]` points and nothing else a tow chain hooks.

| File | What it is |
|---|---|
| `mod.toml` | The manifest: the mod's id, name and its two items, the tandem tipper and the three-axle tipper. |
| `tipping_trailer.toml` | The item file: four bodies (frame, bed, tailgate, the jack's foot, a posed part of the frame), the tip hinge, the tailgate's hinge and the jack's posed slider, the tip ram and the jack's hand ram, the crank's control and panel, the box container and its gate, the tow eye, four tyres on two axles and a bogie, three recovery points, the model and its colours. |
| `tipping_trailer.luau` | The step script: the jack wound up once coupled. |
| `tipping_trailer.mesh` | The packed model. |
| `tipping_trailer.coarse` | The model's far copy. |
| `tipping_trailer.walk.toml` | The walk surface, its hulls on the frame, the bed and the tailgate. |
| `tipping_trailer_rig.toml` | The rig file: the four tyres at their hubs and the tip ram's six stages. |
| `three_axle_trailer.toml` | The second item's file: five bodies (frame, bed, tailgate, cover, the leg's foot, a posed part of the frame), the tip, tailgate and cover hinges and the leg's posed slider, the tip ram and two asked rams on the outlets, two seat controls, the box container and its gate, the tow eye, six tyres on three axles, three recovery points. |
| `three_axle_trailer.luau` | Its step script: the support leg raised once coupled. |

Getting it into play: order it at the forward station's TRAILERS, back a machine's pin up to its eye and press Hitch, or walk up to the hitch and press Use; if the eye stands too low or too high for the pin, wind the jack at its crank first. A site starts one standing with an `[[attachment]]` row of `kind = "tipping_trailer"`, its id, and coupled on a carrier's pin where the carrier's row states `trailer = "tipping_trailer"`. A save keeps it, its jack's and its bed's and tailgate's positions, and in a session every player hitches, winds and tows it as they do the game's trailers.

The second item, `three_axle_trailer`, at the station among the trailers as "Three-axle tipping trailer", is not the game's: a 15 t class tipper written for this guide, the place to start a trailer of your own. It has no `[model]`, so each body is drawn as its boxes and its tyres as the game's own wheels in `[wheels] color`, and no figure of it is the game's. It shows, key by key:

- Three axle lines beside `[tow_eye]`: three plain `[[axle]]` rows 1.25 m apart, the middle one under the frame's origin so the six wheels' mean z is 0, every hub the tyres' `radius` up. Plain axles are rigid in the frame, so its `eye` stands at 0.57 m, the height of the game truck's pin and the flatbed truck's: on a pin much higher, the hauler's or the loader's, the frame pitches nose up and the front axle hangs.
- Two hydraulic functions worked from the carrier's seat beside the tip ram: two `[[ram]]` rows with `pump = "outlets"`, each with its own `ask`, fed by the carrier's pump while it is coupled and its engine runs, at the carrier's Hydraulic speed, and each holding where it stands let go or set down. The tip ram, the one outlets ram with no `ask`, is still the carrier's Rear hydraulics.
- Their controls, `[[control]]` rows on no `[[panel]]`: Support leg and Cover, which the carrier's seat works while the eye is coupled, shown on the Controls page under the item's name, with default keys (`key`) that no seat that tows it uses.
- A hydraulic support leg in place of the tandem's hand-wound jack: the `foot` body on the posed `leg` slider under the drawbar, its ram `leg_ram` asked by Support leg, and the eye's `jack` naming the slider, so a site, a delivery or a respawn stands it on the leg as the tandem stands on its jack. The step script, `three_axle_trailer.luau`, asks the ram up from the tick it is coupled (`machine.coupled()`, `Ram:ask`) until the driver works the leg, so it is not dragged away down.
- A cover over the box: the `cover` body, one lid on a hinge along the left side's top edge, hanging from the bed so it tips with it, its ram `cover_ram` asked by Cover. Shut, the loose dirt rests on it (`grains = true`), so open it to load.

## wheeled_crusher

`examples/wheeled_crusher` is the game's wheeled crusher, a towed jaw crusher on a tandem of flotation tyres that a machine with a pin hitch tows, `like = "wheeled_crusher"` on its tow eye so that the pins that take the game's crusher take it, at the station among the trailers as "Wheeled crusher", its item id `jaw_crusher`. It has no seat: a player on foot starts its engine and stands it on its legs from the control box on its left side panel, and it runs on with nobody aboard. It shows what the others do not:

- An engine with no seat, `[[engine]]` with `run`, started and stopped by the `switch` toggle on a `[[panel]]`, which a player on foot works with Use, a second panel at the level button for the `legs` toggle, and a third at the drawbar's crank for its jack. Each says at the panel what the game's crusher says there (`prompts`), the legs work only while the engine runs (`needs`), the control box leads Use while the crusher is stopped and the nearer of the two once it runs (`lead`), and the render script presses the level button in when Legs is worked (`machine.worked`), so a player at its side panel meets the game's crusher.
- Four legs made of posed parts (`posed = true`): each an outrigger on a slider out from the frame, a leg on a slider under it and a pad on a gimbal under that, whose three turns about y, z and x stand it at any tilt, none a body of its own but shapes of the frame's one body that move as their rams move them, as the game's crusher carries its feet in its frame's shape, so the frame keeps its 15 t and its centre of mass whatever the legs do and a leg run into the ground lifts the frame as the physics pushes the foot out; worked by hand rams the step script, `jaw_crusher.luau`, asks only while the engine runs. It runs the game's level button's run on them: the `legs` toggle on, the outriggers out, each leg down until its pad bears (`Body:bears`) or it reaches its travel, then each leg pushing under a low corner and giving way under a high one, the jack wound up while its foot bears, until nothing moves and the frame stands still; the toggle off, the jack down to the ground, the legs up and the outriggers in. Every leg moves a step a tick at its ram's rate, as the game's, and the run's state, a `[[value]] level`, is what a save, a load and a player taking it over go on from. Each pad turns toward the ground under it while it stands within 0.1 m of it, up to 15 degrees at 60 a second, as the game's. A site's own standing loose begins with `start("site")`, which latches the toggle (`machine.latch`) and stands the crusher on its legs with its engine off until it stands level, as the game's does; one delivered, respawned or called begins `"stood"` or `"new"`, on its tyres with its legs up. A load starts its shaft from rest and a player taking it over goes on from the shaft's share, as the game's.
- A drawbar jack, `[tow_eye] jack`, wound to the ground wherever it is set down, its crank a panel `reach_up` 2.0 m, the game's crank's.
- A conveyor, `[[belt]] main`, its loop the rig file's `[loop.main]`, which the step script spins up with the engine and down again without it, as it does the intake and the jaw: the script's share is all that runs them.
- A hopper, `[[container]] hopper`, with its own funnel's figures and a `mouth` in its floor that drains the load into the jaw's chamber, and an `[[intake]]` there that takes the loose material and lays it crushed on the belt. Across the mouth lies the game's plate, a box of the frame that `passes` the loose rocks and, where the crusher is simulated, the loose material, and that a player can stand on (`walk`), so a boulder too big for the jaw bridges it, a log rests on it and another player's game shows that player's material resting on it as the game's crusher does. A rock landing in the hopper is heard on its steel (`[[shaker]] metal`), the frame is nothing a thumb grips (`gripped = false`), its engine floods in deep water at the game's box (`[[engine]] flood`), and an order past the site's load slots says "no room for another hopper".
- A shaker, `[[shaker]] shake`, over the hopper and down into the jaw's chamber (`also`), that makes the rocks in it jump about, which the step script runs at the shaft's share and boosts by `tune.hop_starved` once the jaw has had rocks in it and taken and broken none for `tune.starved_s` (`Shaker:run`, `Jaw:took`, `Jaw:broke`), so a rock resting on others still comes down; a rock jaw, `[[jaw]] rock`, that takes a rock body at the mouth whole or breaks one too big, and chews it onto the belt, the rock drawn shoved by the swing jaw as the render script rocks it (`draw.swing`); and boards that walk rocks down to it, plates that `carries` at the share the step script sets (`Body:carry`).
- A `[[value]]`, `shaft`, the eccentric shaft's share of its full run, which the step script spins up and down with the engine; an engine whose revs follow it (`[[engine]] revs`), and two `[[loop_voice]]` recordings, the crushing and a rock in the jaw, that the render script, `jaw_crusher_render.luau`, plays by it, while it rocks the swing jaw, turns the flywheels and shakes the hopper (`Part:spin`, `Value:get`).

| File | What it is |
|---|---|
| `mod.toml` | The manifest: the mod's id, name and its one item, `jaw_crusher`. |
| `jaw_crusher.toml` | The item file: fourteen bodies (the frame, its 24 boxes the game's with the plate across the mouth, and posed on it the jack's foot, four outriggers, four legs and four pads), their nine posed sliders and four posed gimbals, the three controls with their prompts and three panels, the shaft's, the jack's and the level button's run's values, the engine, twenty-one hand rams, the belt, the hopper container and its mouth, the jaw's intake, the hopper's shaker, the rock jaw, the tow eye, four tyres on two axles and a bogie, three recovery points, the model and its colours, the exhaust, the engine's voice and the two loops. |
| `jaw_crusher.luau` | The step script: the site's placed run and whether the jack's foot bears, which its crank's prompt reads, begun in `start(how)`; the shaft, the belt, the intake, the shaker, the jaw and the boards spun up with the engine as the tick before left it, the shaker's kick boosted while the jaw starves, the level button's run of the legs, the pads and the jack. |
| `jaw_crusher_render.luau` | The render script: the swing jaw, the flywheels and the hopper's shake, the engine's heard load and the two loops, the level button pressed in and the outriggers' rams' middle stages slid half as far as their outriggers. |
| `wheeled_crusher.mesh` | The packed model. |
| `wheeled_crusher.coarse` | The model's far copy. |
| `wheeled_crusher.walk.toml` | The walk surface, its hulls all on the frame. |
| `jaw_crusher_rig.toml` | The rig file: the game's crusher rig with the belt's loop, then the four tyres at their hubs. |
| `engine_medium_loader_1.wav`, `engine_crusher_1.wav` | The engine's two loops. |
| `rock_crush_start.wav` | The engine's start. |
| `rock_crushing.wav`, `rock_crushing_active.wav` | The crushing loop and the rock in the jaw. |

Getting it into play: order it at the forward station's TRAILERS and tow it on any pin, or start one on a site with an `[[attachment]]` row of `kind = "jaw_crusher"`. A site's own stands itself on its legs from the start. Set one down, walk to the control box and press Use to start the crusher, then once its engine runs step to the level button a metre toward the drawbar and press Use to level it on its legs; tip or pour material into the hopper and it comes off the belt's head crushed. A save keeps it, its legs' and jack's positions and its switches, and in a session every player works its panels as they do the game's crusher's.

## drum_roller

`examples/drum_roller` is the game's single-drum vibratory roller, at the station as "Drum roller": a drum in front, two tyres behind, steered in the middle, that packs the ground it rolls over. It is the one machine of the game among the examples that stands on the running gear's rows, `[[wheel]]` and the drivetrain, and it shows what the others do not:

- A drum of two halves: two `[[wheel]]` rows side by side with `drum = { berm, beside }`, each naming the other, so the drum leans across the ground on its two struts, the ground under the seam is pressed once and one smooth band is laid across both. The rig file's `[[road_wheel]] wheels = [0, 1]` draws the model's one drum over the two, and the tyres that follow in its lane print nothing (`tread = "none"`).
- Vibration: an `[[exciter]]` in both halves whose `run` is a `[[value]]`, `vibrating`, that the step script flips on the Vibration press and switches off with the engine. The value is what a save, a load and another player's game read, so the drum packs, sounds and lights the cab alike everywhere. The Vibration control `shows` the same value, which gives it the seat card's VIBRATION line, lit while the drum vibrates and pressing the control on a click.
- A hydrostatic drive written in the step script. The rows are plain: a `[[motor]]` of one flat torque, two locked `[[diff]]` rows on its shaft, one to the drum's halves and one to the tyres, so all four wheels turn as one, and two `[[brake]]` rows on them. The script meters them through `[[value]]` rows, the game's roller's law: `drive`, the motor's `throttle`, is the lever's share of the push, whole until it takes the engine's power, falling with the speed past that, swelling over half a second as the lever goes down and fading out at the speed range's own speed; `hold`, the second brake's `ask`, is the engine's drag where the wheels turn faster than the lever's share of that speed, the harder the lower the range, and three tenths of the brake while the roller stands with the lever centred; `slowing` is that or the pedal's brake, the larger, which a trailer on the pin is braked with. Change the law there to make a drive of your own.
- Pedals on such a drive: the `[[seat]]`'s `pedals` name the Drive and the Brake control, so the lever pushed against the roll brakes and the player's Direction selector works, though the motor reads the script's value and not the lever.
- An engine whose revs are not its wheels': `[[engine]] revs` beside a `[[motor]]`, a third value, `revs`, which the script sets to rated while the roller works and to idle while it stands.
- A recording that runs into a loop: the `[[loop_voice]]` `compacting` has a `start`, the exciter spinning up, which plays as the render script's share rises from 0 and crossfades into the loop.
- A shake that is only drawn: while the value reads on, the render script swings the drum 12 mm, its frame 5 and the rear frame with its cab and driver 1.5 by `Body:nudge`, up one tick and down the next by a random share, coming up with the exciter and dying away after it. The law and its figures are the script's and `[tune]`'s.
- A driver who presses the button: the right hand's `press` in `[[driver]]` and `Part:press`, by which the render script brings the thumb down on the drive lever's button each time the vibration goes on or off.
- A part of the model shown only at times: the cab script lights the screen's vibration symbol with `Part:show` while the value reads on, as it presses the rocker with `Part:turn`.
- A steer on an articulation that rolls free to its stop with no spring, as a roller's pendulum joint lets the drum follow the ground.

| File | What it is |
|---|---|
| `mod.toml` | The manifest: the mod's id, name and its one item. |
| `drum_roller.toml` | The item file: two bodies (the rear frame and the drum frame), the articulation and its steer, four wheels, two of them the drum's halves, the exciter, five values, the engine, the motor, two locked diffs, two brakes, the seat and seven controls with the speed range, the pin hitch, five recovery points, the model and its colours, four lamps, the exhaust, the driver, and six voice rows. |
| `drum_roller.luau` | The step script: the vibration's switch, the hydrostatic drive's push and hold, and the engine's revs. |
| `drum_roller_render.luau` | The render script: the vibration's voice, the asphalt's loop over it while either half of the drum is on paving, how hard the engine is heard to work, the drawn shake and the driver's thumb. |
| `drum_roller_cab.luau` | The cab script: the steering wheel, the drive lever, the vibration's rocker and the screen's symbol. |
| `compactor.mesh` | The packed model. |
| `compactor.coarse` | The model's far copy. |
| `drum_roller_rig.toml` | The rig file: the drum over its two halves, the two tyres and the steering cylinders. |
| 8 `.wav` files | The engine's two loops and start, the exciter's start, the compacting loop and the asphalt's, the tyres on gravel and the horn. |

It has no walk surface, so a player on foot meets its boxes. Getting it into play: order it at the forward station, or start one on a site with an `[[attachment]]` row of `kind = "drum_roller"`, which stands it by its origin, the ground under its steering pin.

## semi_trailer

`examples/semi_trailer` is two machines of its own, not the game's, written for this guide with no model, so each body is drawn as its boxes and the tyres as the game's own wheels: a cab-over tractor unit, at the station as "Tractor unit", and a tandem-axle tipping semi-trailer, at the station among the trailers as "Tipping semi-trailer". The tractor's seat, engine, controls and road drive are the flatbed truck's rows, its drive given a diesel's torque and four gears for a laden trailer behind it; the semi-trailer is built as the three-axle tipper is, its eye high on its nose. It shows what the other seven do not:

- A fifth wheel: the tractor's `[[hitch]]` is a pin on a plate over the frame's tail, 0.25 m ahead of the rear axle and 1.19 m over the ground, and its step script, `semi_tractor.luau`, reads the load the coupled trailer's eye leaves on the pin, `machine.pin_load()`, and rates both axle lines' springs with it at the pin, `machine.rate(kg, pin)`, every tick. With 15 t in the box that is some 5.6 t, and the tractor's rear stands within a few millimetres of its height alone, where on springs rated for the tractor alone it would sag some 10 cm.
- A semi-trailer's eye: `[tow_eye]` under the rails' front, 6.5 m ahead of the tandem's middle, at the fifth wheel's height, and `yaw_max_deg = 120`, so the trailer turns past a right angle on the pin and the tractor can turn under it. Only the pin's own body is kept from colliding with a coupled trailer, and the tractor is one body, so nothing of the two meets: the cab stands 2.65 m ahead of the pin and the box is 2.5 m wide, which leaves the box's side some 0.44 m behind the cab's corner at the stop. A longer cab or a wider box would need a smaller `yaw_max_deg`.
- `like = "wheeled_crusher"`: the fifth wheel stands at about the height of the articulated hauler's and the large loader's pins, the pins the game's wheeled crusher couples to, so the station fits the semi-trailer where it fits the crusher, and the tractor's `takes` names the crusher and the screener.
- A landing leg worked from the carrier's seat, as the three-axle tipper's support leg is, and raised by the step script once coupled.

| File | What it is |
|---|---|
| `mod.toml` | The manifest: the mod's id, name and its two items, the tractor unit and the semi-trailer. |
| `semi_tractor.toml` | The tractor's file: one body (the frame, the engine, the cab and the fifth wheel's plate as four boxes), four wheels on two axles on struts, the engine and the road drive, the seat and five controls, the fifth wheel, three recovery points and the engine's voice with no recordings. |
| `semi_tractor.luau` | The tractor's step script: both axle lines rated with the load on the fifth wheel. |
| `semi_trailer.toml` | The semi-trailer's file: four bodies (frame, bed, tailgate, the leg's foot, a posed part of the frame), the tip and tailgate hinges and the leg's posed slider, the tip ram and the leg's asked ram on the outlets, the leg's control, the box container and its gate, the tow eye, four tyres on two axles, three recovery points. |
| `semi_trailer.luau` | Its step script: the landing leg raised once coupled. |

Getting it into play: order both at the forward station, the tractor among the vehicles and the semi-trailer among the trailers, back the tractor's fifth wheel under the trailer's nose and press Hitch. The trailer is delivered standing on its landing leg with its nose at the fifth wheel's height, and the leg rises once the tractor's engine runs. Its box tips on Rear hydraulics as a tipping trailer's does. A site starts the pair with an `[[attachment]]` row of `kind = "semi_tractor"` whose `trailer = "semi_trailer"`.

## running_gear

`examples/running_gear` is three machines of its own, not the game's, written for this guide with no model, so each body is drawn as its boxes and each wheel as the game's own: the worked examples of the running gear's rows, `[[wheel]]`, `[[frame]]`, `[[track]]` and the drivetrain (see "Two kinds of running gear"). Each is at the station among the vehicles.

- "Half-track", `half_track.toml`: a 9 t hull on two steered axles of tyres, each tyre on a strut under a kingpin frame, the first axle turning its inner tyre 30 degrees and its outer 26, the second 16, and a track each side behind them over a raised drive sprocket, four road wheels and a raised idler. One motor drives a box of four that shifts itself, its shaft feeding the tracks' diff, which the Track lock toggle locks, and, through a clutch the Front drive toggle engages, the two front axles' diffs, geared so a tyre runs at the track's speed; one service brake holds all six.
- "Quad-track", `quad_track.toml`: an articulated carrier of two bodies on an articulation the Steer control turns, as the articulated hauler's hitch, each half on two track pods, each pod a free frame pitching over its middle road wheel with a track of a raised sprocket, three road wheels and a raised idler. One motor and a box that shifts itself drive a front and a rear diff, each locked by its own toggle, Front lock and Rear lock.
- "Bogie carrier", `bogie_carrier.toml`: a 6 t tracked carrier whose two front tracks stand on one bogie, a frame turning about the hull's upright as the Steer control asks, and whose two rear tracks are fixed to the hull. A box that shifts itself drives the rear tracks' diff and, through a clutch the Front drive toggle engages, the front tracks'.

| File | What it is |
|---|---|
| `mod.toml` | The manifest: the mod's id, name and its three items. |
| `half_track.toml` | The half-track's file: one body, four kingpin frames, four tyres and twelve track wheels, two tracks, the seat, five controls, the engine, the drivetrain, two recovery points and the engine's voice with no recordings. |
| `quad_track.toml` | The quad-track's file: two bodies on an articulation and its steer, four pod frames, twenty track wheels, four tracks, the seat, five controls, the engine and the drivetrain. |
| `bogie_carrier.toml` | The bogie carrier's file: one body, the bogie's frame, eighteen track wheels, four tracks, the seat, four controls, the engine and the drivetrain. |

Getting it into play: order any of the three at the forward station. A site starts one with an `[[attachment]]` row of `kind = "half_track"`, `"quad_track"` or `"bogie_carrier"`.

A good way to start a mod of your own is to copy an example's folder, give it a new mod id and item id, and change it a row at a time, starting the game after each change to read the Mods page.
