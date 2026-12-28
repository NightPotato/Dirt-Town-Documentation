# Dirt Town mods

A mod adds machines to Dirt Town. A mod's machine is built from a few rigid bodies on joints, and every other thing it has, its engine, hydraulic pump and rams, tracks or wheels and their drive, steering, seat and controls, grade hold, bed, hitch, winch, model, lamps and sounds, is one row of its file that adds that part. Rows pass values to each other by name, and the machine's own behaviour, what makes it this machine and not another, is up to three small Luau scripts. This zip holds ten examples, eight of them the game's own crawler dozer, articulated hauler, pickup truck, large wheel loader, excavator, tipping trailer, wheeled crusher and single-drum roller written as mods and two of machines of their own, a tractor unit with its semi-trailer and three machines on the running gear's rows, and three tools for a mod of your own: `tools/mod_build.py`, which packs a 3D model, `tools/mod_coarse.py`, which makes the packed model's far copy, and `tools/mod_walk.py`, which fits to it the walk surface a player on foot stands on. This guide covers playing with mods first, then the examples, then making one.

## Playing with mods

### Where the mods folder is

Dirt Town reads your own mods from one folder, `mods`, inside its data folder, beside your saves. The game makes the folder, empty, the first time it starts. For the Steam game it is:

- Windows: `%APPDATA%\Dirt Town\<your Steam account number>\mods`
- macOS: `~/Library/Application Support/Dirt Town/<your Steam account number>/mods`

The demo's folder is `Dirt Town Demo` in place of `Dirt Town`. You do not have to work any of this out: press MODS at the bottom left of the main menu, beside SETTINGS, and the page shows the folder's exact path under FOLDER.

### Installing a mod

1. Copy a mod's folder, the folder that holds its `mod.toml`, into the mods folder. To try an example, copy `examples/crawler_dozer`, `examples/articulated_hauler`, `examples/flatbed_truck`, `examples/wheel_loader`, `examples/crawler_excavator`, `examples/tipping_trailer`, `examples/wheeled_crusher`, `examples/drum_roller`, `examples/semi_trailer` or `examples/running_gear` from this zip, so that you have `mods/crawler_dozer/mod.toml`.
2. Press MODS on the main menu, then RELOAD. The game reads the mods folder when it starts and again at each RELOAD, so a mod copied in or changed while the game runs is read at the next RELOAD; leave a site for the main menu first.
3. Each mod is listed under FOUND as loaded, with its size and its machines under it, as inactive, with the line saying why it is not used, or as refused, with one line saying why. The box at the right of a loaded mod switches it off: it stays listed as off, its machines leave the station and a save's machines of it are kept for when it is back on, as for a mod that is not installed. The game remembers what you switched off. An inactive mod has nothing wrong with it and has no switch: it "needs a newer game: made for build N, this game is build M", a preview made for a game newer than yours, which loads once your game is updated, or it is one of two subscribed Workshop items of one mod id, "replaced by version N, Workshop item M" where the other has a higher `version` and "the same version N as Workshop item M" where both have the same.

Each mod sits in a folder of its own directly inside the mods folder. A folder without a `mod.toml` is ignored. A mod with anything wrong in it is refused whole, none of its machines loaded, and the game goes on without it. A mod's files, the ones the game reads, may hold 256 MB together.

### From the Steam Workshop

Mods are on the Steam Workshop beside the sites. Press BROWSE WORKSHOP on the Mods page, or open Dirt Town's Workshop in Steam, and subscribe to a mod: Steam downloads it, and the next time you are at the main menu it is on the Mods page under FOUND, marked "from the Workshop" with a key to its page, and its machines are at the station. You do not copy anything into the mods folder. When its author updates it, Steam downloads the update and the game takes it at the main menu; a save's machines of a mod that changed stand where they were saved, at rest. Unsubscribe in Steam to remove it: a running game notices at the main menu, when you come back to it or press RELOAD on the Mods page, at the latest when it next starts. A Workshop item that is too large or has too many files is listed as refused with the reason.

If a mod in your own mods folder has the same id as a subscribed one, yours is used, whatever the versions, and the Workshop copy is listed as refused, saying so. If you subscribe to two Workshop items of one mod id, an author's stable item and its preview, the higher `version` your game can read is used and the other is listed as inactive; if the one used is refused, unsubscribe from it to use the other.

### Getting the machines

A mod's machines are at the forward station like the game's own: every player owns every loaded mod's machines without finding or buying them, and a vehicle's delivery and its recovery from the field cost what the game's own vehicles' do, an attachment being free. A machine with a seat is listed as a vehicle. A machine with `[hooks]` is listed as an attachment: ordered alone it is delivered beside the station, and it goes on every machine with a bracket, the game's large wheel loader and every mod machine with a `[bracket]`, which may be ordered wearing it or have it put on at the station, and it is sent back as the game's attachments are. A machine with `[tow_eye]` is listed as a trailer: ordered, it is delivered beside the station standing on its tyres, at what the game's trailers' delivery costs, and it is hitched by backing a pin up to its eye, the game's machines' and every mod machine's with a `[[hitch]]`, and sent back as the game's trailers are. Any other machine without a seat is not offered at the station, and the Mods page lists it as "not at the station".

### Multiplayer

A session plays with the host's mods, file for file. Each loaded mod's line on the Mods page shows its id, its version and a content code, eight hex digits worked out from the files the game reads. When a player joins with mods that differ from the host's, a page lists the host's mods with their sizes and which the player already has, and asks before anything is downloaded. On "download and join" the game gets the rest, a mod published on the Workshop from the Workshop where its latest version is the host's and from the host otherwise, checks each mod as it checks one in your `mods` folder, and plays with exactly the host's set: a mod of yours the host does not have is off for that game, and a mod you got from the host is used in that game only. It is kept under the game's data folder for that game alone and downloaded again the next time you join, and it is never added to your own mods, which are back as they were when you leave.

Hosting a game is how you let friends try a mod you have not published: they get it from you when they join.

### Saves

A save that holds a mod's machine still loads if you remove the mod: that machine is left out, the game tells you so once, and the save keeps its record. When the mod is back, the machine comes back where it was saved. A save keeps, and every other player's game is sent, where the machine's first body stands, every joint axis's position, each articulation's two turns, each bogie's two beams, an oscillating axle's roll, a road drive's front wheels' steer, each `[[value]]`, each moving `[[frame]]`'s place, the panels' latched toggles, the engine, the seat's revs and speed, the parking brake, the tailgate and what is on its hitch, so a machine saved steered, tipped and laden comes back so, and another player sees it so. If a mod's machine changed the number of its bodies, its joints' names, kinds or bodies, its articulations, bogies, oscillating axle, road drive, belts, values or frames, or whether it has a seat, tracks, a hitch, a tailgate, a bracket, a coupler or a tow eye since the save, it stands where it was saved with every joint at its rest position.

### What a mod can do

Mods are other people's files, so the game treats them carefully. A mod's files are data the game checks key by key, and its scripts run in a sandbox: a script can read its own machine, ask its own rams, set its own joints, turn its own model's parts and tell its own sounds how hard the machine works. It cannot open files, reach the network, read a clock, change the ground, or reach other machines or players. A script that errors, or uses more than its share of time or memory, is stopped for good with one line in the game's log, and its machine goes on without it.

The game's log is a file under the `log` folder beside the `mods` folder.

## Sharing a mod

1. Test it alone: put its folder in your mods folder and press RELOAD on the Mods page after each change. A refusal says which file and key.
2. Test it with friends: host a game. Everyone who joins gets your mod from you, for that session, without publishing anything.
3. Publish it: with Steam running, the Mods page shows a PUBLISH key under each loaded mod of your own folder. The first time, the game asks whether the mod is one you made: publish only your own work, since a copy of another author's mod is removed from the Workshop. It then uploads exactly the files the game reads, nothing else of the folder; the item's title is the mod's `name`, its thumbnail is the game's own picture of the first item, taken as you publish on plain sand from the same three-quarter front view for every mod (see "Pictures"), and Steam's page for it opens so you can write its description, add pictures and set who can see it. You may have to accept the Steam Workshop agreement on that page first.
4. Update it: raise `version` in `mod.toml` and press UPDATE WORKSHOP. An update is refused, with a line beside the key, if nothing changed since the last publish or if `version` is not higher than the last one published. Steam shows "Version N" as the update's change note.

5. Try it on a preview, when a change uses something only a newer game reads, such as a key a staging build added: press PUBLISH PREVIEW, from the game build you made the change for. The first time, the game asks as it does for a first publish. A preview is a second Workshop item of the same mod, titled "NAME (preview)", which stays beside your mod's own item: the game uploads the same files as for a publish, except that the uploaded `mod.toml` starts with `needs_build = N`, N being your game's build; your folder is not changed. Players on an older build who subscribe to it see it inactive, "needs a newer game", and keep using your mod's own item. Players subscribe to both items, and each game uses the highest `version` it can read, so raise `version` for the preview above your mod's own item's; a preview whose `version` is not is refused. Update the preview with UPDATE PREVIEW: the same rules as for an update apply, judged against the last preview. When the change is ready for every player, raise `version` again and press UPDATE WORKSHOP, so the mod's own item passes the preview; keep the preview item for the next round. Do not write `needs_build` in your own `mod.toml`: a preview of a mod that has it is refused.

If you play on a Steam beta branch, such as a staging build, an UPDATE WORKSHOP asks first, and a first PUBLISH says so too: your mod's own item reaches every player, those on the default branch as well, and their game refuses a mod that uses what only your build reads. PUBLISH PREVIEW is the way to send such a change to players of your build alone.

Publishing writes a small file, `workshop.toml`, into your mod's folder, naming the item and what you last sent. Keep it with the folder: it is how the game knows to update that item rather than make a new one. It is not part of the mod and is never uploaded; no item, rig or walk file may be named `workshop.toml`. It names the preview item too, once you have published one. If you delete an item on Steam, the next press of its key says the item is gone and forgets it, and the press after publishes a new item; the other item is kept. There is no switch for one of the two items on the Mods page: the switch is by mod id, so it switches both. A mod that exists only as a preview is inactive on every older build.

A mod item is tagged "Vehicle mod" and "Mod format 2" (a site is tagged "Map"), which is how players find mods on the Workshop. A published item also carries its mod's id. Before a first publish the game asks the Workshop whether another Steam account's item already has that id, and if one does, refuses with a line beside the key and opens that item's page: if the item is a copy of your mod, report it there and in the Dirt Town Discord, and publish again once it is gone; if it is another author's own mod, choose another id. An item published before this check takes the id at its next update, so update yours once: raise `version` in `mod.toml`, which is change enough, and press UPDATE WORKSHOP. Only a public item holds its id. The game does not check your items' ids: if another author's mod uses the same item id, a player subscribed to both gets one of them and the other refused, so choose ids that are your own.

## The examples

Eight of the zip's ten examples are machines of the game written as mods, their figures those of the machines you drive in the game, each with the game's own model and recordings, the roller's drive its law written in a script of its own (see "drum_roller"), and `examples/tipping_trailer` holds one machine of its own beside the game's, a three-axle tipper drawn as its boxes. The ninth, `examples/semi_trailer`, is two machines of its own drawn the same way, a tractor unit and the tipping semi-trailer it carries on its fifth wheel, and the tenth, `examples/running_gear`, three machines of its own on the running gear's rows. Copy any of them into your mods folder and it is at the station beside the game's own. Between them every row kind in this guide is used, and their files are commented row by row. Read them beside this guide, and start a mod of your own from the one nearer to it.

### crawler_dozer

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

### articulated_hauler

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

### flatbed_truck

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

### wheel_loader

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

### crawler_excavator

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

### tipping_trailer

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

### wheeled_crusher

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

### drum_roller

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

### semi_trailer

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

### running_gear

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

## Making a mod

### The folder

A mod is a folder: a `mod.toml`, the manifest, and the files it names, all directly in the folder, plain files with no links and no subfolders. The game reads only the manifest, the item files it names and the files those name: scripts, packed models, far copies, walk surfaces, rig files and WAVs. Anything else in the folder, such as a generator script, a `.glb`, a readme or a `.jpg`, is ignored: it does not change the mod's content code, is not uploaded and is not sent to anyone (see "Pictures").

Every file is TOML (https://toml.io) or the format its section below says. Nothing in a mod has a default you cannot see: a key the format does not know is refused by name, so a misspelt key never goes unnoticed, and a required key that is missing is refused. Numbers outside their range are refused, never clamped.

| File | At most |
|---|---|
| `mod.toml` | 64 KB |
| an item file | 256 KB |
| a script | 64 KB |
| a packed model, `.mesh` | 16 MB |
| a far copy, `.coarse` | 8 MB |
| a walk surface | 1 MB |
| a rig file | 1 MB |
| a WAV | 4 MB |

### Ids and names

A mod's id and each item's id are 1 to 32 characters of `a`-`z`, `0`-`9` and `_`, starting with a letter, and not ending in `_` followed by digits (the game names a second machine of a kind `kind_2`). A save keeps a machine under its item's id and its mod's id, so change neither once players have saves: to a save, an item whose id or whose mod's id has changed is a mod that is not loaded, its machine left out with "Left out, its mod is not loaded" and its record kept for a later save, as under [Saves](#saves). There is no alias that maps an old id to a new one. An item's id may not be one of the game's own machines or attachment words, such as `dozer`, `bucket` or `none`, nor an item of another loaded mod. Mods are read in their folders' name order, and of two mods of one id the one read first is loaded and the other refused, "mod id ... is taken". Two subscribed Workshop items of one mod id are the exception: the game picks one by their `mod.toml` files before it reads either, the one with the higher `version`, or where the versions are equal the one with the lower `needs_build`, a stable item before its preview, else the one read first, and the other is inactive, "replaced by version N, Workshop item M" or "the same version N as Workshop item M". The other is never read, so if the one picked is refused, as when it requires a mod you do not have, nothing of that mod loads: unsubscribe from the refused item, usually the preview, and press RELOAD to use the other. So an author can keep two Workshop items of one mod, a stable one and a preview with a higher `version`, and a player subscribed to both plays the preview where their game reads it and the stable one where it does not. A Workshop copy never replaces a mod of the same id in your own mods folder: it is refused, as under [From the Steam Workshop](#from-the-steam-workshop). A game loads at most 256 mods: beyond that, those last by mod id are refused.

The names of bodies, joints, gimbal axes and unit rows inside an item follow the same rule. Bodies have names of their own, joints have names of their own, and every unit row (`[[ram]]`, `[[steer]]`, `[[roll_spring]]`, `[[track_pair]]`, `[[wheel]]`, `[[frame]]`, `[[track]]`, `[[motor]]`, `[[gear]]`, `[[diff]]`, `[[clutch]]`, `[[brake]]`, `[[exciter]]`, `[[seat]]`, `[[control]]`, `[[filter]]`, `[[engine]]`, `[[pump]]`, `[[hydrostatic_drive]]`, `[[wheel_drive]]`, `[[road_drive]]`, `[[grade_hold]]`, `[[hitch]]`, `[[container]]`, `[[tailgate]]`, `[[intake]]`, `[[shaker]]`, `[[jaw]]`, `[[value]]`) has a name no other unit row of the item has.

### mod.toml

```toml
format = 2
id = "crawler_dozer"
name = "Crawler dozer"
author = "Dirt Town"
version = 1

[[item]]
id = "crawler_dozer"
file = "crawler_dozer.toml"
```

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `format` | whole number, must be 2 | required | The mod format the files were written for. This game reads format 2. A mod of format 1, the first format, is refused with a line saying so; any other number is refused too. |
| `id` | id | required | The mod's id. |
| `name` | text, 1 to 64 bytes | required | What a player reads on the Mods page. |
| `author` | text, up to 64 bytes | empty | Optional. |
| `version` | whole number, 0 to 2147483647 | 1 | The mod's own version, shown on the Mods page. Raise it to update your Workshop item. Of two subscribed Workshop items of one id, the higher version is loaded (see [Ids and names](#ids-and-names)). |
| `needs_build` | whole number, 1 to 99999999999 | none | The oldest game build that can read the mod. Leave it out: the game writes it when you publish a preview. A game whose build is lower leaves the mod inactive, "needs a newer game: made for build N, this game is build M", without reading the rest of it, so a preview may use keys an older game does not know. |
| `[[item]]` | 1 to 32 tables | required | One machine each: `id`, the item's id, and `file`, the item file's plain name ending in `.toml`. |
| `[[requires]]` | 0 to 16 tables | none | The mods this one needs, each a table of its own: `id`, another mod's id (not this mod's own, and not twice), and `min_version`, a whole number from 1, default 1, the lowest `version` of that mod that will do. |

A mod whose `[[requires]]` no loaded mod meets, the mod missing, refused, switched off on the Mods page or of a lower `version`, is refused with a line naming what is missing, and so is a mod that requires it in turn. The order of the folders never matters. The Mods page lists a loaded mod's requirements under its id. A mod with requirements can be published only once each mod it requires is on the Workshop, published by you or subscribed to, since a player who subscribes could get no other; the published item then lists them as its required items on its Steam page. A publish that is not a preview is refused while a mod it requires is loaded from its author's preview item, "the mod '...' is loaded from its preview", since players on an older game could not use that preview; a preview may require one.

```toml
[[requires]]
id = "crawler_dozer"
min_version = 2
```

What is not there, and why: a mod cannot read, change or replace another mod's files or items, so there is no load order to set, and no optional mods or conflicts to declare. The one clash two mods can have, an id or an item id taken, is already refused, except that of two subscribed Workshop items of one id the higher version is loaded. A requirement you take out of `mod.toml` stays on the Workshop item's list of required items until you remove it on the item's page.

### The item file

An item file describes one machine. It starts from the base, its bodies and the joints between them, which is all the physics engine sees. Every other part of the machine is a row that adds a unit to that base: a ram on a joint, a pair of tracks under a body or wheels on its axles, an engine, a seat. Nothing in the file says what kind of machine it is.

Units are metres, kilograms, seconds, newtons and newton metres; angles are degrees. The axes are the item's own: +x is the machine's left, +y is up and +z is forward. Everything is placed in that one frame as the machine stands at rest with every joint at 0, so every body's shapes, the joints, the seat's eye, the hitch and the recovery points share one origin. Every position is within 20 m of it. The crawler dozer's origin is the middle of its hull, 0.98 m over flat ground.

The file's top level holds one plain key, `name`, text of 1 to 64 bytes, required: the machine's name at the station and on the Mods page. Everything else is a table:

| Table | Most | Section |
|---|---|---|
| `[scripts]` | one | "Scripts" |
| `[tune]` | one, 64 entries | "Scripts" |
| `[[body]]` | 33 | "Bodies" |
| `[[joint]]` | 32 state slots: a joint axis each, two an articulation, two a `[[bogie]]`, one an oscillating `[[axle]]`, one a `[[road_drive]]`, one a `[[value]]` and one a moving `[[frame]]` | "Joints" |
| `[[plane]]` | 4 | "Planes" |
| `[[seat]]` | 1 | "The seat" |
| `[[passenger_seat]]` | 32, on a machine with a `[[seat]]` | "Passenger seats" |
| `[[engine]]` | 1 | "The engine" |
| `[[control]]` | 32 controls and 1 select | "Controls" |
| `[[panel]]` | 4, 8 controls each and 24 toggles together | "The panel" |
| `[[filter]]` | any | "The travel mix" |
| `[[value]]` | one state slot each, of the 32 `[[joint]]` counts | "Values" |
| `[[pump]]` | 1 | "The pump" |
| `[[ram]]` | one a joint axis | "Rams" |
| `[[steer]]` | one a motored articulation axis | "Steers" |
| `[[roll_spring]]` | one a free articulation axis | "Roll springs" |
| `[[track_pair]]` | 1 | "Tracks" |
| `[wheels]`, `[[axle]]`, `[[bogie]]` | one table, 16 axles of which one oscillates, 8 bogies | "Wheels" |
| `[[hydrostatic_drive]]` | 1 | "The hydrostatic drive" |
| `[[wheel_drive]]` | 1, not with a `[[hydrostatic_drive]]` | "The wheel drive" |
| `[[road_drive]]` | 1, not with a `[[hydrostatic_drive]]` or a `[[wheel_drive]]` | "The road drive" |
| `[[wheel]]` | 32, not with the rows above from `[[track_pair]]` on, nor `[tow_eye]` (see "Two kinds of running gear") | "Wheels `[[wheel]]`" |
| `[[frame]]` | one state slot a moving frame, of the 32 `[[joint]]` counts; only with `[[wheel]]` | "Frames" |
| `[[track]]` | 16, only with `[[wheel]]` | "Tracks `[[track]]`" |
| `[[motor]]`, `[[gear]]`, `[[diff]]`, `[[clutch]]`, `[[brake]]` | 64 each, only with `[[wheel]]` | "The drivetrain" |
| `[[exciter]]` | 8, only with `[[wheel]]` | "Exciters `[[exciter]]`" |
| `[[grade_hold]]` | 1 | "The grade hold" |
| `[[hitch]]` | 1 | "The hitch" |
| `[tow_eye]` | one table, on the root; never beside `[[seat]]` or `[[track_pair]]` | "The tow eye" |
| `[[container]]` | 1 | "The container" |
| `[[tailgate]]` | 1, on the container | "The tailgate" |
| `[[belt]]` | 2 | "The belt" |
| `[[intake]]` | 4 | "The intake" |
| `[[shaker]]` | 4 | "The shaker" |
| `[[jaw]]` | 1 | "The jaw" |
| `[[recovery]]`, `[rings]` | 16 points, one table | "Recovery points" |
| `[winch]` | one table | "The winch" |
| `[deck]` | one table | "The deck" |
| `[bracket]` | one table | "The bracket" |
| `[coupler]` | one table, not beside `[bracket]` or `[[hitch]]` | "The quick coupler" |
| `[hooks]` | one table; beside it only `name`, `[[body]]`, `[[joint]]`, `[[ram]]`, `[[control]]`, `[[value]]`, `[scripts]`, `[model]`, `[bucket]`, `[catch]` and `[[recovery]]` (see "What an attachment cannot be yet") | "The bracket" |
| `[s_pins]` | one table, not beside `[hooks]`; beside it what `[hooks]` allows | "The quick coupler" |
| `[bucket]` | one table, only with `[hooks]` or `[s_pins]` | "The bracket" |
| `[catch]` | one table, only with `[hooks]` or `[s_pins]` | "The quick coupler" |
| `[model]` | one | "The model" |
| `[[lamp]]`, `[wipers]`, `[exhaust]`, `[warning_light]`, `[[tell_tale]]` | 64 lamps and 64 warning lamps, one each of the others | "Lamps, wipers and exhaust" |
| `[[hose]]`, `[hose_look]` | 64 hoses, 64 m of them together, one look | "Hoses" |
| `[[key_fob]]` | 8 | "What hangs in the cab" |
| `[[driver]]` | 1 | "The driver" |
| `[[screen]]`, `[[light_bar]]` | 1 screen, 16 bars | "The grade screen and light bars" |
| `[[engine_voice]]`, `[[pump_voice]]`, `[[track_voice]]`, `[[klonk]]`, `[[horn]]`, `[[bed_voice]]`, `[[jolt_voice]]`, `[[drive_voice]]`, `[[ram_voice]]` | 1 each | "Voices" |
| `[[loop_voice]]` | 4 | "Voices" |

A table this guide does not list is refused. Rows may come in any order in the file except where a section says so: joints are read in order, and a joint's parent must be hung before it.

#### Signals

A unit row that produces values has named outputs, and another row's input names one as a signal, `"<unit>.<output>"`, such as `"blade_lift.value"` or `"drive.push"`. An input that takes a signal also takes a plain number, a constant, within that input's range. Each row's section lists its outputs, and "Signals and their order" below says when each is written in a tick.

A condition is a signal that stands or does not: `"<unit>.<output>"` stands while the signal is at 0.5 or over, and `"not <unit>.<output>"` while it is under, such as `"engine.running"` or `"not switch.value"`. A panel's controls' `needs` and `prompts` and a panel's `lead` take one. On another player's copy of the machine it reads what the copy has: a toggle's latch, the engine's `running` and `rpm`, and a `[[value]]`, as the machine's owner streams them.

```toml
[[ram]]
name = "lift_ram"
joint = "lift"
pump = "pump"
ask = "blade_lift.value"
```

### Bodies `[[body]]`

The rigid bodies, 1 to 33. The first is the root: its place and heading are the machine's, and it is no joint's child. Every other body hangs from exactly one `[[joint]]`.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | What every other row names the body by. |
| `origin` | [x, y, z] | [0, 0, 0] | Where the body's own frame stands in the item's frame at rest, its axes the item's. Every other position of the body stays in the item's frame; the origin matters to the walk surface, whose points are in the body's frame about it. Not on the first body, the root, whose frame is the item's. |
| `part` | text, 1 to 64 bytes | none | The model's part that draws this body (needs `[model]`). Without a model a body is drawn as its boxes. |
| `drawn` | `"body"` or `"joint"` | `"body"` | Where the part is drawn: where the body stands, or where the `[[joint]]` it hangs from stands it on its parent at the joint's angle, measured on the computer that runs the machine and as its owner sent it on everyone else's. A part drawn on its joint never shows the joint giving under a load or a copy's body settling, as a game loader's arm and bracket do not. Needs `part` and a hinge, slider or gimbal hanging the body. |
| `mass` | 5 to 100000 kg | required, but none on a posed part | |
| `roll_mass` | 5 to 100000 kg | the body's `mass` and every body without wheels hanging from it; on tracks the root's own `mass` | Only on a body with an `[[axle]]` or the root of a `[[track_pair]]`: the mass its wheels' or tracks' rolling resistance is reckoned on. Left out, a body on wheels rolls itself and everything without wheels of its own that hangs from it, an arm, a bucket or a bed; a loader whose arm the real machine carries on its front axle without that axle rolling it harder states its front's own mass. A container's load is added to either. On tracks the root rolls on its stated mass, or on its own mass where left out, as the game's dozer's hull does, and its load is added to either, the container's and what its bracket pins carries, as the game's excavator rolls on the whole machine and its bucket's load. |
| `center_of_mass` | [x, y, z] | the shapes' own | Where the mass acts. Left out, the volume-weighted middle of its shapes. |
| `inertia_box` | [x, y, z] half extents, each 0.01 to 20 m, or 1 to 64 boxes `{ box = [x, y, z], at = [x, y, z], rot_deg = [x, y, z] }` | none | The body's mass and inertia are those of a solid box of these half extents centred on its `origin`, or of the listed boxes together, each at its `at` in the item's frame and turned by its `rot_deg` as a shape's box is, taken about the centre of mass; the shapes then only collide. The list is the hauler's, a chassis box and a cab above and behind it; a turned box is the game's excavator's thumb, one box along its tines turned off the stick's line. Not beside `inertia`. |
| `inertia` | `"shapes"`, or [ix, iy, iz] each 0.01 to 10000000 kg m² | `"shapes"` | `"shapes"` works the inertia out from the shapes, then raises each principal moment under the body's mass times 0.2 m squared to that, a turn of at least 0.2 m radius of gyration: a thin rod's turn about its own length is otherwise near nothing, and a light body like that on a ram shakes the machine apart. A body none of whose moments is under it keeps its shapes' inertia as it is. Three numbers are the principal moments about the centre of mass along the body's axes, taken as written, as `inertia_box`'s are. |
| `friction` | 0 to 2 | 0.6 | |
| `damping` | `{ linear = 0 to 2, angular = 0 to 2 }`, each optional | 0.05 each | How fast its motion dies away on its own. |
| `sleeps` | true or false | true | Whether the physics may put it to sleep at rest. |
| `solver` | `{ velocity_steps = 1 to 255, position_steps = 1 to 255 }`, both required | the physics engine's own | Solver passes for this body's contacts and joints; more steadies a light body between heavy ones. |
| `hull` | true or false | false | The body bears on the soil as a machine's hull does: where soft ground gives way under it, it presses the ground down. Not on a body that cuts, bears or meets no ground. |
| `nose` | `{ run = 0.01 to 10 m, rise = 0.01 to 10 m }`, both required | none | A hull's chamfered nose: the bottom edge of its first shape's front (+z) end cut back `run` and up `rise`, so the hull rides up onto a bank rather than digging in, as the hauler's tractor and trailer frame do. Below. |
| `cut` | table, below | none | Makes the body a soil tool that cuts the ground it is pushed into, as the game's blades and buckets do. |
| `bears` | true or false, or `{ edge = 0.005 to 0.3 m, under_friction = 0 to 2 }`, each optional | false | Makes the body bear on the ground without cutting it, and the loose dirt does not push it, as the hauler's bed and the game's excavator's house and arm do. The table is `true` with its edge's half width (default 0.02, the game's excavator's house 0.25) and the friction its underside meets the ground at while the machine stands (default the ground's own, the game's excavator's house 0, as it hangs on its slew ring). Below. Not with `cut`. |
| `meets` | array of body names | none | Bodies written before this one that it collides with. Every other pair of the machine's own bodies passes through each other, so an excavator's thumb, which closes on what its coupler holds, is named in the `meets` of a coupler written after it, as the game's excavator's thumb meets its coupler. Not a body it shares a joint with. |
| `grip_friction` | 0 to 20 | none | The friction everything this body touches meets it at, in place of the two surfaces' own, as an excavator's thumb's tines grip a rock at 5. It grips only as hard as it presses, so an opened thumb holds nothing. It keeps the two surfaces' own against its own bodies it `meets`, the ground, a bucket, a blade, a machine's hull, any body that bears on the ground, the frame of a wheeled crusher or a screener, and another gripping body: another body with `grip_friction`, an excavator's thumb or a rock claw's jaws. |
| `gripped` | true or false | true | `false`: no thumb, rock claw or body with `grip_friction` grips it, each meeting it at the two surfaces' own friction, as the game's wheeled crusher's frame, whose hopper rim held a thumb's tine at its grip. Not on a posed part, which is its carrier's body. |
| `tool_coat` | true or false | true with `cut`, else false | The body's part, and everything hanging from it, wears the tool's dirt, what a cutting edge picks up from the ground it goes through, rather than the machine's. `true` is for a part that works the ground beside a tool without cutting itself, such as an excavator's coupler and its wedge, only on a body with a `part` and not with `cut`, whose part wears it already. `false` beside `cut` draws a cutting body as the machine is drawn, as the tipping trailer's bed and tailgate are. |
| `grains` | true or false | false | Every part of the body meets the loose dirt, gravel and snow, its nose too. Not with a shape's own `grains`. |
| `shape` | array of 1 or more shapes, below | required, but a posed part may have none | What the body collides as. At most 64 boxes a body, a profile counting one box a panel, and a body's own and its posed parts' together. |

A posed part, the child of a `posed = true` joint (below), is no rigid body of its own: its boxes are shapes of its carrier, the nearest body up its joints that hangs from no posed joint, moved with its joints. Its row has `name`, `origin`, `part`, `drawn`, `tool_coat`, `grains` and `shape` alone: `mass`, `roll_mass`, `center_of_mass`, `inertia_box`, `inertia`, `friction`, `damping`, `sleeps`, `solver`, `hull`, `nose`, `cut`, `bears`, `meets`, `grip_friction` and `gripped` are the carrier's and are refused on it, and no body `meets` it. The carrier's mass and centre of mass are its row's whatever its parts do; its inertia, where its row states none, is worked out from its one shape as it is built, its parts at their joints' starts, as the game's trailers' frame is with its jack's foot. Its shape is its own boxes, then each posed part's in the order of the `[[body]]` rows, and the boxes' `grains` count in that order. A body that cuts, one that bears where the ground meets it, the `[coupler]`'s and, on an item with a `[[tailgate]]`, the `[[container]]`'s carry no posed part.

A shape is an inline table, a box, a profile or a hopper.

A box:

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `box` | [x, y, z] half extents, each 0.01 to 20 m | required | |
| `at` | [x, y, z] | required | Its centre, in the item's frame. |
| `rot_deg` | [x, y, z], each -360 to 360 | [0, 0, 0] | A turn about x, y and z. |
| `ground` | true or false | true | Whether it meets the ground. Below. |
| `grains` | true or false | false | Loose dirt, gravel and snow rest on it and are pushed by it. Other shapes still meet the ground, machines and rocks. |
| `mouth` | true or false | false | A bucket's floor or lip plate, on a cutting body alone: where the bucket's mouth is buried, the bank standing in it holds the bucket as the game's does. The game's large bucket marks its floor and its two lip boxes. |
| `sharpness` | 0.005 to 0.3 m | the body's `cut` | On a cutting body alone, the box's own edge half width where it is not the body's: a tooth's tip, the digging bucket's 0.01. |
| `bevel` | 0.01 to 1 m | none | On a cutting body alone, with its own `sharpness`, on a box the ground meets: the run back from the box's +z end over which the ground and the grains meet it as a chisel, its two faces running in to an edge, as the game's teeth and lip plate are. Shorter than the box; such a box may be thinner than 2 cm. |
| `cut_margin` | 0.01 to 0.125 m | none | On a cutting body alone: how far past the box it also cuts a cell while the tool yields, as the game's teeth do, so the ground stands clear of them. |
| `carries` | [x, y, z] m/s, each -10 to 10 | none | A rock or a log lying on the box is carried at this velocity, in the item's frame, at the share the step script sets its body (`Body:carry`), as the game's wheeled crusher's shaking boards walk rocks down to its mouth: the physics drives what lies there toward that pace by the bodies' own friction, with no force of its own. Only on the game of the player working the machine. Needs a step script. |
| `passes` | `["rocks"]`, `["grains"]` or both | none | What goes through the box, solid to everything else, as the game's wheeled crusher's plate across its hopper's mouth: `"rocks"`, every loose rock, on every player's game; `"grains"`, the loose dirt, gravel and snow on the game of the player working the machine, the box resting them on every other player's, whose copy of the container's load is that player's. `"grains"` needs `grains = true`. |
| `radius` | 0 to 0.05 m, within the box's least half extent | 0.05, or half the least half extent where that is less | How far the physics rounds the box's edges, its convex radius. Left out, a thin plate keeps a core; the game's wheeled crusher's drawbar and stays are plain boxes rounded at 0.05. Not on a body that cuts or bears. |
| `walk` | true or false | false | The walker stands on the box: a hull of the body's walk surface beside its model's fitted one, as the game's crusher's mouth plate is. |

A profile, a curved plate built of flat panels, as a blade's face is:

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `profile` | 2 to 17 [height, depth] points, each -20 to 20 m | required | The plate's curve seen from the side, height along y and depth along z about `at`. Each segment between two points is one panel, at least 1 mm long. |
| `width` | 0.02 to 40 m | required | The plate's width along x. |
| `thickness` | 0.02 to 2 m | required | |
| `at` | [x, y, z] | [0, 0, 0] | Where the curve's points are measured from. |
| `ground`, `grains` | true or false | true, false | As a box's. |

A hopper, the hauler's bed: a floor between sloped sides under upright walls, a headboard leaning toward +z and a chute at the back rising to an open lip, built of plates as the game builds its bed. Its heights are along y and its lengths along z, in the item's frame; it stands centred across on the body's `origin`.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `hopper` | `{ ... }`, every key below required | required | |
| `floor_half_width`, `rail_half_width` | 0.05 to 10 m | | Half the floor's width and half the width between the walls; the floor is the narrower. |
| `floor_y`, `knee_y`, `rail_y` | -20 to 20 m | | The floor's height, where the sloped sides meet the walls and the walls' top, each over the one before. |
| `front_z`, `chute_z`, `lip_z` | -20 to 20 m | | The headboard's foot, where the floor meets the chute and the lip, each behind the one before. |
| `lip_rise` | 0 to 5 m | | How far the lip stands over the floor. |
| `front_lean_deg` | -45 to 45 | | The headboard's lean toward +z. |
| `thickness` | 0.04 to 1 m | | The plates' thickness. |
| `ground`, `grains` | true or false | true, false | As a box's. |

`ground`: a body that does not cut meets the ground with all its shapes or with none, so its shapes must agree; one whose every shape is `ground = false` rides above the ground's reach, as the dozer's push frame does, and still meets machines and rocks. On a cutting body a shape with `ground = false` is one the ground passes through and that cuts nothing.

`cut`:

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `sharpness` | 0.005 to 0.3 m | required | The half width of its edges: how sharp it cuts. The dozer's blade is 0.02. |
| `push` | true or false | true | Whether the loose dirt, gravel and snow push the body back. `false` is for a container's plates, which stand on a heap they tip onto, as the tipping trailer's bed and tailgate do. |
| `face` | `{ width, height, thickness, at }` | none | The plate the game books the cut on: what it has cut, its dust and its cut depth, and what the engine voice hears the blade working. `width` 0.02 to 40 m, `height` 0.02 to 20 m, `thickness` 0.01 to 2 m and `at` a point in the item's frame, all required. One body of an item has a face at most. |

A cutting body is a soil tool, built the same way as the game's: friction 0.6, the physics engine's own damping, never asleep, 40 velocity and 8 position solver steps. Its row has no `friction`, `damping`, `sleeps` or `solver`. Every box of a cutting body is at least 0.02 m in every half extent, it is not a `hull`, and it carries no tracks. A bearing body whose shapes meet the ground, `bears = true`, is built the same way and follows the same rules.

A bearing body whose every shape is `ground = false` is built as any such body, with its own `friction`, `damping`, `sleeps` and `solver` and boxes of any thickness, and the ground meets it as a bearing body once the game has it on its site, as the game's excavator's house and arm. With `under_friction` stated, its underside slides at that friction while the machine stands, and at the ground's own once the machine has rolled past 60 degrees, until it stands back under 30, as the game's excavator's house does.

`nose`: the chamfer is cut on the body's first shape, which must be a box with no `rot_deg`, `run` within its length and `rise` within its height. That box is the one the hull bears on, so every other box of the body stands at least 0.01 m over its bottom, and over the chamfer where it reaches over it.

```toml
[[body]]
name = "blade"
origin = [0.0, -0.42, 2.838]
part = "d5_blade"
mass = 1256
inertia = "shapes"
cut = { sharpness = 0.02, face = { width = 4.08, height = 1.263, thickness = 0.10, at = [0.0, -0.42, 2.838] } }
shape = [
  { profile = [[-0.46, 0.47], [-0.28, 0.31], [0.04, 0.18], [0.38, 0.17], [0.74, 0.24]], width = 4.08, thickness = 0.10, at = [0.0, -0.42, 2.838], grains = true },
]
```

### Joints `[[joint]]`

A joint lets its `child` body move against its `parent`. Write each joint after the joint its parent hangs from: a parent is the first body or the child of a joint written earlier. Every body but the first is the child of exactly one joint. A machine has at most 32 state slots, the positions its saves and other players' games carry: each hinge and slider counts one, each ram axis of a gimbal one, each articulation two, each `[[bogie]]` two, an oscillating `[[axle]]` one, a `[[road_drive]]` one, each `[[value]]` one and each moving `[[frame]]` one.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | What rams, scripts and other joints name it by. Unique among joints. |
| `kind` | `"hinge"`, `"slider"`, `"gimbal"` or `"articulation"` | required | A hinge turns about a line, a slider slides along one, a gimbal turns about up to four axes at one point, an articulation about two axes at one point, as the hauler's hitch steers and rolls. |
| `parent`, `child` | body names | required | The child may not be the first body. |
| `at` | [x, y, z] | required | A hinge's pivot, a point on its line; a gimbal's pivot; a slider's anchor. |
| `axis` | [x, y, z], length 1 within 1% | required on a hinge or slider | The line's direction. A positive position turns the child right-handed about it (thumb along the axis), or moves it along it. |
| `min_deg`, `max_deg` | -360 to 360, at most 350 apart | required on a hinge that does not turn | The stops, `min_deg` under `max_deg`, measured from 0, the pose the file draws, which they need not hold. See below. |
| `turns` | true or false | false | On a hinge: it turns for ever, as an excavator's house on its slew ring, and has no `min_deg` or `max_deg`. See below. |
| `min`, `max` | -20 to 20 m | required on a slider | The stops, `min` <= 0 <= `max` and `min` under `max`. |
| `start_deg` | within the stops, or -180 to 180 on a hinge that turns | 0; required where the stops do not hold 0 | A hinge's rest: where a new machine is built with this joint, where a respawn and a refused or outdated save stand it, and its ram's stroke there. The file still draws every position with every joint at 0, and the stops are still measured from 0, as the large loader's arm is level forward at 0 and stands at half its lower stop. Not on a gimbal or an articulation. |
| `start` | within the stops | 0 | A slider's rest, the same. |
| `axes` | array of 1 to 4 axes on a gimbal, of 2 on an articulation, below | required on a gimbal or articulation | |
| `posed` | true or false | false | On a hinge, a slider or a gimbal: its child is a posed part of its parent's body, below. |

Without a `[[ram]]` on it, a hinge or slider swings or slides free between its stops.

A posed joint has no physics joint: it stands where its ram's stroke puts it, moving at the ram's rate and giving way to nothing, a gimbal at its rams' strokes and its set axes' values, and one without a ram stands at its start. Its child is a posed part (see Bodies), laid into its carrier's shape afresh whenever a part has moved 4 mm or turned about a degree since it was last laid, and drawn, read by scripts and sent to other players where it stands each tick. So a foot wound into the ground lifts what it is laid in as the physics pushes it out, the game's trailers' jack and its wheeled crusher's legs and pads. A joint that is not posed may not hang from a posed part, nor an articulation or a plane join one, and a posed joint is no articulation. Its ram has none of the keys that only mean something against a load (see Rams), `machine.joint_load` reads 0 on it, and `Body:bears` says whether its part stands on something. A posed part's contacts are its carrier's (`machine.contacts`, `machine.touching`).

A hinge's stops need not hold the pose the file draws: an excavator's stick folds 35 to 165 degrees under its boom, never straight on along it, and its thumb swings 0 to 180, so the file draws the arm straight out, every member continuing the one above, and states the stops as the angles the arm really reaches, with a `start_deg` between them. The game builds such a hinge, one whose stops do not hold 0 or reach past 175 degrees, about the middle of its stops, so its limits stay within a half turn either way, and every angle you read or set is still the file's: `machine.joint`, `machine.joint_range`, `Ram:command`, a save and another player's game all read 100 where the stick stands at 100. A hinge whose stops hold 0 within 175 degrees is built as before. Such a hinge cannot be a container's `tip`, which pours past 2 degrees from 0, nor the hinge a gimbal set axis `reads` on a gimbal with `hard_stops`, whose stops are summed about the drawn pose, and a bracket's `release` may not lower it more than 175 degrees below the middle of its stops.

A hinge with `turns = true` has no stops: its child turns all the way round, as long as its ram is asked, the game's excavator's slew. Its angle is read, streamed and saved within a half turn either way, so `machine.joint` reads it in -180 to 180 degrees, `machine.joint_range` reads -180 and 180, and `machine.joint_speed` takes the shorter way round across the half turn. Its ram is the `[[ram]]` row as on any hinge; its stroke, which `Ram:command` reads, is kept on the angle's side of the half turn and may stand a little past 180 there. Only a plain hinge turns: a slider, a gimbal and an articulation, and a gimbal's axes, are refused it, and so is every row whose law works between the hinge's stops: a gimbal's set axis `reads`, a ram's `float_carry` and `float_damping` (its `float_relief` stays), a container's `tip`, a bracket's `curl` and `release`, and a grade hold servo's `drives` and `slows`. A ram voice and a driver's lever on its ram read its speed the shorter way round too.

A hinge's ram with `brake` swings as the game's excavator's house: let go at speed, the ram brakes the joint at its `relief` (or `force` times `lever`) until it turns slower than about a degree a second, and from there the brake holds it where it stopped at `brake` N m, more than the ram's relief if it should hold against what pushes on the house, until the lever moves again and lets it go that tick, `machine.joint_load` reading its share of `brake` while the brake holds. Without `brake` a let-go ram is a closed column of oil: it holds the stroke where the lever left it, so a heavy house runs past that and springs back. The ram's relief hiss leaves a braked ram out, since spinning a house up at its relief is how it starts every swing. On tracks, a `brake` ram on a joint of the body the tracks stand on also tells the tracks what its swing is about to do to that body, so they hold it against the swing's push: driven straight while the house swings, the machine runs straight. `brake` needs a `pump` and a relief, and is refused on a slider, a gimbal's axis, beside `yields` or a float position, as the `[bracket]`'s `curl` and as a grade hold servo's `drives`.

A gimbal's axes are each an inline table, turned in the order written:

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | The axis's name. The joint axis it makes is named `<joint>.<axis>`, such as `blade_mount.tilt`. |
| `axis` | exactly [1, 0, 0], [0, 1, 0] or [0, 0, 1], or one of those negated | required | The joint's own x, y or z. |
| `min_deg`, `max_deg` | -175 to 175 | required on a ram axis | Its stops, `min_deg` <= 0 <= `max_deg` and `min_deg` under `max_deg`. |
| `set` | true or false | false | A set axis has no ram: it stands where the step script sets it (`Axis:set`), and on a watching game at its `reads` hinge's angle. On the gimbal a `[bracket]` hangs from, while a plow is pinned, it stands at its `reads` hinge's measured angle whatever the script sets (see "The bracket"). |
| `reads` | a hinge's name | required on a set axis | A hinge, not a gimbal axis, written before this joint. |
| `rod` | `"measured"` or `"set"` | `"measured"` | On a set axis: what the gimbal's rams read their rods against. `"measured"` takes this axis out of the joint's turn at its `reads` hinge's measured angle, `"set"` at the value the step script set it to this tick. See below. |
| `hard_stops` | true or false | false | On a ram axis: the joint itself stops the turn, as a hinge's limits do, where this axis's stops and the stops of each set axis's `reads` hinge can put it together. Only on a gimbal whose every axis is about x. See below. |
| `part` | text, 1 to 64 bytes | none | The model's part drawn in the frame this axis turns, such as the frame a tilt cylinder rides (needs `[model]`). |

The rules of a gimbal's axes: set axes come first; the ram axes follow in the order y, z, x, any left out; each of x, y and z is turned by one ram axis at most; there is at least one ram axis; every ram axis has a `[[ram]]`; and an item with a set axis has a step script.

A set axis may turn about the same direction as a ram axis, and a gimbal may hang below a hinge with a `start_deg`: a new machine, a respawn and a refused or outdated save stand each set axis at its `reads` hinge's start. So a level turn about the direction opposite the hinge's, set each tick to the hinge's ram's command (`level:set(lift:command())`), stands the child at the attitude the file draws whatever the hinge's angle, and the ram axis beside it then turns the child in the frame the hinge hangs from, as a wheel loader's bracket holds its attitude through a lift. While the step script is stopped a set axis keeps the value it last had, and the child turns with the hinge. One exception overrides the script on purpose: the set axes of the gimbal a `[bracket]` hangs from stand at their `reads` hinges' measured angles while a plow is pinned, the game's rule for its plow (see "The bracket").

A ram follows its rod, the joint's measured turn, while it is asked and, if it `yields`, always. On a gimbal the rod is read with each set axis taken out first, and `rod` says at what. The hinge's measured angle, the default, is right for rams that follow only while asked, such as a dozer blade's pitch on its lift. A ram that yields under a set axis wants `"set"`: the hinge's ram leads the hinge by the load it carries, and a yielding ram whose rod is read against the measured angle is moved by that lead every tick it presses, so a bucket worked hard against its stops creeps. With `"set"` it reads the rod against the value the step script set this tick, the hinge's ram's command in the example, as the game's large loader reads its bucket's. While the step script is stopped a set axis is taken out at the value it keeps, whatever `rod` says.

A ram axis is held at its stops by its ram alone, so a load past the ram's rating turns it past them. `hard_stops = true` gives the joint stops of its own there, as a hinge's limits: about x, from the least to the most that this axis and the set axes can turn it together, each set axis at its `reads` hinge's `min_deg` and `max_deg`. With a level turn reading the lift, those are the curl's stops less the lift's, in the arm's frame: they meet the attitude's stops exactly where a loader works at them, curled back with the arm down and dumped with the arm up, as the game's large loader's bracket stops. They read the hinge's own `min_deg` even while a `[bracket]`'s release stop lets it lower further, so an empty bracket's arm let below its stop meets the curl's end first. A gimbal that turns about y or z has none: the game's joint cannot stop a turn there that way.

An articulation turns about its two axes and is locked about the third, square to both; it does not slide. An axis whose `min_deg` and `max_deg` are both 0 is locked too, as the large loader's hitch is in roll, so its halves lean together: it has no `hz` or `damping`, and no steer or roll spring names it. Each axis is an inline table:

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | The axis's name; a steer names it `<joint>.<axis>`, such as `hitch.steer`. |
| `axis` | [x, y, z], length 1 within 1% | required | Its direction in the item's frame; the two axes square to each other. |
| `min_deg`, `max_deg` | -175 to 175 | required | Its stops, `min_deg` <= 0 <= `max_deg`, `min_deg` under `max_deg`; both 0 locks the axis. |
| `hz` | 0.1 to 100 | none | A motored axis: a motor at this frequency holds it where its `[[steer]]` asks. Without it the axis turns free between its stops. |
| `damping` | 0 to 10 | required with `hz` | The motor's damping, 1 critical. |

A motored axis has a `[[steer]]`. A free axis may have a `[[roll_spring]]`.

```toml
[[joint]]
name = "lift"
kind = "hinge"
parent = "hull"
child = "push_frame"
at = [0.0, -0.44, 0.798]
axis = [-1.0, 0.0, 0.0]
min_deg = -16
max_deg = 25

[[joint]]
name = "blade_mount"
kind = "gimbal"
parent = "push_frame"
child = "blade"
at = [0.0, -0.42, 2.838]
axes = [
  { name = "level", axis = [1.0, 0.0, 0.0], set = true, reads = "lift" },
  { name = "angle", axis = [0.0, 1.0, 0.0], min_deg = -24, max_deg = 24, part = "d5_yaw" },
  { name = "tilt", axis = [0.0, 0.0, -1.0], min_deg = -8.5, max_deg = 8.5 },
  { name = "pitch", axis = [-1.0, 0.0, 0.0], min_deg = -6, max_deg = 6 },
]
```

### Planes `[[plane]]`

An arm whose hinges all turn about one axis, an excavator's boom, stick and bucket, lies in one plane, but the physics engine holds it there only through each hinge in turn, so under a fast swing the far end of a long arm twists off that plane and wobbles, and the further out, the more. A plane holds a body in another's plane straight from it: the `child` may slide in the plane and turn about the plane's `normal`, and may not leave the plane or turn out of it. The game's excavator holds its stick and its coupler in its house's plane so: on an arm built as its arm, 100 kN pushed sideways at the bucket pin moves it 50 mm off the plane in half a second without the planes and 0.016 mm with them.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | Unique among planes. |
| `parent`, `child` | body names | required | Two different bodies; the child hangs from the parent through hinges alone. One plane a pair. |
| `at` | [x, y, z] | required | A point the plane passes through, a pin on the child, such as where it hangs. |
| `normal` | [x, y, z], not zero | required | The direction the plane stands square to, either way round. |

Every joint between the child and the parent, walked up from the child, must be a hinge whose `axis` lies along the `normal` within 0.1 degree, either way, one that turns for ever among them: those leave the child free in the plane alone, and the plane would lock anything else, a slider, a gimbal, an articulation or a hinge about another line. A machine with a plane drops what its hinges and planes have stored together when it grows past what any load of theirs needs, as the game's excavator does, since an arm held twice can wind them against each other over hours of swinging; a slider's, a gimbal's and an articulation's are not dropped.

```toml
[[plane]]
name = "stick_plane"
parent = "house"
child = "stick"
at = [0, 1.4, 6.3]
normal = [1, 0, 0]
```

### The seat `[[seat]]`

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

### Passenger seats `[[passenger_seat]]`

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

### The engine `[[engine]]`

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

### Controls `[[control]]`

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

### The panel `[[panel]]`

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

### The travel mix `[[filter]]`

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

### Values `[[value]]`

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

### The pump `[[pump]]`

The hydraulic pump on the engine, which the rams that name it draw on. One a machine. It asks nothing while its engine does not run.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | |
| `engine` | the engine's name | required | |
| `drive` | the `[[hydrostatic_drive]]`'s name | none | The rams work the tracks' pumps, as an excavator's arm does: while any of their levers is held the engine stays off idle, and their load raises its revs as the belts' push does, the larger of the two. Their load is each ram's push against its rating times its lever, summed, a lever held against the ram's stop drawing nothing. |
| `relief_load` | 0 to 10 | 0 | With `drive`: how much a ram standing at its relief valve loads the engine, per share of a full lever, a whole load at most, so the revs climb under the hiss. |
| `power` | 1 to 100000000 W | no limit | The power its rams share, as an excavator's boom, stick and bucket share its pumps: each ram draws its push times the speed its lever asks, and while their draws together pass this, the pump gives every sharing ram the same smaller share of what its lever asks, so an arm lifting the machine slows where a free one runs at its rate. A ram lowering under its own weight draws nothing. With `drive`, every ram's draw over this power is the arm's load on the engine in place of the push against the ratings. A sharing ram's `Ram:command` reads last tick's share (see `Ram:command`). |
| `swash_s` | 0 to 5 s | 0 | With `power`: how long the pump's share takes to follow what the power allows, the swash plate's time; 0 follows at once. |

Outputs: `ask`, 0 to 1, how much of its rams' flow the levers ask together; `stall`, 0 to 1, the most any of its rams stands against its relief valve with. The pump voice hears both.

### Rams `[[ram]]`

A hydraulic ram on one joint axis: a hinge, a slider or a gimbal's ram axis by `<joint>.<axis>`. One ram an axis. A ram moves its joint at up to its rate and stalls where the load reaches its relief. A ram that names a pump is worked by its `ask`, or this tick by its step script's `Ram:ask`; a ram with no pump is a closed column of oil that only holds where it stands. Two `pump` words name no `[[pump]]`. `pump = "outlets"`: the carrier whose pin holds the item's `[tow_eye]` feeds it from its rear outlets while the item is coupled, stalling at its relief, and let go or set down it holds where it stands. One such ram with no `ask`, on a hinge or a slider with stops, is the carrier's spool's, up past 0 raising it at its rate and down lowering it, as the game's tipping trailer's tip ram; a second with no `ask` is refused, since the carrier has one spool. Every other outlets ram takes an `ask`, any signal, such as a control off the item's panels that the carrier's seat works while it is coupled, or its step script's `Ram:ask`, and runs at its rate times the carrier's seat's Hydraulic speed while the carrier's engine runs, holding where it stands while it does not; it may stand on any joint a pumped ram may, as the three-axle tipper's support leg and cover in `examples/tipping_trailer` do. `pump = "hand"`: a hand works it where it stands, a screw jack or a hand pump, at its rate times its `ask` whether or not any engine runs, stalling at its relief and holding where it stands at rest; its `ask`, if it has one, is any signal, such as a control on a `[[panel]]` that a player on foot works, and its step script's `Ram:ask` works it too, at a gain of 1 where it names none. Neither takes `brake`, `rise_s`, `grip_hold_deg`, `own_flow`, `revs` or a float key, and neither is an attachment's. An attachment's rams name no pump and are fed by the pump of the carrier that pins it: each is worked by its `ask` or its step script while the carrier's engine runs, at the carrier's seat's Hydraulic speed, and holds where it stands while that engine is off or the attachment stands let go. A ram with neither `relief` nor `force` with `lever` is a hold: it stands at no relief valve, as the blade's angle ram below, its spring and its `machine.joint_load` taken at 10000000 N m, or N on a slider, and its pump's `stall` leaves it out; a stated relief always stalls, at any figure.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | What scripts name it by, `machine.ram(name)`. |
| `joint` | a hinge's or slider's name, or `<joint>.<axis>` of a gimbal's ram axis | required | Not a set axis. On a hinge that `turns`, the ram turns it all the way round. |
| `pump` | the pump's name, `"outlets"` or `"hand"` | none | What feeds it, above: `"outlets"` only on an item with `[tow_eye]`, one with no `ask` and any number with one. |
| `ask` | a signal, -1 to 1 | none | How hard the ram is asked, a share of its rate, times the seat's Hydraulic speed, an outlets ram's the carrier's, or for a hand ram its rate alone. Needs `pump`, or `[hooks]` or `[s_pins]`; on an outlets ram it makes it one of the asked ones, not the spool's. |
| `revs` | `{ rise, strain }`, each 0 to 1 | none | While the ram is raised, the share of idle to rated revs the engine's readout holds at a full lever, plus `strain` more at its relief. Needs `pump` and a `[[wheel_drive]]`. |
| `rate_deg` | 0.1 to 360 degrees a second | required on a hinge or gimbal axis | Its speed at a full ask. |
| `rate` | 0.001 to 10 m/s | required on a slider | |
| `relief` | 1 to 10000000 N m, or N on a slider | none: a hold | Where its relief valve opens and it stalls. Not with `force` and `lever`. |
| `force`, `lever` | 1 to 10000000 N, and 0.01 to 20 m | | A hinge's relief stated as the cylinder's force at a lever arm from the axis: the relief is their product. Not on a slider. A bracket's curl ram carries a plow at its `lever` (see "The bracket"). |
| `inertia` | 0.01 to 10000000 | worked out from what the joint carries | The inertia the ram's drive is damped on, kg m². |
| `load` | `{ container, reach }`, the `[[container]]`'s name and 0.01 to 20 m | none | The container's load carried in that inertia: each tick its kilograms times `reach` squared are added to it, `reach` the distance from the hinge to where the load sits, as the game's articulated hauler's bed ram carries its load. Not on a slider. |
| `hung_reach` | 0.01 to 20 m | none | What the `[bracket]` or the `[coupler]` pins carried in that inertia: each tick the attachment's kilograms and its load's times `reach` squared are added to it, `reach` the distance from the hinge to where they hang, as the game's large loader carries its bucket at the arm's length on its lift and at 0.6 m on its curl, and the game's excavator its bucket at the boom's and the stick's lengths. Needs `[bracket]` or `[coupler]`; not on a slider. |
| `float_relief` | 1 to 10000000 N m, or N on a slider | none | The relief of the valve's float position, which the step script's `Ram:float` puts it in: the ram is asked nothing and the load rests on what the tool stands on. A dozer's float: the ram holds where the tool is and gives at this relief, pressed down or lifted. Not with `float_carry`. |
| `float_carry` | 1 to 10000000 N m | none | A hinge's other float position, a wheel loader's: in it the ram's motor is let go and a constant couple of this many N m turns the child the way the hinge's angle grows, carrying that much of the arm and the tool, so the tool presses with the rest of its weight and a bump lifts it against nothing else. Not with `float_relief`; not on a slider, a gimbal's axis or a hinge that `turns`, which has no stop to carry it to. |
| `float_damping` | 0 to 10000000 N m s per radian | 0 | With `float_carry`: what meets the child while it rises in float, times its rate, so a bump does not throw the tool; it falls free. |
| `damping` | 0 to 10 | 1 | How hard the ram's give is damped, over critical on its `inertia`: 1 is critical; more steadies a light tool whose weight sits further out than `inertia` says, as the large loader's bracket at 8. |
| `yields` | true or false | false | Whether the ram gives way to a load past its relief while it is asked nothing. A ram that yields is pushed back and stays where it was pushed, as a wheel loader's lift does when the bucket is overloaded; one that does not springs back once the load is gone, its released lever a closed column of oil. |
| `brake` | 1 to 10000000 N m | none | On a hinge: the swing brake of an excavator's house. Let go, the ram brakes the joint at its relief until it stops, and the brake then holds it where it stopped at this many N m until the lever moves. See below. |
| `own_flow` | true or false | false | A ram on a circuit of its own beside its pump's `power`, as an excavator's swing and thumb: it is never slowed by the share, and its draw still loads the engine. Needs a `pump` that states `power`. |
| `rise_s` | 0 to 5 s | 0 | The spool: how long its lever, its `ask` or its step script's `Ram:ask`, takes to travel from rest to full, and back, before the rate and the seat's Hydraulic speed take it, so a lever snapped open or let go spreads the arm's start and stop, as an excavator's boom, stick and bucket do at 0.15 s. 0 follows the lever at once. While the engine is stopped the lever closes over it. Needs `pump`. |
| `grip_hold_deg` | 0 to 20 degrees | 0: none | On a hinge: the grip hold of an excavator's thumb. While its lever closes it and it has stopped against what it grips, the ram marks this many degrees past where the hinge stands; let go, it keeps closing toward that mark at up to its rate and stops there, so a rock that shifts is followed a little and a rock taken away leaves it that far on. Pushing the lever open, or closing it on nothing, ends the hold, and it waits while the engine is off. Positive is the hinge's growing angle, toward its `max_deg`, which caps the mark. Whether each ram grips is sent to the other players' games. Needs `pump`; not with `brake` or a float key, nor on a hinge that `turns`. A machine takes it on at most 24 rams. |

On a posed joint a ram is its stroke and its rate alone: it goes where it is asked and is never stopped by a load, so `relief`, `force`, `lever`, `inertia`, `load`, `hung_reach`, `float_relief`, `float_carry`, `float_damping`, `damping`, `yields`, `brake` and `grip_hold_deg` are refused on it.

```toml
[[ram]]
name = "lift_ram"
joint = "lift"
pump = "pump"
ask = "blade_lift.value"
rate_deg = 28.6478897
force = 180000
lever = 2.04
inertia = 6891.6096
float_relief = 5000

[[ram]]
name = "angle_ram"
joint = "blade_mount.angle"
pump = "pump"
ask = "blade_angle.value"
rate_deg = 28.6478897
inertia = 5226.9696
```

### Steers `[[steer]]`

The steering rams of an articulation's motored axis: they turn it under a torque cap, its target moving at a rate toward the ask's share of the stop on that side. One steer a motored axis. The rams are worked by a pump the engine turns, so the target moves only while the engine runs; otherwise the joint holds where it stands. A steer with no `engine` holds its axis at 0. A positive ask swings the parent to its left on the child, as the plus of the game's Steer row turns its hauler left, so an axis control whose `ends` are `["right", "left"]` steers as the game's.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | |
| `joint` | `<joint>.<axis>` of an articulation's motored axis | required | |
| `torque` | 1 to 100000000 N m | required | The most the rams turn the joint with; a load that needs more holds the turn back. |
| `rate_deg` | 0.1 to 360 degrees a second | required | How fast the target turns at a full stick. |
| `engine` | the engine's name | none: it holds | The engine whose running it steers on. |
| `ask` | a signal, -1 to 1 | none | How far the target goes, a share of the stop. Needs `engine`. |
| `held` | true or false | false | The seat holds the steer as the game's articulated machines do: the axis control the `ask` names is one angle the keys, the pad and the sticks turn, kept where they let go and straightened by the player's Steering return, and the item's Controls page shows the Steering return. Needs an `ask` that is an axis control's `value`. |

```toml
[[joint]]
name = "hitch"
kind = "articulation"
parent = "tractor"
child = "trailer_frame"
at = [0.0, 0.0, -1.75]
axes = [
  { name = "roll", axis = [0.0, 0.0, 1.0], min_deg = -15, max_deg = 15 },
  { name = "steer", axis = [0.0, 1.0, 0.0], min_deg = -45, max_deg = 45, hz = 4.0, damping = 1.0 },
]

[[steer]]
name = "steering"
joint = "hitch.steer"
engine = "engine"
ask = "steer.value"
held = true
torque = 250000
rate_deg = 34.3774677
```

### Roll springs `[[roll_spring]]`

A spring on an articulation's free axis that rights one body when it leans: the game's hauler's hitch, whose tractor would otherwise roll free on its bearing. It takes only while turning the joint back would right the body, from `from_deg` of the body's lean, wholly from `to_deg`, its stiffness `k` times the first axle line's standing load times half that axle's track per radian of twist, and its push capped at `max` of the same load and lever. One an axis.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | |
| `joint` | `<joint>.<axis>` of an articulation's free axis | required | |
| `body` | a body's name | required | The body it rights, whose lean starts it. |
| `axle` | an axle's name, on the first axle line | required | Whose line's standing load and half track scale it. |
| `k` | 0 to 1000 | required | |
| `from_deg`, `to_deg` | 0 to 90 degrees, `to_deg` past `from_deg` | required | The lean it starts at and the lean it is whole at. |
| `max` | 0 to 10 | required | Its cap, a share of the load times the lever. 0 leaves the axis free. |

```toml
[[roll_spring]]
name = "roll_spring"
joint = "hitch.roll"
body = "tractor"
axle = "front_axle"
k = 10.0
from_deg = 0.5
to_deg = 3
max = 0.3
```

### Two kinds of running gear

What a machine stands and drives on comes in two kinds, and an item uses one of them, never both.

- The older rows, the game's own machines' running gear as bundles: `[[track_pair]]` with its `[[hydrostatic_drive]]`, `[wheels]` with `[[axle]]` and `[[bogie]]` and a `[[wheel_drive]]` or a `[[road_drive]]`. Each bundle is one of the game's machines' undercarriages whole, the dozer's tracks, the hauler's axles and tandem, the truck's steered front axle, and its figures are the game's. Use them to build a machine like one of those: they are what the examples restating the game's machines stand on, and the towed rows, `[tow_eye]` and its axles, are among them.
- The running gear's rows: `[[wheel]]`, one ground contact each; `[[frame]]`, a turn or a slide that carries wheels, asked by a signal or free to follow the ground; `[[track]]`, a belt over a path of wheels; and the drivetrain, `[[motor]]`, `[[gear]]`, `[[diff]]`, `[[clutch]]` and `[[brake]]`, joining the engine to the wheels and tracks by named shafts; and `[[exciter]]`, which vibrates a wheel that is a roller's drum. None of them names a kind of machine, so they combine freely: steer any wheel at its kingpin, any number of axles at different angles, walking beams and pendulum axles, tracks and tyres on one machine, track pods, any number of diffs, locks, gearboxes and brakes. `examples/running_gear` is three machines built on them.

An item with a `[[wheel]]` row and any of `[wheels]`, `[[axle]]`, `[[bogie]]`, `[[track_pair]]`, `[[hydrostatic_drive]]`, `[[wheel_drive]]`, `[[road_drive]]` or `[tow_eye]` is refused, `[[wheel]] beside [[axle]]: an item stands on [[wheel]] rows or on the older rows, [wheels], [[axle]], [[bogie]], [[track_pair]], their drives and [tow_eye], not both`, and a `[[frame]]`, a `[[track]]`, an `[[exciter]]` or a drivetrain row on an item with no `[[wheel]]` is refused too. The rows every machine has, `[[body]]`, `[[joint]]` with its articulations and `[[steer]]`, the seat, the engine and the rest, stand beside either kind: `examples/running_gear`'s quad-track is two bodies on an articulation, each carrying its own track pods.

A frame has no mass and never stalls: anything that should resist, yield or be knocked aside is a `[[body]]` on a `[[joint]]`.

The sections "Tracks", "Wheels" and the three drives below are the older rows; "Wheels `[[wheel]]`" to "Running gear recipes" are the running gear's.

### Tracks `[[track_pair]]`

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

### Wheels `[wheels]`, `[[axle]]`, `[[bogie]]`

Wheels on axles, the game's own soil contact for a wheeled machine: each wheel bears on the ground, packs it, shears it and rolls. A machine rolls on its tracks or on its axles, not both. An axle is a pair of wheels across a body; a bogie is a walking beam each side over two axles of one body, which turns until its two wheels carry alike, as the hauler's tandem does. One tyre-mounted axle may oscillate, as the wheel loader's rear axle does: rigid between its tyres, it turns on a pin along the machine so both tyres stay down on rough ground. Without a `[[wheel_drive]]` the wheels have no drive or brake and roll free.

The springs are set from where the machine's weight stands between its two axle lines: each axle that is no bogie's is a line, and each bogie is one line half way between its axles. A machine on axles has exactly two lines; a towed one, with `[tow_eye]`, any number, plain axles and bogies mixed, its tyres rated otherwise (see "The tow eye"). Each wheel's spring carries its line's share over the line's wheels, standing level and empty.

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
| `ride_damping` | 0 to 2 | 0 | How much a wheel's bounce is calmed, as a share of critical: 0 none, the large loader's 0.3, the hauler's and the truck's 0.15. |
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

### The hydrostatic drive `[[hydrostatic_drive]]`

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

### The wheel drive `[[wheel_drive]]`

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

### The road drive `[[road_drive]]`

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

### Wheels `[[wheel]]`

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

### Frames `[[frame]]`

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

### Tracks `[[track]]`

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

### The drivetrain `[[motor]]`, `[[gear]]`, `[[diff]]`, `[[clutch]]`, `[[brake]]`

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

### Exciters `[[exciter]]`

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

### Running gear recipes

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

### What the running gear does not do yet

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

### The grade hold `[[grade_hold]]`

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

### The hitch `[[hitch]]`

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

### The tow eye `[tow_eye]`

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

### The container `[[container]]`

A load the machine carries in a hopper, as the game's articulated hauler carries its bed's: material poured, dug or tipped into it is held as a settled load that rides the body, weighs on it at its load point and pours over its open lip when the body tips, and a scenario's `fill` lays one in it at the start. One a machine, over the one `hopper` shape of its body, whose heights and lengths it takes, its own `hopper` or a plain `box`. Each takes one of the site's load slots, as a game hauler's bed does, and an order or a delivery past them is refused "this site has no room for another bed", or "another hopper" for a container with a `mouth`, as the game's crusher is. Without a `[[tailgate]]` or a `gate` its lip always pours; with one, only while the gate stands open.

With `box` the load is the game's tipping trailer's plain box in place of a hopper: upright sides as wide as the floor, the front closed and the rear end the lip, the load weighing on the body at the box's middle. Its figures are in the item's frame with the body at rest; the body has no hopper shape, and the container states no `crown` or `load_rise`. Any item may carry one, and a box may have a `mouth` as a hopper may.

With `gate` the lip is closed by a tailgate that is a body of its own, hung from the container's body on a plain hinge whose child it is, as the game's tipping trailer's: the hinge starts at its `min_deg`, shut, and stands held there while the container's `tip` stands under `latch_deg`; past that it swings free to its `max_deg`, so the gate hangs plumb and opens as the body tips and is caught again as it comes down. The lip pours, and the load counts as tipped out, while the gate stands more than `open_deg` off its `min_deg`. It needs `tip`, and no ram goes on its hinge. `latch_deg` stands under the tip hinge's `max_deg`, or the gate would never unlatch, and `open_deg` under the gate hinge's travel from `min_deg` to `max_deg`, or the lip would never pour. A hopper or a box takes one.

With `hopper` the container states its own hopper's figures, the same keys as a body's `hopper` shape but `thickness`, and the body needs no hopper shape: the load lies in that hopper while the plates it rests on are boxes of the body you lay yourself, so a hopper whose walls are not the hauler bed's plates, a funnel with sloping ends or flared boards, carries a load. Its `front_z` end is a wall leaning out up to 75 degrees (`front_lean_deg`), its `lip_z` end a chute climbing `lip_rise` to the lip, and the two ends may run either way along z. The game's wheeled crusher's funnel is `floor_half_width = 0.85, rail_half_width = 1.39, floor_y = 2.40, knee_y = 2.89, rail_y = 3.09, front_z = -0.55, chute_z = 0.55, lip_z = 1.80, lip_rise = 0.69, front_lean_deg = 61.1013`, with `crown` and `load_rise` left at 0.

With `mouth` the hopper or the box has a hole in its floor: the settled load drains out of it as loose material falling under the opening, the game's wheeled crusher's hopper draining into its jaw. It drains at `draw_lps`, what lies over the opening first and then the rest as it slides down to it, the opening's own loose material made a little under `at` across its span. It drains only while its `into` `[[intake]]` runs, at the share it runs at, and holds back while that intake's box and what waits to fall hold a tenth of a cubic metre, so it never floods a stopped or choked intake. A container with a mouth never pours over its lip, so it neither tips nor takes a gate, and what was drained before the intake stopped still falls. Its load is mixed as the game's crusher's hopper is: in each column a material laid joins the layer of that material already there, wherever it stands in the stack, so a hopper fed gravel, then sand, then gravel again holds one layer of each rather than three stripes, and the later gravel can come out of the mouth with the first, before the sand. Leave the opening free of shapes that meet grains, or lay one there that `passes` them, as the game's crusher's plate: the material falls through it. The game of the player working the machine drains it; nothing of it is saved.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | What a ram's `load` names it by. |
| `body` | a body's name | required | The body with the hopper shape, or whose frame its own `hopper` or `box` stands in. |
| `crown` | 0 to 5 m | required with a body's hopper shape, 0 with its own `hopper` | How high over the rails the load may heap before it sheds. The game's articulated hauler takes 1.02 m, the crown of gravel at repose over its bed's half width. |
| `load_rise` | 0 to 5 m | required with a body's hopper shape, 0 with its own `hopper` | Where the load's weight and its knocks act: at the middle of the hopper as though its top stood this far over the rails. The game's articulated hauler takes 0.5 m. |
| `metal` | true or false | false | Whether a stone landing in it rings a steel plate. |
| `tip` | a hinge's name | none | The hinge the body tips on: the load counts as tipped out while it stands past 2 degrees. Its child must be the container's body. |
| `box` | `{ half_width, floor_y, top_y, front_z, rear_z }`, all required | none | The plain box's inside: `half_width` either side, the floor's top at `floor_y` and the sides' at `top_y`, from `rear_z`, the lip, to `front_z`, each run at least 0.05 m. In place of the body's hopper. |
| `gate` | `{ joint, latch_deg, open_deg }`, a hinge and 0.1 to 90 degrees each, all required | none | The tailgate's hinge, the tip under which it is held shut and how far open it pours. Not with a `[[tailgate]]`. |
| `hopper` | `{ floor_half_width, rail_half_width, floor_y, knee_y, rail_y, front_z, chute_z, lip_z, lip_rise, front_lean_deg }`, all required | none | Its own hopper, a body `hopper` shape's figures less `thickness`, `front_lean_deg` -75 to 75 and `chute_z` between `front_z` and `lip_z` either way. Not with `box` or a body's hopper shape. |
| `mouth` | `{ at, half, draw_lps, into }`, all required | none | The hole in its floor: `at` the opening's middle in the item's frame, `half` its half span `[x, z]`, 0.15 to 10 m each, since its loose material is made a grain's diameter, 0.1 m, in from the opening's edges, `draw_lps` 1 to 5000 l/s, `into` the `[[intake]]` it drains into. Not with `tip` or `gate`. |
| `sells` | true or false | false | Whether its load sells: driven into a selling point at the end of a road off the map and stopped there, the driver is offered a sale of it, as with the game's articulated hauler, and a sale puts the machine down straight and empty where it stood, turned round where it faced out of the map. |

```toml
[[container]]
name = "bed"
body = "bed"
crown = 1.02
load_rise = 0.5
metal = true
tip = "tip"
sells = true
```

### The belt `[[belt]]`

A conveyor belt, the game's wheeled crusher's and screener's: a loop of segments round a tail pulley and a head pulley that runs at the share of its speed its step script runs it at, carries what is laid on it and pours it over its head, where its chute makes it loose grains under the head. An `[[intake]]` or a `[[jaw]]` lays on it. At most 2 a machine.

Its loop is the rig file's (see `[model] rig`), in the game crusher's rig format: a `[loop.<name>]` table with `points`, the loop's mid-line as `[z, y, 0]` the way the belt runs, its top run toward the head, in the model's frame turned by the table's `axis_x`, `axis_y` and `axis_z` (default the model's own), and its `width`; then rows named after it, `[[<name>_segment]]` (`node`, a part, and `index`, its place round the loop from 0), at least 3, `[[<name>_support]]` (`z`, `y`, `r`, the roller's centre and its radius to the belt's mid-line, and `kind`, `"plain"`, `"idler"`, `"return"`, `"bend"` or `"drive"`), and `[[<name>_pulley]]` (`node`, a part the belt turns, and `radius_m`). The `"drive"` support is the head pulley, which drives the belt and which it pours over, and the hindmost `"plain"` support is the tail pulley; a loop has both. The belt poses its segments where they run and turns its pulleys, so no other row names those parts. A rig may hold 4 loops, each up to 256 points, 512 segments, 64 supports and 8 pulleys.

The share its step script runs it at is its whole run, held until set again (`Belt:run`), 0 when the machine is built, set down and when the script starts; once the script has stopped the belt stands. Nothing else runs or stops it, the engine included: a belt that should stand while its engine does not run has its script run it at 0 then (`machine.running()`), and a machine with no engine may have a belt. Its spin-up, stopping with the engine and its order with the rest of the machine are the script's. A machine with a belt has a step script, since nothing else would start it. What rides it is not saved: a load starts it empty.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | What scripts name it by, `machine.belt(name)`. |
| `body` | a body's name | the first | The body whose frame the loop stands in and whose motion the poured grains take. |
| `loop` | text, 1 to 32 bytes | required | The `[loop.<name>]` of the rig file. Two belts name two loops. |
| `speed` | 0.1 to 10 m/s | required | Its speed at full run. The game's crusher's belt runs at 3.0. |
| `area` | 0.001 to 2 m2 | required | The cross-section of the load it carries, so it carries `speed` times `area` m3 a second at most. The game's crusher's 0.14. |
| `rider_lift` | 0 to 0.5 m | 0.05 | How far over the belt the load is drawn. |
| `hood` | `{ front, foot }`, each -5 to 5 m, both required | required | The head chute: its front wall `front` m ahead of the head pulley's centre along the belt and its foot `foot` m over that centre, where the load leaving the head is made grains. The game's crusher's 0.55 and -0.50. |
| `drop` | 0 to 5 m | 0.3 | Where what is laid on it lands, this far past the tail pulley. |

```toml
[[belt]]
name = "main"
body = "frame"
loop = "main"
speed = 3.0
area = 0.14
rider_lift = 0.05
hood = { front = 0.55, foot = -0.50 }
```

### The intake `[[intake]]`

A box on one of the machine's bodies that takes the loose material lying in it and lays it on one of its belts, as the game's crusher's jaw takes what falls into its chamber: a chute's foot, a crusher's chamber, a mouth a feeder is pushed into. Nothing is made or lost between: what it takes goes onto the belt named by `onto`, on the segment that belt lays on (its `drop` past the tail pulley), and the belt carries it over its head. The intake takes only loose material, never standing ground, and never material in a bucket's or a container's load. It takes at most its `rate`, and only while that segment has room: with the belt full or stopped it takes nothing and what lies in the box stays there, so a full belt chokes it as it chokes the game's jaw. With `crush` it lays a hard material it takes, a rock, as that material's fines, gravel unless the material names its own, as the game's jaw does, and that volume counts toward the site's crush tasks; anything else goes on as itself.

An intake takes at the share of its `rate` its step script runs it at (`Intake:run`), kept until set again, 0 when the machine is built and when the script starts, and back to 0 when the script stops, so a machine with an intake has a step script. It takes only while that share is over 0 and its `onto` belt moves with room on the segment it lays on: with the belt standing or that segment full it takes nothing. Nothing else runs or stops it, the engine included: an intake that should stop with its engine has its script run it at 0 then (`machine.running()`). The game of the player working the machine does the taking; every other player's game takes nothing, its belt laying what the working player's laid, and the loose material it sees in the box is that player's, drawn as it is sent. Loose material another player's game holds in the box, which that game drops there, stays there: only the working player's own is taken. Nothing of it is saved, as a belt's load is not. Give the box's shapes round it `grains = true` so the material rests in it, and stand the box over the whole space the material lies in: a grain resting over the box is not taken until what is under it goes. With `take_depth` it takes only what lies in the box's lowest `take_depth` metres, as the game's jaw takes only low between its dies: the rest of the box is its chamber, counted toward a `mouth`'s hold, and what has gone to sleep there is woken while the intake takes, so the chamber empties from the top down. At most 4 a machine.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | What scripts name it by, `machine.intake(name)`. A unit's name, unique among the unit rows. |
| `body` | a body's name | required | The body the box rides. |
| `at` | [x, y, z] | required | The box's centre, in the item's frame. |
| `half` | [x, y, z], 0.01 to 20 m each | required | The box's half extents along the body's axes. |
| `rate` | 1 to 5000 l/s | required | The most it takes a second. |
| `onto` | a `[[belt]]`'s name | required | The belt it lays what it takes on. |
| `crush` | true or false | false | Whether a hard material goes on as its fines, counted toward the crush tasks and rock crushed. |
| `take_depth` | 0.01 m to under the box's height | the whole box | How deep a layer at the box's bottom it takes from. |

```toml
[[intake]]
name = "chamber"
body = "frame"
at = [0.0, 1.35, -0.9]
half = [0.55, 0.4, 0.57]
rate = 240
onto = "main"
crush = true
```

### The shaker `[[shaker]]`

A box on one of the machine's bodies that shakes the loose rocks lying in it, the game's wheeled crusher's hopper making its rocks jump about so they come down its boards to the jaw. It acts on rock bodies alone: the loose material in a container is the container's and an intake's. While it runs every rock whose middle lies in the box is kept awake, one resting on the ground let go first, and every `hop_s` each rock is kicked up the box's y axis at `hop_mps` times the share it runs at, toward the middle of the box at `hop_in` of that for a rock a metre or more off it, and a tenth of it more any way across, and spun about a random axis at up to `hop_spin` times the share, a pebble and a boulder alike; each rock on its own beat. Its `also` boxes are more of its region, a rock whose middle lies in any of them shaken as in the box, once, the rim still the box's: the game's crusher shakes the rocks fallen through its mouth into its jaw's chamber as those in its hopper. A rock whose underside stands more than `rim` over the box's floor is woken but not kicked, so a big rock heaped over the box is not thrown off it, and a rock already moving up or down faster than half the kick, one in another container such as a bucket held over the box, or one a tool other than the shaker's body presses, is not kicked either.

A shaker shakes at the share its step script runs it at (`Shaker:run`), its kick boosted by the call's second figure, kept until set again, 0 when the machine is built, when the script starts and once it stops, so a machine with a shaker has a step script; nothing else runs or stops it, the engine included. `Shaker:rocks()` counts the rocks lying in the box. The game of the player working the machine shakes the rocks; a rock another player's game holds is left to that game while the shaker stands still, and taken over by this one while it runs. Nothing of it is saved or sent. A rock lying in the box is never set down as ground, even with the machine stopped, so it stays a loose rock the shaker can wake again. Up to 4 a machine.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | What scripts name it by, `machine.shaker(name)`. A unit's name, unique among the unit rows. |
| `body` | a body's name | required | The body the box rides. |
| `at` | [x, y, z] | required | The box's middle, in the item's frame. |
| `half` | [x, y, z], 0.05 to 20 m each | required | The box's half extents along the body's axes; it shakes the rocks whose middle lies in it. |
| `rim` | 0 to 40 m | required | How high over the box's floor, `at` less `half`'s y, a rock's underside may stand to be kicked. |
| `hop_mps` | 0 to 10 m/s | 0 | The kick at a share of 1; with none it only keeps its rocks awake. |
| `hop_s` | 0.02 to 10 s | 0.35 | How often each rock is kicked. |
| `hop_spin` | 0 to 20 rad/s | 0 | The most spin a kick adds at a share of 1. |
| `hop_in` | 0 to 2 | 0 | The share of the kick toward the box's middle. |
| `also` | 1 to 4 `{ at = [x, y, z], half = [x, y, z] }`, both required, each half 0.05 to 20 m | none | More boxes of its region on the same body, each its middle in the item's frame and its half extents along the body's axes, a rock whose middle lies in any counted and kicked once. |
| `metal` | true or false | false | A rock falling onto any of the machine's bodies with its middle in the shaker's region is heard landing on a metal bed, as one landing in the game's crusher's hopper. |

```toml
[[shaker]]
name = "shake"
body = "frame"
at = [0.0, 3.395, 0.0]
half = [1.54, 1.195, 1.80]
rim = 0.89
also = [{ at = [0.0, 1.65, 0.0], half = [0.85, 0.55, 0.55] }]
hop_mps = 0.9
hop_spin = 0.8
hop_in = 0.5
metal = true
```

### The jaw `[[jaw]]`

The game's wheeled crusher's rock jaw: it takes rock bodies, a boulder dropped in or a stone a bucket tipped, and nothing else, the loose material being an `[[intake]]`'s, and it shakes nothing, that being a `[[shaker]]`'s. Its mouth is an opening at `at`, `half` across and along. It acts on the rocks at its mouth: those whose middle stands over the opening within `reach` of its edge and no lower than `chamber` under the opening, and whose underside stands no higher than `lift` over it. While it runs it keeps those rocks awake, one resting on the ground let go first, and takes over one another player's game holds, since they must drop into it. The empty jaw takes whole the lowest of them whose least and middle extents are within `fit` and whose volume is `whole_m3` or less, as long as no rock too big stands lower: the rock leaves the world and the jaw chews it onto belt `onto`, on the segment that belt lays on, as its material's fines at `rate_lps`, `yield` m3 of fines a m3 of rock, as the segment has room; a full belt stops the chew. With `crush` the fines count toward the site's crush tasks and the player's rock crushed; without it they count toward neither. A rock too big to take, lowest at the mouth and resting with its middle over the opening and its underside within `break_lift`, is broken into real pieces after `break_s` of the jaw's work, thrown at `break_throw` of a blast's speed, 2 to 4 pieces by its volume over `whole_m3`, and the pieces are taken or broken again; while it waits the jaw reads blocked. A rock lying at the mouth is never set down as ground, even with the machine stopped.

What `draw` states is drawn alone and changes nothing the jaw does: the rock being chewed is drawn wedged between the dies, `fixed_top` to `fixed_foot` and `swing_top` to `swing_foot`, its swing side following the model's part `swing` as the scripts turn it, as the game's swing jaw shoves the rock it rocks against, and breaking into up to `parts` pieces once a quarter chewed, one breaking again each `stroke_s` while it holds over `least_m3`. A real break makes 2 to 4 pieces by the rock's volume over `whole_m3`, whatever `draw.parts` says.

The jaw works at the share its step script runs it at (`Jaw:run`), 0 when the script starts and once it stops, while its `onto` belt moves; nothing else runs or stops it, the engine included, so a jaw that should stop with its engine has its script run it at 0 then (`machine.running()`), and a machine with a jaw has a step script. The game of the player working the machine takes and breaks the rocks; every other player's game removes the same rock as it is taken and draws its own copy of it chewed as the working player's goes, and a recording plays the chew back. Nothing in the jaw is saved: a load starts it empty. One a machine. A rock going in is heard knocking on the steel.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | What scripts name it by, `machine.jaw(name)`. A unit's name, unique among the unit rows. |
| `body` | a body's name | required | The body the mouth rides. |
| `onto` | a `[[belt]]`'s name | required | The belt it chews onto. |
| `at` | [x, y, z] | required | The middle of the mouth's opening, in the item's frame; its height is the plate's, from which `lift`, `chamber` and `break_lift` are measured. |
| `half` | [x, z], 0.05 to 10 m each | required | The opening's half span across and along. |
| `reach` | 0 to 5 m | required | How far past the opening's edge a rock's middle still stands at the mouth. The game's 0.30. |
| `lift` | 0 to 5 m | required | How far over the opening a rock's underside still stands at the mouth. The game's 0.60. |
| `chamber` | 0 to 20 m | 0 | How far under the opening a rock's middle still stands at the mouth: the chamber it drops into. |
| `fit` | [least, middle], 0.01 to 20 m each | required | The largest least and middle extents of a rock taken whole. The game's 1.7 and 2.1. |
| `whole_m3` | 0.001 to 100 | required | The largest rock taken whole; a bigger one is broken. The game's 0.8. |
| `break_s` | 0.01 to 60 s | required | The jaw's work on a rock too big before it breaks it. |
| `break_lift` | 0 to 5 m | required | How low over the opening a rock too big rests before it is broken. |
| `break_throw` | 0 to 1 | required | The share of a blast's speed the pieces are thrown at. |
| `rate_lps` | 1 to 5000 l/s | required | The fines it lays on its belt a second. |
| `yield` | 0.1 to 10 | required | The m3 of fines a m3 of rock gives. |
| `crush` | true or false | false | Whether what it chews counts toward the crush tasks and rock crushed. |
| `draw` | `{ fixed_top, fixed_foot, swing_top, swing_foot, stroke_s, parts, least_m3, swing }` | required | What is drawn alone: the two dies' faces from the chamber's top to its foot at rest, each [y, z] in the item's frame, required; a stroke of the swing die at full run, 0.01 to 10 s, 0.2; the pieces a drawn break makes, 2 to 6, 3; the least m3 a drawn piece holds to break again, 0 to 100, 0.04; and `swing`, a part of the model the swing side follows as the render script moves it from its rest, read on the first body, so a jaw with a `swing` has the first body as its `body`; none where left out, the jaw then on any body. |

```toml
[[jaw]]
name = "rock"
body = "frame"
onto = "main"
at = [0.0, 2.40, 0.0]
half = [0.85, 0.55]
reach = 0.30
lift = 0.60
chamber = 1.30
fit = [1.7, 2.1]
whole_m3 = 0.8
break_s = 1.5
break_lift = 0.20
break_throw = 0.1
rate_lps = 240
yield = 2.0
crush = true
draw = { fixed_top = [2.34, -0.55], fixed_foot = [1.32, -0.18], swing_top = [2.34, 0.55], swing_foot = [1.32, -0.03], swing = "swing_jaw" }
```

### The tailgate `[[tailgate]]`

The game's articulated hauler's chain tailgate on a container's tail: a gate on arms that turn about a pivot on the body's sides, shut over the lip while the body lies down, and a chain a side from an eye on an arm's front end down to an anchor on the body the container tips on. The chains hang slack, so the first of the tip lifts nothing; then they come taut and turn the gate up off the lip, and the load pours. The gate is two plates of the body, which it carries in its mass, and the body's plates are built again as the gate turns. The forward station's delivery settings can take it off and put it back where `removable` lets them, as the game's hauler's, and only on an empty container. It goes on a container with a hopper and no `gate`, never on a `box`.

Every position is in the item's frame with the body lying down and the gate shut, the eye and the anchor on the +x side, the other side's mirrored.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | The row's name. |
| `container` | a `[[container]]`'s name | required | The container whose body carries the gate. Its `tip` must be a hinge about -x, [-1, 0, 0], and its body's `origin` that hinge's `at`. |
| `pivot` | [x, y, z] | required | Where the gate's arms turn on the body. |
| `foot`, `bend`, `top` | [x, y, z] each | required | The gate's inside across its middle: from its foot below the lip up to its bend over the lip, then over the sloped sides' ends to its top. Each run is a plate, at least 0.04 m long. |
| `half_width` | 0.05 to 10 m | required | The plates' half width. |
| `thickness` | 0.04 to 1 m | required | The plates' thickness, outward of the gate's inside. |
| `open_deg` | 0 to 90 degrees | 2 | Past this turn the gate counts as open and the load pours over the lip. |
| `chain_eye` | [x, y, z], x over 0 | required | The chain's eye on the arm. |
| `chain_slack` | 0 to 5 m | required | How much longer each chain is than its eye and anchor stand apart with the body down. |
| `chain_anchor` | `{ body, at }`, `at` [x, y, z] with x over 0 | required | Where the chain is made fast: `body` the hinge's other body, the one the container tips on. |
| `removable` | true or false | false | Whether the forward station's order may take it off and put it back. |
| `part` | text, 1 to 64 bytes | none | The model's part that draws the gate (needs `[model]`). Its walk surface hulls, those whose `part` is this name, leave with the gate when it is taken off, as the game's hauler's do. The rig file draws the gate, its chains and their hiding (see "The rig file"). |

Because the plates are built again as the gate turns, which makes the body's mass, inertia and centre of mass over from its shapes, the inertia raised to the floor `inertia` states, the container's body must bear or cut, state its `inertia` as `"shapes"` or not at all, state no `center_of_mass`, and meet the grains whole (`grains = true` on the body) or not at all.

```toml
[[tailgate]]
name = "tailgate"
container = "bed"
pivot = [0.0, 1.295, -5.929]
foot = [0.0, 0.77, -7.55]
bend = [0.0, 1.01, -7.55]
top = [0.0, 1.65, -7.096]
half_width = 1.43
thickness = 0.06
chain_eye = [1.52, 1.248, -5.209]
chain_slack = 0.35
chain_anchor = { body = "trailer_frame", at = [0.6525, 0.244, -4.77] }
removable = true
part = "tailgate"
```

### Recovery points `[[recovery]]`

The points a tow chain or a winch line hooks on, 0 to 16. Scripts count them from 1 in the file's order.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `body` | a body's name | required | |
| `side` | `"front"`, `"rear"`, `"left"` or `"right"` | required | How the point is named in the chain's captions, and the way the drawn tow eye faces out of the machine. |
| `at` | [x, y, z] | required | Where the hook goes, in the item's frame. |
| `through` | [x, y, z], length 1 within 1% | upright | The way a hook passes through it, where that runs square to the chain, such as across a hitch pin's jaw. Left out, the hook hangs upright. |
| `face` | [x, y, z], length 1 within 1% | its side's way | The way the point faces out of the machine, such as down and ahead for a lug under a nose. Left out, it faces the way `side` names. |
| `drawn` | true or false | true | Whether the game draws a tow eye there. False where your model draws the eye or the hook goes on a hitch. |
| `name` | text, 1 to 32 bytes | its side's eye | The point's word in the chain's captions, such as `"hook"` for a bucket's lifting hook, the word the game's buckets use. Left out, the captions name it by its side, "rear eye". |
| `ring` | a part of the model | none | A ring that hangs on a pin there, such as the game truck's tow rings (needs `[model]`). The model must have a part named `<ring>_tip`, the ring's bow as it hangs at rest, which `at` should name; `<ring>_hinge` lies along the pin, which the ring turns about alone, and `<ring>_face` stops it where it would meet the bumper. It swings by the machine's motion, a chain hooked on it pulls its bow toward the chain's far end, and the chain is drawn from the bow. Drawing only: the chain's end stays at `at`. No two points name one ring, and no script turns it. |

A point on the body of a `[bracket]` is a hook point only while nothing is pinned there: pinning an attachment sets down a chain hooked on it, as the wheel loader's keyholes through its bracket's columns are.

```toml
[[recovery]]
body = "hull"
side = "rear"
at = [0.0, -0.18, -2.342]
through = [1.0, 0.0, 0.0]
drawn = false
```

The `[rings]` table swings every ring the points name, the game truck's `[rings]`; it is refused where no point names a ring, and every key may be left out.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `length` | 0.005 to 0.5 m | 0.09 | The pendulum's length, which sets how fast a ring swings. |
| `damping` | 0 to 2 | 0.12 | Its rub on the pin. |
| `max_deg` | 1 to 180 | 170 | How far from straight down it swings out and up. |
| `tug` | 0 to 50 g | 10 | How hard a chain hooked on it pulls its bow toward the chain's far end, in g. |

```toml
[[recovery]]
body = "chassis"
side = "front"
at = [0.42, -0.186, 2.79]
drawn = false
ring = "tow_ring_l"

[rings]
length = 0.09
damping = 0.12
max_deg = 170
tug = 10
```

### The winch `[winch]`

A winch drum, the game's truck's: a wire rope from the fairlead to a hook a player on foot takes off it with Use and hooks onto a recovery point or ties round a tree. The drum takes the line in at `free_rate` while it pulls under `slack_n`, then at `rate`, falling to nothing as the pull reaches `rated`, where it stalls; it pays out at `free_rate`, and with the hook in a hand and the lever at rest it gives line to the hand. Its lever is the seat's `lever` control or the remote, a pendant a player takes off `remote_mount` with Use and works on foot with the Trailer jack keys. While the drum hauls, the seat's standing brake at rest lets go, so a machine winching itself out rolls on its tyres. One a machine with a seat, on the first body: the drum is worked from the seat, or from its remote by the seat's player. The drum is electric: it works with the engine off and with nobody in the seat.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `mount` | [x, y, z] | [0, 0, 0] | The fairlead's mouth, where the line leaves the drum and the hook rests, in the item's frame. |
| `rated` | 5000 to 200000 N | 73000 | The pull the drum stalls at. |
| `rate` | 0.02 to 1 m/s | 0.24 | Line taken in under load, falling to nothing at `rated`. The game's truck states its own, as `mods/flatbed_truck` does. |
| `free_rate` | 0.02 to 3 m/s | 1.35 | Line taken in slack, and paid out. The game's truck states its own, as `mods/flatbed_truck` does. |
| `slack_n` | 0 to 20000 N | 2000 | The pull under which the line counts as slack; past it, with the lever in, the drum hauls and the standing brake lets go. |
| `spool_n` | 0 to 500 N | 30 | The free-spooling drum's drag: it gives line only past this pull. |
| `max_length` | 3 to 60 m | 25 | Line on the drum, and so how far the hook is carried. |
| `rope_radius` | 0.003 to 0.03 m | 0.0125 | Half the rope's drawn and collided thickness. |
| `rope_kg_m` | 0.1 to 4 kg | 1.0 | The rope's mass a metre. |
| `rope_kn` | 200 to 85000 kN | 3600 | The pull a stretch of the rope's own length takes. |
| `remote_mount` | [x, y, z] | [0, 0, 0] | Where the remote hangs when nobody holds it, in the item's frame. |
| `home_m` | 0.1 to 0.8 m | 0.12 | Line under which a loose hook goes home into the fairlead. |
| `home_ease_s` | 0 to 1.5 s | 0.3 | How long the hook gone home eases into the fairlead. |
| `lever` | a `[[control]]`'s value, -1 to 1 | none | The seat's drum lever: in above 0, out below, at rest it holds. Left out, the drum is worked by its remote alone. |

In a session the lever and the remote's holder are sent with the machine, the holder the word of the player whose game simulates it, and the line is shared as the game's truck's is. A save keeps the lever and the holder with the machine, and a load hangs every remote back on its mount.

```toml
[[control]]
name = "winch"
label = "Winch"
kind = "axis"
ends = ["out", "in"]
key = "X / Z"

[winch]
mount = [0.0, -0.025, 2.875]
remote_mount = [1.00, 0.55, 0.18]
lever = "winch.value"
```

### The deck `[deck]`

A flat deck that carries, as the game's truck's does: a dirt bike nobody rides that stands with a tyre on the deck's body is loosened onto it as the machine's load and rides there as a loose body. The table's presence is the deck; a machine without it carries nothing. One a machine, on one body. The machine's `[[container]]`, a bed of dirt, is another thing.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `body` | a body's name | required | The body that is the deck. |

```toml
[deck]
body = "chassis"
```

### The bracket `[bracket]`

A wheel loader's attachment bracket, the game's: what it works hangs on its hooks, an attachment that stands on the site as a machine of its own and that any loader with a bracket may pin. It pins the game's own loader attachments, the large loader's bucket, its planing and rock buckets and the other tools a large loader takes, each by its own hooks, and an item with `[hooks]`, below. One a machine, which needs a seat: the lock switch and the levers that work what it pins are the seat's.

The bracket is a body of the item's, hung by the joint its `curl` ram turns, a hinge or a gimbal's ram axis: its origin is the coupler pin and its frame the coupler's, the one an attachment hangs in, +z forward and +y up with the curl at 0. The curl's stroke is the attitude the attachment is worked at: a pinned plow's angle pin is read in it. The lock switch, `lock`, lets go of what is pinned, which then stands as it is, a thing of its own; with nothing pinned it draws home an attachment standing let go with an ear of its hooks on the shaft or a hook's seat within `lock_reach` of it, the curl turning the bracket to the attachment's pitch, over at least `assist_s`, and pins it. While nothing is pinned the arm's hinge, `release`'s joint, goes down to `release`'s `min_deg`, under the floor at grade, so the shaft drops out of the hooks of an attachment standing on the ground; with one pinned it stops at its own `min_deg`, and an arm below it is carried up. The slew lever, `slew`, works a pinned plow's angle, a flipper's flaps or the forks' tines, both flaps or both tines together.

What is pinned changes two things, the game's rules for its plow. The seat's Float (`[[seat]] float`) floats only a plow: with anything else or nothing pinned it reads 0. And a plow's curl is a shut column of oil: the curl ram follows it only while the lever is worked, whatever its `yields`, so the ground cannot ratchet the plate nose down, and carries the plow's mass at the ram's `lever`, its load none (at `hung_reach` on a ram rated by `relief`). On the gimbal the bracket hangs from, the plow's attitude is held through the arm's measured angle: while a plow is pinned the game stands every set axis of that gimbal at its `reads` hinge's measured angle, at the rate the step script set, whatever value the script set, and reads the curl's rod against it, whatever `rod` says. A floated arm has a measured angle and no ram stroke, so a script setting the level to the lift ram's command, as the large loader's does, would pitch the plate on every bump; it need know nothing of plows, and the override goes with the script when it stops. `release`'s `float_min_deg` lets a floated arm fall past the hinge's `min_deg` while a plow is pinned, as the game's loaders' arm falls into a hollow; the ram still drives no lower than `min_deg`.

In a session a player who is not the host asks the host for an attachment standing within `ask_reach` of the coupler pin, and the host takes it back once none of that player's machines is within `keep_reach`.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `body` | a body's name | required | The bracket. |
| `bar` | [x, y, z] | required | The hook shaft, in the item's frame at rest, where the attachments' hooks seat. The game's large loader's attachments are made for its shaft and sit by their hooks on another. |
| `curl` | a `[[ram]]`'s name | required | The ram that turns the bracket, on the joint whose child is `body`. |
| `release` | `{ joint, min_deg, float_min_deg }`, a hinge's name, -175 to 175 degrees under that hinge's `min_deg`, and -175 to 175 degrees not over it | required, `float_min_deg` the hinge's `min_deg` | The hinge that lowers the arm, one that carries `body` down hinges, sliders and gimbals, its stop while nothing is pinned, and its stop while a plow is pinned. |
| `lock` | a signal, 0 to 1 | required | Its rise past 0.5 is the lock switch's press. The switch works with the engine off. |
| `slew` | a signal, -1 to 1 | none | The slew lever handed to what is pinned. Where it is a control's `value`, that control reads 0 while what is pinned works nothing on it (a bucket, the jib or nothing), as the game's loader's attachment lever does, so its cab lever and the driver's hand stand still. |
| `lock_reach` | 0 to 1 m | 0.3 | How near the shaft a hook's seat may hang for the switch to draw it home; 0 the ear on the shaft alone. |
| `assist_s` | 0.05 to 5 s | 0.5 | The least time a draw home takes. |
| `ask_reach` | 0.5 to 50 m | 4 | |
| `keep_reach` | 0.5 to 100 m, at least `ask_reach` | 8 | |
| `takes` | a list of `"bucket"`, `"large_bucket"`, `"loader_planing_bucket"`, `"loader_rock_bucket"`, `"plow"`, `"flipper"`, `"forks"` and `"jib"`, each once | none | What the station puts on the bracket. The lock switch pins whatever stands on its shaft, as the game's loaders' does. The game's large loader takes all of them, `"bucket"` its regular bucket as `"large_bucket"` is. |
| `start` | one of `takes` | none | The tool the station's card ticks for a new one and its order brings, as the game's large loader's card ticks its regular bucket. Without it a new one comes bare. |

At the station the item is a carrier as the game's loaders are: its card lists every attachment its `takes` names that the player has found, `start` among them, as its delivery settings; an order brings it bare and then the tool, pinned and locked on its bracket; an attachment's card offers Put it on for it; and sent back it takes along what it wears where that is the same player's, leaving what stands beside it. In its seat the game's Switch attachment opens the same list from the seat (its key and, on a pad or stick, the wheel), and the lock's caption is the game's, keyed by the control `lock` reads: lock the bucket on the shaft, bring the shaft to one standing near, and unlock it with the `release` hinge within 3 degrees of its `min_deg` and the machine still. Make `lock` a `press` control on the game's Attachment lock key, as the example is, and a pad that binds it nothing finds it on the wheel and in the caption. The seat card's TOOL, FLAPS and TINES lines read what the bracket pins, FLOAT reads plow while a plow floats, and the flaps' and tines' lines name `slew`'s control and its keys. The player's view of the item on the Controls page has the loaders' Cab follows the bucket where its seat has `cab_follow`, and Chase follows the bucket where it has `tool_forward`.

A site that places the item may start it with an attachment on its bracket: the item's `[[attachment]]` row states `attachment = "large_bucket"`, `"loader_planing_bucket"`, `"loader_rock_bucket"`, `"plow"`, `"flipper"`, `"forks"` or `"jib"`, one its `takes` names, or the id of a mod's item with `[hooks]` (below), which `takes` need not name, and the item starts with it pinned and, sent back, takes it on again. `"bucket"` is the carrying loader's own bucket, so an item names its regular bucket `"large_bucket"`. A row without `attachment` starts the bracket empty. The machine streams the attachment it has pinned, and a save keeps it: a watching game pins the same one on its copy's bracket and swaps it when the driver sets one down, draws another home or changes a plow for a bucket, and a loaded save comes back with it pinned and locked, a plow at its angle and a flipper's flaps where they stood. The attachment is a machine of its own, so one let go stays where it was set down, through a save too, and a respawn brings the pinned one back on the bracket. A save loaded without the mod keeps the machine for the next save, and with the mod back its bracket comes back empty. The grade hold's servo, the Float switch and the step script's own variables are not streamed or saved: a watching game runs none of them, and a player taking the seat or loading the save starts them afresh.

```toml
[[control]]
name = "lock"
label = "Attachment lock"
kind = "press"
key = "Y"

[bracket]
body = "bracket"
bar = [0.0, 1.5342, 5.101161]
curl = "tilt_ram"
release = { joint = "lift", min_deg = -50.1, float_min_deg = -45.3 }
lock = "lock.value"
slew = "slew.value"
takes = ["bucket", "large_bucket", "loader_planing_bucket", "loader_rock_bucket", "plow", "flipper", "forks", "jib"]
```

#### Hooks `[hooks]`

An item with `[hooks]` is an attachment, the other side of the bracket: it stands on the site as a machine of its own, and every bracket's lock switch, the game's loaders' and every item's, pins it on its shaft, draws it home and lets it go, as it does the game's attachments. Beside `[hooks]` an item has `name`, `[[body]]`, `[[joint]]`, `[[ram]]`, `[[control]]`, `[[value]]`, `[scripts]`, `[model]`, `[bucket]`, `[catch]` and `[[recovery]]` alone, the rest being its carrier's (see "What an attachment cannot be yet"). Its first body, the root, is the one the bracket's lock holds; any other body hangs from it on joints as any item's do, and comes with it wherever it goes: pinned, drawn home, let go, respawned and put on at the station, each where its joints stand it. It may have `[[control]]` rows and step and render `[scripts]` of its own: while the bracket pins it, its controls are rows of the carrier's seat, listed on the Controls page in a view under the attachment's name and rebindable there, read in that seat beside the carrier's own; its rams, which name no `pump`, are fed by the carrier's pump and worked by their `ask` or the step script while the carrier's engine runs; and its step script runs on the game that simulates the carrier, each tick right after the carrier's own rams, with `machine.running()` and `machine.rpm()` the carrier's engine's and its `machine.toast` shown to the carrier's driver. With the carrier's engine off every control reads 0 and every ram holds where it stands; let go, every control reads 0, every joint with a ram is locked where it stands, as the game's rock claw's jaws and rotor are, so what falls on it does not turn its joints however hard it pushes, and its step script runs on the game that simulates it; pinned again, the locks come off and its rams take up from where its joints stand. Its positions here are in the coupler's frame, the bracket's, +z forward and +y up with the curl at 0, and not the item's. A site may start a carrier with it pinned: the game's large loader's row or a bracket item's `[[attachment]]` row states `attachment` as the item's id, and the carrier starts with it on its bracket where the game's bucket would hang and, respawned with its tools, takes it on again. At the forward station it is an attachment: ordered alone, worn by a carrier ordered with it, put on a carrier standing there, and sent back, on every bracket whatever its `takes` names, which names only the game's attachments. Let go or set down on the site, it stands as the game's bucket stands, its body's origin on the ground and nothing lifting it clear. A save keeps it pinned on its carrier's bracket, or standing where it was let go, and in a session every other player sees it on the bracket of their copy of the carrier. "Making an attachment" below walks through the example's.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `offset` | [x, y, z] | [0, 0, 0] | Where its body's origin stands in the coupler's frame as it hangs. The game's large bucket's is `[0.0, -0.2191, 0.4069]`. |
| `bar` | [x, y, z] | required | The shaft's place in the coupler's frame its hooks were built to. On a bracket whose shaft stands elsewhere it hangs by its own hooks, moved by the difference. |
| `ear_x` | 0.01 to 5 m | required | How far either side of the middle each ear stands, where the shaft through it is read against its seat. |
| `seat_radius` | 0.005 to 1 m | required | Each hook seat's radius: an ear whose seat holds the shaft within it hangs on the shaft. |

#### Bucket `[bucket]`

An item with `[hooks]` and `[bucket]` is a bucket: what it cuts and scoops is its load, which rides it as the game's buckets' loads ride them, weighs on it and on the arm of the carrier that pins it, and pours out when it is tipped, as the game's large bucket's does. The bucket is the item's one body, which must cut. Its keys are the game's `[bucket]` keys with their meanings, in the bucket body's frame, +z toward the lip and +y up; the panels, mass and sharpness are the body's shapes, `mass` and `cut`. The load box read off the shell, `load_half_width` to `strike_lip`, is stated whole or not at all; without it the load is the plain box of `half_width`, `depth` and `wall_height`.

The lip is not a key: it is read off the bucket body's boxes as the game reads its buckets' lips off their panels. The underside of the cutting edge is the lowest box corner, at the middle across, among the foremost corners, those within 0.05 m of the farthest forward; the top of the lip's steel is the highest corner of the boxes marked `mouth = true`. A carrier's grade hold on what it pins (`[[grade_hold]] edge = "pinned"`, and the game's loaders') holds that underside, `half_width` twice across, and a fresh level take holds the bucket's lowest corner of any box; a loose rock rides up a ramp to the top of the lip's steel into the bucket. So a bucket's foremost boxes are its lip plates, and its floor and lip plates are its `mouth` boxes. The bucket's body is what the carrier's cab follows and the ground and grains answer. Lying loose off any bracket, a bucket klonks on its own jerks and landings as the game's attachments do. A lifting hook is a `[[recovery]]` point on the bucket's body, named `"hook"` as the game's is; pinned, its prompt names the carrier, the item's `name` and the point's `name`.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `half_width` | 0.05 to 10 m | required | Half the width the cut is read across, nine tenths of the clear width on the game's buckets. |
| `depth` | 0.05 to 10 m | required | The cutting edge's reach forward. |
| `wall_height` | 0.05 to 10 m | required | The side plates' height over the floor. |
| `heap` | 0 to 5 m | 0 | How far the load heaps over the box. |
| `load_half_width` | 0.05 to 10 m | none | Half the clear width between the side plates. |
| `floor_y`, `back_z`, `lip_z` | -20 to 20 m | none | The floor plate's top, the back plate's face and the lip, ahead of the back. |
| `guard_back`, `guard_front`, `strike_lip` | [z, y] | none | The spill guard's underside where it leaves the back and at its front edge, and the cutting edge, whose highest with the heap is the load's top. |

### The quick coupler `[coupler]`

An excavator's S70 quick coupler, the game's: what it works hangs in its two seats by a tool's two S pins, a tool that stands on the site as a machine of its own and that any coupler may pin. It pins the game's excavator buckets, the digging bucket and the planing and rock buckets, and every item with `[s_pins]` (below). It does not take the breaker or the rock claw: they work on the game excavator's own hammer and claw circuits, which the format has no row for yet, so its lock passes them by. One a machine, which needs a seat, and not beside a `[bracket]`, a machine having one lock for now, nor beside a `[[hitch]]`: a machine's bodies stand in one collision group, a hitch's the trailers' it pins and a coupler's the S70 tools'.

The coupler is a body of the item's that states no `shape`: its boxes are the standard's, the game's coupler's jaws, rails, catch and wedge, laid by the game in its frame, its mass the body's `mass` where those boxes put it (so it states no `center_of_mass`, `inertia` or `inertia_box` either). Its frame is its hinge's, the one the standard's seats are given in: its `origin` on its hinge's `at`, the hinge about the item's +x, `[1, 0, 0]`, and its seats out along +z with the hinge at 0, the file's pose, as the game's coupler stands on its stick. The seats, the jaws, the wedge, the reaches and the draw's times are the game's own and no key changes them, so every tool hangs in it as it does on the game's excavator. The lock switch, `lock`, lets go of what is pinned, which then stands as it is; with nothing pinned it draws home a tool standing let go with an S pin within 0.3 m of its seat, either way round, the ram `ram` curling the coupler square to it at its full rate over at least half a second, and pins it. With a tool pinned the hinge carries it, and the ram carries it and its load at the tool's lip, so that ram takes no `hung_reach`; in its seat the lock's caption is the game excavator's, keyed by the control `lock` reads: lock a tool standing in reach, bring the seats to one standing near, and unlock the pinned one with its teeth at the ground and the machine still, the Attachment lock on the wheel pressing it as well; the seat card's LOCK line, the game excavator's, names the tool pinned, "closing" while one is drawn home, or "open", its key the control `lock` reads, and a click on it presses the lock; give the boom's, the stick's and the swing's rams `hung_reach` for what they carry of it. A tool pinned stays apart from every body of the item but the coupler and what the coupler's body `meets`, and meets the bodies `meets` names here as steel once it stands clear of each, the game's boom and house.

In a session every player sees the tool the coupler pins and lets go, the machine streaming what it has pinned. The coupler shares the game excavator's rule for a player who is not the host: such a player's lock asks the host for a tool standing within 4 m of the coupler, and the host takes it back once none of that player's machines is within 8 m.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `body` | a body's name | required | The coupler, the child of one hinge, with no `shape`. |
| `ram` | a `[[ram]]`'s name | required | The ram that curls the coupler, on its hinge; not on a hinge that `turns`, nor with `brake` or `hung_reach`. |
| `lock` | a signal, 0 to 1 | required | Its rise past 0.5 is the lock switch's press. The switch works with the engine off. |
| `meets` | a list of up to two bodies' names | none | The bodies a pinned tool meets as steel once it stands clear of each. |
| `start` | `"excavator_bucket"`, `"planing_bucket"` or `"rock_bucket"` | none | The tool a site's row that names none starts the item with pinned, and the one the station ticks for a new one. |
| `wedge` | a part's name | none | The model's part drawn as the lock's wedge: slid back along the jaws by the lock cylinder's stroke as the lock opens and home as it closes, as the game's excavator draws its `coupler_wedge`. It hangs from the coupler body's part, and no other row or script poses it. Needs `[model]`. |

A site that places the item may start it with a tool in its coupler: the item's `[[attachment]]` row states `attachment` as one of the three or a mod's item with `[s_pins]` by its id, or the game's excavator's word for it, `"bucket"`, `"planing"` or `"rock"`, `"none"` for an empty coupler, or nothing for its `start`. The machine streams the tool it has pinned, and a save keeps it. The forward station lists the item among the machines that take attachments: its card offers the three buckets, ticked on `start`, and an order brings the machine with its coupler empty and then the bucket ticked, which it pins, as Switch attachment from its seat does; it never offers the breaker, the rock claw or a loader's attachment there.

```toml
[[control]]
name = "lock"
label = "Attachment lock"
kind = "press"
key = "Y"

[coupler]
body = "coupler"
ram = "bucket_ram"
lock = "lock.value"
meets = ["boom", "house"]
start = "excavator_bucket"
wedge = "coupler_wedge"
```

#### S pins `[s_pins]`

An item with `[s_pins]` is a tool of the S70 standard, the other side of the quick coupler, as an item with `[hooks]` is the bracket's: it stands on the site as a machine of its own, and every S70 coupler, the game's excavator's and every item's `[coupler]`, draws it home by its two S pins, pins it and lets it go, as it does the game's excavator buckets. Beside it an item has what an item with `[hooks]` has, `name`, `[[body]]`, `[[joint]]`, `[[ram]]`, `[[control]]`, `[[value]]`, `[scripts]`, `[model]`, `[bucket]`, `[catch]` and `[[recovery]]`, and never `[hooks]` too. Its pins are its first body's, the root's: the game lays the two pins' boxes there at the standard's size, after the body's own shapes and meeting no loose dirt, and makes them its first two recovery points, "S pin", off while a coupler pins it. Any other body hangs from the root on joints and comes with it, pinned, drawn home, let go and respawned, each where its joints stand it; while pinned they keep apart from the carrier's arm and coupler, meeting its boom and house once clear of them, as the game's rock claw's rotor and jaws do, and let go they meet the arm again once clear. Its controls, step script and rams are worked by the carrier that pins it as an attachment with hooks is by its bracket's carrier (see "Hooks"), in the game's excavator's seat or a coupler item's. With a `[bucket]` it is a bucket: its load rides and weighs as the game's excavator buckets' does, the arm's rams carry it at its lip, `lip_z`, the grade hold holds that lip and the dig face holds it at a face as the game's. Without one it carries no load, has no edge to hold and meets no dig face, the arm's rams carry it at its root. Let go or set down it stands as the game's tools stand, turned its `stand_deg` about its frame's x and then on the lowest corner of all its bodies' shapes 1 cm over the ground, and while it hangs in no coupler the bodies that `bears` bear on the 0.25 m cell rather than on their own edge, as the game's breaker and rock claw do, so a let-go tool is not pressed into the ground by its own weight on its points. A site may start the game's excavator or a coupler item with it pinned, the row's `attachment` its id; at the forward station it is an attachment that fits every coupler and no bracket. The example's second item, `bucket.toml`, is the game's digging bucket written so: its shell's 21 boxes are the game's, its five teeth and its lip plate's end chisels with their own `sharpness`, `bevel` and `cut_margin`, its two rim plates beside the coupler `ground = false`. It is built and pinned as the game's bucket, but it meets the soil and the loose dirt by an item's rule, its parts moving about its centre of mass, under which it fills about a third more than the game's own bucket does.

The example's third item, `rock_claw.toml`, is the worked example of a tool with parts on joints, the game's rock claw written row by row:

1. Four `[[body]]` rows, each a part of the claw's model: the `frame`, the root, which carries the S pins (the adapter, the rotator housing and the ring's upper race, 450 kg, its `center_of_mass` drawn toward the pins as the game's bracket is), the `rotor` that turns under it (400 kg), and the two jaws on the rotor, `jaw_a` (350 kg, two pairs of plates) and `jaw_b` (250 kg, two tines). Every body `bears = { edge = 0.08 }`, bearing on the ground as a hull does and cutting nothing, as the game's claw does; the jaws have `grip_friction = 5`, the excavator thumb's, so what they close on is held as the thumb holds it; the frame's boxes and a spaced chain of each jaw's boxes are `grains = true`. Each body's `origin` is its pin, and every box is written in the frame's coordinates.
2. `[s_pins]`, the planing bucket's two pins, so every coupler takes it, and `stand_deg = 90`, so let go it stands upright on its open teeth as the game's claw does; and no `[bucket]`: the claw carries no load and the arm's rams carry it at its root.
3. Three `[[joint]]` rows: `turn`, the rotor on the frame, a hinge with `turns = true` about the turning axis, and `jaw_a` and `jaw_b`, each jaw on the rotor, hinges about the frame's -x and +x, from 0 open to 63.63 degrees closed.
4. Three `[[ram]]` rows with no `pump`, the carrier's pump feeding them: the rotor's at the game's tiltrotator rotation, 0.6 rad/s and 23 080 N m, and one on each jaw at the game's thumb, 0.9 rad/s and 61 kN at 2.26 m, both asked by the same control. Each states the `inertia` the game damps its own on.
5. Two `[[control]]` rows, Jaws and Turn, which ask the rams and follow the game's Thumb and Tiltrotator turn rows by `like`, so they take those keys while the claw is pinned, on the game's excavator and on the example's own, whose Thumb is on the same keys (see "Controls").
6. `[catch]`, the game claw's catch: `on = "rotor"`, the body a clamped rock is welded to, and `jaws = ["jaw_a", "jaw_b"]`, with the game claw's numbers, `mass = 200` and the stall's and the squeeze's (see "Catch").
7. `[model]`, the game's claw model `rock_claw.mesh` with its far copy, drawn in the frame's coordinates by `rot_deg` and `offset`, and its rig `rock_claw_rig.toml`: two `[[pinned_ram]]` rows draw the jaw rams, each barrel on its pin on the rotor and each rod on its pin on its jaw. The model hangs both rods from the rotor, so each row names the jaw its rod's pin rides by `rod_on`, and `along = "x"` rolls each ram with the rotor's x as the game's does.

Let go, its jaws and rotor are locked where they stand, as every tool's and attachment's joints with rams are (see "Hooks"), and the game's claw's are; pinned, it catches what its jaws clamp as the game's claw does. What the game's claw does that the item does not: its two jaws are linked on one stroke that follows their mean angle, where the item's close each on its own ram; pinned, the game's jaws and rotor are locked whenever their levers are let go and its rotor held at a higher torque beside the lock, where the item's rams hold as closed columns at their relief; and the game draws six hoses.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `pins` | two points [x, y, z], each x = 0, the S70's pitch apart, 0.678 m within 5 mm | required | The two S pins in the item's frame, the seat end's first: the one the coupler's seat end takes, then the one its wedge locks. The body hangs in the seats where its pins stand in them. |
| `stand_deg` | -180 to 180 degrees | 0 | Let go or set down, the tool is turned this about its frame's x before it is stood on its lowest corner, as the game's `[bucket] stand_deg` turns its tools: 90 stands a claw whose +z runs down its turning axis on its teeth. |

#### Catch `[catch]`

The game's rock claw's catch on a tool's or an attachment's two jaws, beside `[hooks]` or `[s_pins]`: "if we have clamped something, it should just stick". While the carrier's seat closes the jaws, a rock that both jaws squeeze is welded where it stands to the body `on`, and with both jaws' rams stalled on what they close on for `grip_s`, so is a rock one jaw squeezes standing against one the other squeezes, within `bridge_m`, or against rocks in the basket between the jaws, which come too; only a rock whose centre stands between the jaws is caught. A jaw squeezes a rock whose push turns it open about its pin with `squeeze_share` of itself or more outward across the jaws, so a rock the teeth stand on is not squeezed. A caught rock stays caught with the jaws' control held or let go and the carrier's engine running or not, and is dropped the tick the control opens the jaws, the claw is let go, set down, respawned or moved by a seat, or another game simulates it. Rocks alone are caught; nothing of a catch is saved or sent.

Each jaw hangs on `on` by a hinge between its stops that a `[[ram]]` works, the two hinges about one line, jaw b's axis jaw a's turned round, and each jaw closing toward the other as its angle rises toward `max_deg`, as the game's jaws close about its rotor's +x and -x. The game reads the rest off the rows: each jaw's pin is its hinge's `at`, its tip the corner of its boxes farthest from its pin and its belly the box centre farthest off the line from its pin to its tip; the basket is the jaws' width across, the jaws' boxes' farthest corner either way along the hinges' line from the pins' middle, and inside the jaws from each pin out round its belly to its tip and the line between the tips.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `on` | a body's name | required | The body a caught rock is welded to, the one both jaws hang on: a claw's rotor. |
| `jaws` | two bodies' names | required | Jaw a's and jaw b's bodies, each hung on `on` by a hinge with a ram. |
| `mass` | 0 to 100 000 kg | 0 | What a caught rock weighs in the solve while it is held, the rest of its weight a force down on it, so only its inertia is cut and a heavy rock does not swing the claw; 0 keeps its own. The game's claw's is 200. |
| `grip_lead` | 0.05 to 1 | 0.9 | The share of its ram's give past which a closing jaw counts as stalled on what it closes on. |
| `grip_s` | 0 to 5 s | 0.17 | How long both jaws must stand stalled before what bridges them is caught. |
| `bridge_m` | 0 to 1 m | 0.03 | How far apart two rocks' bounds may stand and still count as one pressed against the other. |
| `squeeze_share` | 0 to 1 | 0.25 | The share of a rock's push on a jaw that must point outward across the jaws for the jaw to be squeezing it. |

### The model `[model]`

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

### Lamps, wipers and exhaust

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

### Hoses `[[hose]]`, `[hose_look]`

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

### What hangs in the cab `[[key_fob]]`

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

### The driver `[[driver]]`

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

### The grade screen and light bars `[[screen]]`, `[[light_bar]]`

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

### Voices

A machine is heard through the game's own mixer voices, the same ones its own machines play: a synthesized engine with your recorded loops over it, a pump's whine and relief valve, the tracks' hits and beds, klonks, a pinned bucket's clonks, wiggles and slams, a tipping bed's klonks, loops and steel floor, an arm's hydraulic loops, a truck's jolts, its driveline, air brake and parking brake, a horn, and recorded loops of your own. Each voice is a row, one of each kind a machine but up to four loop voices, on a machine with a seat or without one, the horn alone needing the seat its player sounds it from. A machine with no voice rows is heard only rolling and scraping. The render script tells the engine voice how hard the machine works, the klonk when to sound and each loop voice how loud to play (see "Scripts"); the bed and jolt voices hear the machine itself, as the game's articulated hauler is heard. The WAVs each row names are plain `.wav` names beside the item, 5 to 64 bytes; "Sounds" gives their format and caps.

A figure a voice row leaves out keeps the mixer's own default.

#### `[[engine_voice]]`

The engine, heard at its engine's revs and state, at the load the render script sets (`Voice:load`), or the engine's own load where it sets none.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id | required | What `machine.voice` finds it by. |
| `engine` | the engine's name | required | |
| `gain` | 0 to 20 | 1 | Its level in the mix. |
| `load_lift` | 0 to 1 | 0.4 | The share of its exhaust's level that only arrives with load: higher makes idle quieter without changing full load. |
| `cab_fan` | 0 to 10 | 1 | The cab's ventilation blower in the cab view; 0 none. |
| `cylinders` | whole number, 1 to 8 | 6 | How many cylinders fire. |
| `strokes` | 2 or 4 | 4 | A two-stroke fires every cylinder once a revolution through a tuned pipe. |
| `ignition` | `"spark"` or `"compression"` | `"compression"` | Compression for a diesel's knock, spark for a petrol engine's smoother combustion. |
| `firing_order` | one number a cylinder, each 1 to `cylinders` | the conventional order | Each cylinder once; an order that repeats one falls back to the conventional order. |
| `runners_m` | one length a cylinder, 0.01 to 5 m | the model's | Each exhaust runner's length; longer delays the pulse and loses it `runner_loss_db` a metre. |
| `runner_loss_db` | -60 to 60 | 0 | dB a metre of runner takes off a pulse. |
| `pipe_m` | 0.05 to 20 m | 1.4 | The downpipe to the muffler; longer lowers its resonances. |
| `muffler_m` | 0.05 to 20 m | 0.7 | The muffler's expansion chamber. |
| `stack_m` | 0.05 to 20 m | 1.1 | The tailpipe and stack up to the outlet. |
| `muffler_area` | 0 to 100 | 6 | The chamber's section over the pipe's: larger is more muffled. |
| `stack_area` | 0 to 100 | 1 | The stack's section over the pipe's. |
| `packing_hz` | 10 to 24000 | 1200 | The chamber packing's high cut: lower is duller. |
| `outlet_hz` | 10 to 24000 | 1200 | The open outlet's cut. |
| `knock` | 0 to 20 | 1 | How hard combustion rings the engine block. |
| `block_modes_hz` | five numbers, 20 to 20000 | 520, 910, 1480, 2250, 3400 | The block's resonances; lower sounds like a larger engine. |
| `mode_q` | 0.1 to 200 | 16 | How long the resonances ring. |
| `valves` | 0 to 20 | 1 | The valve train's level; four-stroke only, 0 none. |
| `turbo` | 0 to 20 | 1 | The turbo's whistle and hiss; 0 is no turbo. |
| `spool_s` | 0 to 20 s | 1 | How long the turbo takes to spool up. |
| `fan` | 0 to 20 | 1 | The cooling fan. |
| `intake` | 0 to 20 | 0 | The induction roar through the air box, opening with the throttle; 0 none. |
| `intake_hz` | 10 to 24000 | 110 | The air box's resonance; a bigger box is lower. |
| `rocking` | 0 to 20 | 1.4 | The block rocking on its mounts at the firing rate. |
| `idle_charge` | 0 to 20 | 0.25 | A spark engine's charge with the throttle shut. |
| `wander` | 0 to 1 | 0.012 | The governor's hunt at idle, a share of the revs. |
| `samples` | 1 to 8 loops, each `{ file, rpm = 1 to 20000, at_rpm = 0 to 20000 }`; `file` and `rpm` required | none | Recorded loops crossfaded by the revs: `rpm` the revs each was recorded at, `at_rpm` the engine's revs it plays at where those differ. |
| `sample_gain` | 0 to 20 | 1 | The loops' level. |
| `sample_db` | up to 8 numbers, -60 to 60 | 0 each | Each loop's level over `sample_gain`, in the order `samples` lists them. |
| `sample_load_db` | -40 to 40 | 0 | How much louder the loops play at full load than at none. |
| `sample_stretch` | 0 to 10 | no limit | How far a loop is ever sped up or slowed from its recorded speed. |
| `sample_model` | 0 to 10 | 0 | The synthesized engine kept under the loops at this multiple of its own level. |
| `start` | `{ file, gain = 0 to 20, fade_s = 0 to 10, rpm = 0 to 20000, settle_s = 0.01 to 10 }`; `file` required | none | A recording played whole as the engine starts, in place of the starter. `gain` its level, 1; `fade_s` the seconds over which it crossfades onto the idle loop at its end; without `fade_s` it hands back as the revs leave idle or near its end, heard at `rpm` (0, idle) and settling to the engine's own over `settle_s`, 0.25. |

#### `[[pump_voice]]`

The pump's whine off its `ask`, and its relief valve's hiss off its `stall`, heard on the game that simulates the machine.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `pump` | the pump's name | required | |
| `whine` | true or false | true | false hears the relief valve alone and no whine, as the game's hauler, whose tip rams are heard by its bed's loops. |
| `relief` | `{ file, gain = 0 to 20, pitch = 0.1 to 4 }`, each optional | the game's own relief valve | The relief valve's loop, its level over the game's relief level (1) and the rate it plays at (1). |

#### `[[track_voice]]`

The tracks: one of `hits` strikes each time a belt travels a link, and under them the `beds` crossfade by the belts' speed. The ground under the machine low-passes both.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `speeds` | `{ left = a signal, right = a signal }`, both required, not numbers | required | The two belts' speeds it hears, normally the drive's `left_speed` and `right_speed`. |
| `hits` | 1 to 64 WAV names | required | The hit takes, softest to hardest. |
| `beds` | up to 8 loops, each `{ file, speed = 0.01 to 20 m/s }`, both required | none | Recorded loops and the belt speed each was recorded at. |
| `hit_gain` | 0 to 20 | 0.5 | The hits' level. |
| `bed_gain` | 0 to 20 | 1 | The beds' level; 0 the hits alone. |
| `bed_stretch` | 1 to 4 | 1.25 | How far a bed is sped up or slowed from its recorded speed. |
| `full_speed` | 0.05 to 20 m/s | 1.5 | The belt speed of the hardest hits; slower is softer. |
| `pick_spread` | 0 to 1 | 0.35 | How widely a hit is picked about the one its speed names, a share of the bank. |
| `pitch_spread` | 0 to 1 | 0.04 | How far each hit's pitch varies. |
| `level_spread_db` | 0 to 20 | 2 | How far each hit's level varies, either way. |
| `asphalt_hz`, `dirt_hz`, `grass_hz`, `gravel_hz`, `mud_hz`, `snow_hz` | 20 to 24000 | 20000, 5000, 4500, 8000, 2500, 3000 | The low pass on each ground; 20000 is none. |
| `asphalt_gain`, `dirt_gain`, `grass_gain`, `gravel_gain`, `mud_gain`, `snow_gain` | 0 to 20 | 1 each | How loud the tracks are on each ground. |

#### `[[klonk]]`

The tool klonking on its pins, played when the render script hits it (`Voice:hit`, `Voice:land`), and with `bangs` when another machine bangs one of the bodies it names. With `pinned = true` it is the bucket the `[bracket]` pins instead, heard as the game's wheel loaders' bucket: the render script's hits are the boom's jerks, which clonk it, and its wiggles (`Voice:wiggle`) the tilt's, which play the `wiggles` takes, an odd take after an even one and back, or the clonks where there are none; one bucket sound a quarter second, the stronger of a frame's hit and wiggle choosing which. The bucket's own sounds come with it, off the attachment itself: its slams as it comes down onto the ground, its clonk when another machine bangs it, a landing (`Voice:land`) clonking it and a wiggle rattling it on the bounce, and a flipper's flaps clonking as they jerk, from the mixer's own 0.9 to 1.5 of a full lever's rate. All of it is heard only while a bucket or the flipper is pinned: with the plow, the forks, the jib or nothing on, the hits, wiggles and landings play nothing, as the game's loaders' do.

On a machine with a `[coupler]` the klonk is never `pinned`; it is the arm's, as the game's excavator's, and the bucket the coupler pins is heard through it: another machine banging that bucket rings the klonk as a body in `bangs` does, with no key, and with `slams` the bucket slams when it knocks into the ground or a rock, the most speed any corner of it lost in a tenth of a second, from `hit_from` to `hit_hard` m/s, muted by `slam_soft_gain` and `slam_soft_hz` where its teeth are on sand, clay, topsoil, grass, mud or snow. Its cut is heard at its teeth as a blade's is.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id, not the engine voice's | required | What `machine.voice` finds it by. |
| `files` | 1 to 16 WAV names | required | The takes, softest first; a harder hit plays a harder take. |
| `gain` | 0 to 20 | 0.35 | |
| `pitch` | 0 to 1 | 0 | Each klonk's pitch drawn at random within this share either way; 0 as recorded. |
| `spread` | 0 to 1 | 0 | How widely a take is picked about the one its hardness names, a share of the bank. |
| `rattle_s` | -1 to 2 s | 0.12 | The seconds after a landing's klonk that the tool's rattle on the bounce follows; under 0 none. |
| `pinned` | true or false, true only with a `[bracket]` | false | The klonk is the pinned bucket's, as above. Every key below needs it, but `bang_from` and `bang_hard`, which `bangs` allows too, and the slam keys, which a machine with a `[coupler]` allows too. |
| `wiggles` | 1 to 16 WAV names | none | The takes the tilt's jerks play, drawn odd after even and even after odd in their order. |
| `wiggle_gain`, `wiggle_pitch` | 0 to 20, 0 to 1 | 0.35, 0 | Their level, and each one's pitch drawn within this share either way. |
| `slams` | 1 to 16 WAV names | none | The takes the bucket plays coming down onto the ground, softest first; with none, the clonks. |
| `slam_gain`, `slam_pitch` | 0 to 20, 0 to 1 | 1, 0 | Their level and pitch spread. |
| `hit_from`, `hit_hard` | 0 to 20, 0.01 to 50 m/s | 0.4, 1.2 | The speed coming down from which the bucket slams, and the hardest; on a machine with a `[coupler]`, the speed the bucket lost in a tenth of a second. |
| `slam_soft_gain`, `slam_soft_hz` | 0 to 20, 20 to 20000 Hz; only with a `[coupler]` | 1, 20000 | A coupler's bucket's slam on soft ground: its level, and the low pass that dulls it there; 20000 is none. |
| `bang_from`, `bang_hard` | 0 to 20, 0.01 to 50 m/s | 0.2, 1.5 | The closing speed of another machine's bang from which the bucket clonks, or a klonk with `bangs` klonks, and the hardest; shared with a `[[bed_voice]]`'s, so stated in both they must agree. Only a `pinned` klonk or one with `bangs` has them. |

One more key is for a klonk that is not `pinned`:

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `bangs` | a list of the item's `[[body]]` names, each once; not with `pinned`, and not the body of a `[[bed_voice]]`'s container | none | The bodies whose bangs by another machine ring this klonk, from `bang_from` to `bang_hard` m/s; the mixer's crash klonk leaves them. A bed's bangs play the bed's own klonks, so its body is refused here. |

When another machine bangs into your machine hard enough, the game plays its crash klonk, the clank of two machines meeting. That is right for a hull or a cab, but an excavator's arm, say, should ring its own pins instead, as the game's excavator's does. Name those bodies in `bangs`, `bangs = ["boom", "stick", "thumb"]`, with `bang_from` and `bang_hard` if the game's 0.2 and 1.5 m/s do not suit: the game then plays the klonk for a bang on them, harder the faster the two met, and no crash klonk. Your render script has nothing to do for it. A bang on any body you leave out still plays the crash klonk. The two figures are read when the mod loads, so unlike a `[tune]` figure they have no slider on the tuning shelf.

#### `[[horn]]`

The horn, sounding while its hold control is held, a tap sounding at least a short blast. It sounds whether or not the engine runs, as the game's horns do, while every other control waits for the engine. With no `control` the game's own Horn binding sounds it from the seat, on the player's Horn key. It needs the item's `[[seat]]`: a horn sounds only the machine its player sits in.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `control` | a hold control's name | the game's Horn | |
| `file` | a WAV name | required | The horn's take. |
| `release_s` | 0.05 to 60 s, before the take's end | required | Where the take's own release begins: a hold past it loops the take's body, and the let-go plays the release. |
| `pitch` | 0.5 to 2 | 1 | The take played at this share of its own speed and pitch. |

#### `[[bed_voice]]`

A bed tipping on a ram, the game's hauler's keys: its klonks as it comes onto either stop of its tip, by how fast it was tipping over the ram's full rate, and when another machine bangs it; its tip's loops by that rate; its steel floor ringing as material lands on it bare; and the material sounds it pours and fills with. It names the `[[container]]`, which must tip on a ram's hinge; the top stop is the hinge's `max_deg`.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `container` | the container's name | required | |
| `bed_down`, `bed_up` | 1 to 16 WAV names each | required | The landing's takes onto the frame and the top's at the end of the tip, softest first. |
| `bed_down_gain`, `bed_up_gain` | 0 to 20 | 0.4, 0.4 | Their levels. |
| `bed_from` | 0 to 1 | 0.3 | The share of a full lever's rate from which a stop klonks; a full lever plays the hardest. |
| `hydraulic_raise`, `hydraulic_lower` | WAV names | none | Loops played while the bed rises and comes down, louder the faster. |
| `hydraulic_gain` | 0 to 20 | 0.04 | Their level at a full lever's rate. |
| `plate_gain` | 0 to 20 | 0 | The steel floor's ring as material lands on it bare; 0 none. |
| `plate_hz`, `plate_top_hz` | 20 to 24000 | 90, 4000 | The floor's lowest and highest modes. |
| `plate_modes` | whole number, 1 to 32 | 16 | How many modes ring between them. |
| `plate_decay_s` | 0.01 to 10 s | 0.6 | How long the lowest rings. |
| `plate_cover_m` | 0.001 to 5 m | 0.04 | The mean depth on the floor that damps it to a third. |
| `land_full_kg_s` | 1 to 100000 | 400 | The fill rate, kg/s, that rings it whole. |
| `plate_delay_s` | 0 to 5 s | 0.45 | From material entering the bed to striking the floor. |
| `bed_sounds` | `{ material = "sound" }`, names 1 to 32 bytes | none | By material, the game's material sound the bed pours and fills with in place of the material's own: `sand_bed` and `rockmix_bed` are sand and stone sliding off steel. |
| `klonk_pitch` | 0 to 1 | 0 | Each klonk's pitch drawn within this share either way; the jolts' too. |
| `bang_from`, `bang_hard` | 0 to 20, 0.01 to 50 m/s | 0.2, 1.5 | The closing speed of another machine's bang from which the bed klonks and the hardest; the jolts' too. |

#### `[[jolt_voice]]`

A truck's klonks off its own bodies: jolting on the ground under way, its bodies' vertical speed changing over three ticks; knocking into what stops it, their horizontal velocity; landing while it stands; and banged by another machine off its bed. Its knocks are its crashes, so a machine with a jolt voice plays none of the game's crash klonks. A `[[klonk]]`'s landings are its render script's, so a machine has one or the other.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `bodies` | 1 to 4 body names | required | The bodies whose jolts it hears, the strongest each tick. |
| `jolt_klonks` | 1 to 16 WAV names | required | The takes, softest first. |
| `jolt_gain` | 0 to 20 | 0.4 | Their level. |
| `jolt_from`, `jolt_hard` | 0 to 20, 0.01 to 50 m/s | 1, 3 | The jolt from which one plays, under way faster than 0.5 m/s, and the hardest. |
| `crash_from`, `crash_hard` | 0 to 20, 0.01 to 50 m/s | 1, 2.5 | The knock from which one plays, standing or moving, and the hardest. |
| `crash_gain` | 0 to 20 | 1 | A knock's take at this share of `jolt_gain`. |
| `land_from`, `land_hard` | 0 to 20, 0.01 to 50 m/s | 0.4, 1.5 | The speed the standing machine loses landing from which one plays, and the hardest. |
| `land_rattle_s` | -1 to 2 s | 0.12 | The seconds after a landing's klonk that the bed's rattle follows, from `bed_down`; under 0 none. |
| `klonk_pitch`, `bang_from`, `bang_hard` | as `[[bed_voice]]`'s | | Shared with the bed's klonks: stated in both rows they must agree. |

#### `[[ram_voice]]`

An arm's hydraulics: one loop while a ram's joint goes up and another while it comes down, each louder the faster it moves over the ram's full lever rate, from a twentieth of it, as the game's wheel loaders' boom; with a flipper pinned on a `pinned` klonk's bracket, the flaps' swing too, the faster of the two heard. It plays on every game, a watching one off the joint's streamed angle. A tipping bed's loops are its `[[bed_voice]]`'s, so a machine has one or the other.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `ram` | a ram's name | required | The ram whose joint's rate it plays by. |
| `hydraulic_raise`, `hydraulic_lower` | WAV names, at least one | none | The loops while the joint rises and while it comes down. |
| `hydraulic_gain` | 0 to 20 | 0.04 | Their level at a full lever's rate. |

#### `[[loop_voice]]`

A recording played round as recorded, from its start, at its `gain` times the share the render script plays it at (`Voice:play`), eased over its `ease_s`, silent until it is played: the game's crusher's rock crushing and its rock in the jaw are two. Up to four on a machine. It plays on every game alike, since the render script runs on each.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id, no other voice row's | required | What `machine.voice` finds it by. |
| `file` | a WAV name | required | The loop. |
| `gain` | 0 to 20 | 1 | Its level at a share of 1. |
| `ease_s` | 0.01 to 10 s | 0.3 | How long its share takes to come most of the way to what the script last played. |
| `start` | `{ file, gain, fade_s }` | none | A take played once each time the script's share rises from 0, before the loop: a WAV name, required, its own level (0 to 20, 1) and the seconds at its end over which it crossfades into the loop (0 to 10, 0.2). |

With a `start` the voice comes in at once at the script's share, the loop silent until the crossfade. Played at 0 before the take has ended, the take runs on and fades away over `ease_s` with the voice; played again, it starts from its head. The game's roller's exciter spinning up into its compacting loop is one.

#### `[[drive_voice]]`

What the drive line is heard by, the game's keys: the driveline's synthesized whine and hiss, the air brake's hiss as the machine comes to rest with the pedal up, the parking brake's latch, recordings of driving on each ground and the rolling's level.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `driveline_whine`, `driveline_hiss` | 0 to 1 | 0 | The gear whine's and the hiss's level at `driveline_speed`. |
| `driveline_hz` | 20 to 24000 | 1050 | The whine's pitch at `driveline_speed`, following the ground speed. |
| `driveline_speed` | 0.1 to 50 m/s | 8 | |
| `driveline_hiss_hz` | 20 to 24000 | 1500 | The hiss band's centre. |
| `driveline_coast` | 0 to 10 | 1 | How much louder both play with the pedal up under way. |
| `brake_hiss` | a WAV name | none | The air brake's take as the machine comes to rest with the pedal up. |
| `brake_hiss_gain`, `brake_hiss_from`, `brake_hiss_pitch` | 0 to 20, 0 to 50 m/s, 0 to 1 | 0.3, 2, 0 | Its level, the speed it must have rolled at since it last played, and its pitch drawn within this share either way. |
| `park_brake` | a WAV name | none | The parking brake set or released. |
| `park_brake_gain` | 0 to 20 | 1 | |
| `ground_asphalt`, `ground_dirt`, `ground_grass`, `ground_gravel`, `ground_mud`, `ground_snow` | WAV names | none | A loop of driving on that ground, played by the speed while the wheels roll on it. |
| `ground_<surface>_gain` | 0 to 20 | 1 each | Each one's level. |
| `ground_speed` | 0.1 to 50 m/s | 3 | The speed at which they play whole. |
| `rolling_gain` | 0 to 20 | 1 | The synthesized rolling's level. |

```toml
[[engine_voice]]
name = "engine_voice"
engine = "engine"
gain = 0.25
load_lift = 0.45
cylinders = 6
samples = [{ file = "engine_dozer_1.wav", rpm = 850 }, { file = "engine_dozer_2.wav", rpm = 966, at_rpm = 1300 }, { file = "engine_dozer_3.wav", rpm = 982, at_rpm = 1800 }, { file = "engine_dozer_4.wav", rpm = 1238 }]
sample_gain = 1.38
sample_load_db = 3.0
start = { file = "dozer_start.wav", gain = 1.6, fade_s = 0.3 }

[[pump_voice]]
pump = "pump"
relief = { file = "relief_valve_hiss.wav", gain = 2.9, pitch = 0.8 }

[[horn]]
control = "horn"
file = "horn_2.wav"
release_s = 3.71
pitch = 0.954
```

### What the rows need of each other

Most refusals are a row without the one it works with. In short:

- Every body but the first hangs from one joint, and a joint's parent is hung before it. A posed part is a body of no mass: only a posed joint hangs from one, no plane or articulation joins one, no body meets one, and an axle, a roll spring, a container, a hitch, the deck, the bracket, the coupler and a catch need a body of their own; a body that cuts, one that bears where the ground meets it, the coupler's and, beside a tailgate, the container's carry no posed part, and a grade hold's servo and a container's `gate` are no posed joint.
- A seat needs an engine and the tracks, a wheel drive, a road drive or a `[[motor]]`. A hitch, a winch, passenger seats, a horn and a coupler need the seat, and a coupler is beside no bracket or hitch. An engine has the seat or a `run`, not both, and has its `power` on a hydrostatic or wheel drive and none otherwise; its `revs` is an engine's with no governor and no drive but a `[[motor]]`, and its `revs_s` needs `revs`. A control needs the seat, a panel that names it, `[hooks]`, `[s_pins]` or `[tow_eye]`; a select needs the seat. A panel names controls that are no select, each on that panel alone, and at most one axis or hold among them; only a control a panel names has `needs` or `prompts`.
- A pump names the engine; a ram's `ask` and `revs` need a `pump`, and its `revs` a wheel drive.
- The track pair needs the hydrostatic drive, which names the pair and needs the engine.
- Axles need `[wheels]` and stand on two lines, a bogie one line, or beside a `[tow_eye]` on any number, tyre-mounted on the frame, the mean z of every wheel 0 and every hub the tyres' radius up, within 1 mm; `[wheels] brake_torque` needs the `[tow_eye]`; a bogie names two neighbouring axles of one body. One axle a machine oscillates, a tyre-mounted one that is no bogie's. A machine has tracks or axles, not both.
- A `[[wheel]]` stands beside none of `[wheels]`, `[[axle]]`, `[[bogie]]`, `[[track_pair]]`, the three drives and `[tow_eye]`; a `[[frame]]`, a `[[track]]`, an `[[exciter]]` and the drivetrain's rows need `[[wheel]]` rows. A `drum` is on a `strut` and in no track's path, the two halves of one name each other as `beside`, and an exciter's drums are wheels with `drum`, each in one exciter. A wheel is on a body that neither cuts nor bears and is no posed part, or on a frame whose chain ends on one. A free frame turns and has a wheel under it. A track's path is two or more wheels on struts, each in one path, whose grounded wheels have one radius. A motor names the engine, which has no governor. Every shaft is one row's `out` at most, a wheel or a track is never an `in`, a wheel in a track's path is no shaft, and a shaft that is no wheel's or track's is some row's `in`. The ratios from a motor's or a brake's shaft to each wheel or track multiply to within 10000 to 1 either way, through every ratio a box may pick.
- A wheel drive names the engine, which has no governor, and axles whose wheels come one after another. A road drive names the engine, which has no governor, and two or more axles that are the machine's first wheels in their order, the steered first. A machine has one drive.
- A governor's `range` is a select's `position`, and its `range_rpm` has one figure a select position.
- A gimbal's ram axis needs a ram; a set axis, or a grade hold, needs a step script. An articulation's motored axis needs a steer; a steer's `ask` needs its `engine`. A roll spring is on a free axis and names an axle of the first line.
- A `part` anywhere, lamps, wipers, exhaust, what hangs in the cab, a recovery point's ring, the driver and the screen need `[model]`. The driver's `on` is the seat's `part`, which needs the seat's `spring`, of `travel = 0` on a bench that has none. The driver's `rim` needs a road drive; a hand's `shift` is the right hand's, on a `rim`.
- A screen needs the grade hold; a light bar needs the screen.
- A belt needs `[model]` with a `rig` holding its loop and a step script. Two belts name two loops.
- An intake needs a step script and names the belt it lays onto. A container's `mouth` names an intake in its `into`, and its container has no `tip` and no `gate`.
- A shaker needs a step script; up to 4 a machine. A jaw needs a step script and names the belt it chews onto; one a machine. A shape that `carries` needs a step script. A value needs a step script.
- A tailgate names the container, which has a hopper and no `gate` and tips on a hinge about -x whose `at` is its body's `origin`, a bearing or cutting body whose mass and centre of mass are its shapes'; its chain is made fast on the hinge's other body. A container's `gate` needs its `tip` and is a plain hinge hanging from the container's body, with no ram.
- A ram's `pump = "outlets"` needs a `[tow_eye]`; one such ram with no `ask` an item, the spool's, on a hinge or slider with stops, and any number with an `ask`, on any joint a pumped ram stands on; a ram's `pump = "hand"` moves whatever runs, at its `ask` if it has one. Neither has `brake`, `rise_s`, `grip_hold_deg`, `own_flow`, `revs` or a float key, and no `[[pump]]` is named `hand` or `outlets`. Beside `[tow_eye]` an item has no `[[seat]]` and no `[[track_pair]]`: a towed machine is worked from its carrier's seat while it is coupled. A `[tow_eye]` needs an axle, and its `jack` names a slider hanging from the root, straight down from 0, with nothing hanging from its leg.
- A winch's `lever` is a control's value. A deck names its body.
- A bracket needs the seat; it names its body, the ram that curls it on the joint the body hangs from and the hinge that lowers the arm carrying it. A ram's `hung_reach` needs the bracket. A ram has one float position, `float_relief` or `float_carry`, and `float_damping` needs the carry.
- A pump voice names the pump, an engine voice the engine, a horn a hold control or none, a bed voice the container, which tips on a ram's hinge, a jolt voice its bodies and a ram voice its ram; no two voices share a name; a jolt voice and a klonk are never both on a machine, nor a ram voice and a bed voice. A pinned klonk needs a bracket. The seat's `float` and the hold's `releases` name a toggle control.
- Beside `[hooks]` an item has `name`, `[[body]]`, `[[joint]]`, `[[ram]]`, `[[control]]`, `[[value]]`, `[scripts]`, `[model]`, `[bucket]`, `[catch]` and `[[recovery]]` alone (see "What an attachment cannot be yet"), and its rams name no `pump`; it has no select and no cab script. Beside `[s_pins]` an item has the same alone, and never `[hooks]` too. `[bucket]` needs `[hooks]` or `[s_pins]`; its body cuts; a box's `mouth`, `sharpness`, `bevel` and `cut_margin` are on a cutting body.

### Making an attachment

An attachment is an item with `[hooks]`: a machine of its own with no seat, which a bracket pins, lets go and draws home again; or with `[s_pins]`, which an S70 coupler does the same to (see "S pins", and `examples/crawler_excavator`'s `bucket.toml`, the game's digging bucket written so: its model the excavator's, every part but the bucket left out by `leave_out = ["base"]` and turned into its body's frame by `rot_deg`). mods/wheel_loader's second item, `bucket.toml`, is the game's large bucket written so, and it is the place to start one of your own: copy it, give it a new id in `mod.toml`, and change it a row at a time. What each of its rows does, in the order they are written:

1. `name`, "Large bucket": the attachment's word wherever the game names it: as written at the station, and with its first letter lowered mid-sentence, in the lock's caption ("lock the large bucket") and in a chain's caption on its hook.
2. The bucket, one `[[body]]`. The example is one body; an attachment's first body, its root, has the attachment's frame, and it hangs from the coupler pin by `[hooks] offset`, so the boxes are written in the bucket's own frame: +x left, +y up, +z toward the lip, as the game's bucket's panels are. Its `mass` is the game bucket's, and `cut = { sharpness = 0.02 }` makes it a soil tool that cuts what it is pushed into, as a blade does. The 28 boxes of the shell, floor, back, spill guard and sides, are `grains = true`, so loose dirt rests in it and is pushed by it; the 16 boxes of the two hooks and their lugs are not, as the game bucket's hooks are not. The floor and the two lip plates are `mouth = true`: buried, the bank standing in the mouth holds the bucket as the game's buried bucket is held.
3. `[hooks]`, which makes it an attachment, its root, the first body, the one the bracket's lock holds. `offset` is where that body's origin hangs from the coupler pin, in the coupler's frame; `bar`, `ear_x` and `seat_radius` are the shaft and the hook seats the hooks were built to. The example's are the game's large loader's figures, so it hangs on the game's large loader as its own bucket does and on any item's bracket by its own hooks, moved by the difference between that bracket's `bar` and its own. Build your hooks to these figures, and every bracket in the game takes your attachment.
4. `[bucket]`, which makes it a bucket: the load it scoops rides in it, weighs on it and on its carrier's arm, and pours out as it tips. The figures are the game bucket's, in the bucket body's frame. The lip is read off the boxes: so the foremost boxes are the lip plates, whose lowest corner at the middle the grade hold holds, and the `mouth` boxes' highest corner is the top of the lip's steel, the ramp a loose rock rides up into the bucket. Leave `[bucket]` out for an attachment that scoops nothing, such as a rake or a blade on hooks.
5. One `[[recovery]]` point, its lifting hook: on the bucket's body, `drawn = false` since the model draws the hook, and `name = "hook"`, so with the bucket pinned a player taking a chain to it reads "the large loader's large bucket hook", where without a `name` the caption would read its side's eye.
6. `[model]`. The example has no model of its own: it is drawn by the `bucket` part of the large loader's model, the same `large_loader.mesh` the loader item draws. The body's `part = "bucket"` draws it where the body stands; `leave_out = ["front", "rear", "wheel_"]` leaves the halves out, with the arm, the coupler and the wheels hanging from them, while the bucket, which hangs from the coupler, stays because the body draws it; and `offset` takes back where the bucket's part stands in the model at rest, 0.78 m up and 5.34 m forward of the model's origin, so it draws at the body and not where it hangs on the model's loader. It names no `rig`, since nothing of it is posed. Sharing the carrier's model costs memory: the game holds a shared `.mesh` once for each item that names it. On the carrier's side, `wheel_loader.toml` leaves the model's bucket out (`leave_out = ["bucket"]`), since what the bracket pins draws itself. The bucket names the loader's far copy, `coarse = "large_loader.coarse"`, made from the same `.mesh`: a part left out is left out of the far copy too, so far off it draws the bucket alone. It names no walk surface, so a player on foot meets its boxes; `tools/mod_walk.py` says so and fits none for it.

An attachment with a model of its own is drawn the same way: pack its `.mesh` with `tools/mod_build.py`, name it in `[model]`, draw its body by its part, and make its far copy and walk surface as any item's (see "Models"); for a bucket, pass `--drawn` with its body's name, since it turns far from rest. When the carrier's model carries the tool, as the large loader's does, leave the tool out of the carrier with `leave_out`; `tools/mod_walk.py` reads it, so the carrier's walk surface has no hulls of the tool, and the example's carrier is fitted with `--skip '^cab_'` alone, its cab's inside being drawn and yours to leave out.

Getting it into play. At the forward station it is listed among the attachments, free and owned as every mod machine is: ordered alone it is delivered beside the station, it may be ticked on a carrier's order and comes with it, and its card offers Put it on for a carrier standing at the station. It fits every bracket, the game's large loader's and every item's `[bracket]`, whatever `takes` names. A site starts a carrier with it pinned where the carrier's row states `attachment = "wheel_loader_bucket"`, its id: the game's large loader's row, or a bracket item's `[[attachment]]` row. With it pinned, the carrier's grade hold holds its lip, its pinned klonk plays its clonks and slams, and a save and a session keep it on the bracket; let go, it klonks on its own as it lands and is knocked.

What an attachment cannot be yet:

- Beside `[hooks]` or `[s_pins]` it has `name`, `[[body]]`, `[[joint]]`, `[[ram]]`, `[[control]]`, `[[value]]`, `[scripts]`, `[model]`, `[bucket]`, `[catch]` and `[[recovery]]` alone, and any other table or row there, a seat, an engine, a pump, `[tune]`, a `[[plane]]`, a `[[lamp]]` or a `[warning_light]` among them, refuses it, naming the row; so do a select control and a cab script, which are a seat's.
- It has no seat, engine or pump of its own: its parts on joints are worked by its own controls through the carrier's seat and pump while it is pinned, and hold where they stand otherwise. The carrier's levers work its curl and lift, and the carrier's Attachment lever works only the game's plow, flipper and forks: a control of the attachment's own on the Attachment lever's keys works both, as any item control on a game row's key does; one `like = "machines.slew"` follows the player's binding of the Attachment lever. The example with parts on joints is `examples/crawler_excavator`'s rock claw (see "S pins").
- A bracket's `takes` and `start` name only the game's attachments: a mod's attachment fits every bracket and cannot be kept off one, and a carrier's card never ticks it for a new carrier by itself, though the player may.
- It has no voice rows: what it sounds is the carrier's pinned klonk while pinned and the game's attachment klonk loose.

## Signals and their order

Every output is a slot the machine writes once a tick and every input reads. A slot starts at 0. A row that reads a signal written later in the same tick reads the value that slot had at the end of the last tick. On the game that simulates the machine, each tick runs in this order:

1. The controls' `value`s, then the select's `value` and `position`, then each `[[filter]]` in the file's order.
2. The step script, `step(dt)`.
3. The rams, each on its step script's ask where the script asked it this tick, else on its row's `ask`; then each gimbal's set axes, at the values the step script set. The pump's `ask` and `stall` are written here. Then the steers, then the roll springs.
4. The hydrostatic drive and its outputs, or the wheel drive and its `brake` and `pedal`, or the road drive, its engine's revs and its `brake` and `pedal`; or the drivetrain's rows, each gear's choice, each motor's revs and torque and each brake's ask handed down to the wheels and tracks. Then each `[[exciter]]`'s `run`.
5. The engine, its governor reading the drive's outputs of this tick, and its `rpm` and `running`.
6. The hitch, and its `coupled`.
7. Each asked `[[frame]]` steps toward its `ask`, its `angle` or `travel` written; the tracks' or the wheels' soil contact; each free frame turns, its output written; the physics step; then a wheel or road drive's `speed` and `load` and its engine's `rpm`, and the outputs of each `[[wheel]]`, `[[track]]`, `[[motor]]` and `[[gear]]`.
8. After the physics, on every game that has the machine, the render script, `render(dt)`; then, only on the game whose eye is in this machine's cab, the cab script, `cab(dt, fresh)`; then drawing and sound.

So in the example the drive reads `travel.left` written in step 1 of the same tick, the governor reads `drive.push` written in step 4 of the same tick, and a step script reading `pump.ask` reads last tick's.

A `[[value]]`'s `value` is written when the step script returns, in step 2: the rows of steps 3 to 7 read what it set this tick, and a filter, in step 1, reads last tick's. An engine's `run` is read before step 1, as the seat's taking is, so it starts or stops on last tick's value of whatever signal it names.

## Scripts

A script is a Luau file (https://luau.org) that gives a machine the laws that are its own: how a blade levels as its arms lift, when it floats, how a grade servo moves its rams, what its cab shows and how hard it sounds like it works. Everything the game does for every machine, the rams' hydraulics, the engine, the tracks in the soil, the grade sticks, towing and the player's controls, stays the game's, in the rows.

### Three entry points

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

### Tuning figures, `[tune]` and `tune`

The item's own figures, the numbers its scripts use, are declared in `[tune]` and read by every script as `tune.<name>`.

```toml
[tune]
hold_gain = { value = 10.0, min = 0.0, max = 50.0 }
hold_release = { value = 0.1, min = 0.0, max = 0.5 }
```

Each entry is `name = { value, min, max }`, all three numbers required, `value` within `min` to `max` and `min` not over `max`. A name is 1 to 64 characters of `A`-`Z`, `a`-`z`, `0`-`9` and `_`, not starting with a digit. At most 64 entries. `min` and `max` are the range a tuning slider would span. The scripts read each value rounded to the game's single precision.

`tune` is a read-only table: a script cannot write it, and reading a name it lacks, `tune.hold_gian` say, stops the script with "no tune entry 'hold_gian'", so a misspelt figure fails at its first read on your own machine. Read `tune.x` where you use it, each tick; do not copy it into a local at the file's top level. To change a figure, edit `value` in the item file and press RELOAD on the main menu's Mods page.

### The calls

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

### The libraries

The standard libraries are Luau's base, `coroutine`, `table`, `string`, `math`, `utf8`, `bit32`, `buffer` and `vector`, without `table.move`, `getfenv`, `setfenv` and `gcinfo`. There is no `os`, `io`, `debug` or `require`, and the globals and libraries are frozen. `print` writes a line to the game's log, `mod <id>: print: <text>`, its values apart by a space, at most 200 bytes a line and ten lines a second; a byte under 0x20 or 0x7f in the line, a print's or an error's, is written `?`. `math.random` gives the same numbers on every game and every run. `typeof` names a handle's kind: `Body`, `Ram`, `Belt`, `Intake`, `Jaw`, `Shaker`, `Value`, `Axis`, `Grade`, `Part`, `Hands` or `Voice`. The example's scripts start with `--!strict`, Luau's strict type checking.

### Budgets and failures

Each call into a script has a budget, counted at every loop and function call and for every 64 bytes its memory grows: 10000 for a `step`, 2000 for a `render` or a `cab`, and 100000 for a file's top level and `start()` together. Each call also has a time on its thread's clock: 20 ms for a `step`, `render` or `cab`, and 200 ms for the top level and `start()` together. A script's ticks together may take at most 150 ms of that clock in any second, which at 60 ticks a second is 2.5 ms a tick. Each script's memory is at most 4 MB, its own.

A script that errors where it does not catch the error, runs past its budget or its time, or reaches its memory is stopped for good on that game, with one line in the log: `mod <id>: script <file> stopped, the machine goes on without it: <reason>`, the reason naming the file and line where it can. A script that catches the budget's error cannot carry on. Each script stops alone, and the machine goes on as its rows make it:

- A stopped step script asks nothing more: each ram takes its row's `ask`, so the machine still drives and works by hand; its set axes keep their last values; the grade hold has no servo; its belts stop, its intakes, jaw and shakers stop running, its shapes carry nothing, its `[[value]]`s read 0, and its axle lines' springs are rated as the machine was built.
- A stopped render script sets nothing more: the engine voice hears its engine's own load, and the klonk and the loop voices are silent. A body it nudged is drawn in its place again and a thumb it pressed is up, while a part it turned, spun, slid or hid stays as it left it.
- A stopped cab script turns no parts.

A stopped script runs afresh when the machine is built again, as when the site is loaded again, and on another player's game that takes the machine over.

## Models

Without a model a machine is drawn as its boxes. A model is a GLB you make in any 3D tool, packed into the game's `.mesh` format with the packer in this zip, `tools/mod_build.py`; the game reads only the packed `.mesh`. Once it is packed, `tools/mod_coarse.py` makes its far copy and `tools/mod_walk.py` its walk surface, both optional (see "The far copy" and "The walk surface"), and both made again whenever the model is packed again. The packer needs Python 3.11 or newer and nothing else, and runs from wherever you put it:

```sh
python3 tools/mod_build.py path/to/your_mod
```

It packs every `.glb` in the mod's folder into the `.mesh` of the same name beside it, and refuses with the reason, writing nothing, what the game would refuse.

What the GLB must be:

- In metres, the machine at rest with every joint at 0. Any right-handed axes will do: `[model] axes` says what its +x, +y and +z are in the item's frame, and `[model] offset` where its origin stands.
- Each part a named node, at most 31 bytes, no name twice, its vertices in its own frame. A node may be turned but not scaled: no scale and no matrix on any node. A node stands within 20 m of its parent and a vertex within 20 m of its node.
- Every primitive indexed triangles with normals, and a material named for one of the machine slots: `paint`, `trim`, `rubber`, `steel`, `dark`, `glass`, `lamp`, `beacon`, `baked` or `mirror`. A material named `slot:area`, such as `paint:hood`, puts the primitive in that paint area, which `[model.paint]` colours.
- No textures or images: give each face its colour in `COLOR_0`, the vertex colour, under its slot. Skins and animations are not used.
- At most 1024 parts, 2048 primitives, 32 paint areas and 4096 triangles in the `mirror` slot, and the packed file at most 16 MB.
- Every closed piece wound outward: the game culls back faces, so the packer refuses a closed piece wound inside out.

How the game binds the model to the item:

- A body's `part` is drawn at that body's motion from rest, and every part hanging under it in the node tree that no other row names goes with it. So build the node tree as the joint tree: each body's part, and under it everything that rides that body. A part at the root of the tree that no row names rides the first body.
- A gimbal axis's `part` is drawn in the frame that axis turns, which turns with every axis of the gimbal up to and including its own and not with the ones after it: on the dozer, `d5_yaw` is the blade's angle frame, which the tilt cylinder's base rides, turning with the blade's level and angle and not its tilt or pitch.
- At least one body or gimbal axis names a part, or the model is not drawn and the machine is drawn as its boxes.
- The seat's `part` slides with the seat's spring.
- The driver's `rim` part turns with the road drive's steer, about its `<part>_axis`, and its `shift` part as the hand throws it.
- The parts the rig file names are posed by the rig.
- Parts a script turns are turned on the part they hang from, about the way to a child part named `<part>_axis`: a small empty node placed along the axis from the part's origin. A second turn, about `<part>_axis2`, is optional.
- Marks are empty child nodes the rows look for by name: a `[[key_fob]]` part's `<part>_tip`, `<part>_face` and `<part>_hinge`, a recovery point's ring's `<ring>_tip`, `<ring>_face` and `<ring>_hinge`, the driver's `<part>_<mark>` for each hand and foot, and its shift lever's `<part>_grip`.

### The walk surface

`[model] walk` names a TOML file of convex hulls a player on foot stands on and climbs, each riding one body:

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `mesh_hash` | text, 1 to 64 bytes | none | Optional; not checked. |
| `[[hull]]` | 1 to 1024 tables | required | |
| `[[hull]] body` | whole number, a body's index from 0 in the item's `[[body]]` order | required | |
| `[[hull]] part` | text, 1 to 64 bytes | none | Optional; a label. |
| `[[hull]] points` | 12 to 768 numbers, x, y, z a point, each -20 to 20 | required | 4 to 256 points in the body's frame about its `origin`, at least 5 mm thick every way. At most 65536 points in the file. |

You do not write one by hand: `tools/mod_walk.py` in this zip fits one to your packed model. It needs uv, which runs it with the numpy and scipy it uses, fetched the first time it runs; install uv as https://docs.astral.sh/uv/ says (on a Mac with Homebrew, `brew install uv`). Pack the model first, then, from the folder the zip unpacked into:

```sh
uv run tools/mod_walk.py path/to/your_mod
uv run tools/mod_walk.py path/to/your_mod --skip '^cab_' --drawn bucket
```

For every item of the mod whose `[model]` names a `file` and a `walk`, the items the game reads a walk surface for, it reads the item file, its `.mesh` and its rig file, fits hulls to the model as it stands at rest, every joint at 0, and writes the file `[model] walk` names, its body numbers as `walk_bodies` reads them where that is stated. So name the file in `[model] walk` before the first run, such as `walk = "my_machine.walk.toml"`. An item whose `[model]` names no `walk`, as the example's bucket does, gets none: the game reads none for it and a player on foot meets its boxes, and the tool says so in one line. The tool fits only what the item draws at rest: a part `[model] leave_out` or `leave_out_named` leaves out gets no hulls, nor does what hangs from it, but a part one of the item's bodies, a gimbal axis or the seat draws. Before writing anything it checks the result against the limits in the table above that a model can exceed, the number of hulls, the points and the file's size, a hull's reach from its body's origin and its four points at least, and refuses with the reason and what to do about it, writing nothing. It prints one line an item: its hulls, and how many hulls and drawn parts each body has.

Which body a part's hulls ride follows the rules the model is drawn by (see "Models" and "The rig file"): the body whose `part` is that part, or the nearest part above it in the node tree, or the body the rig poses it on, a `[[posed]]`, `[[rigid_axle]]` or `[[beam]]` row's frame's body (a tailgate's frame being its container's body) or a `[[road_wheel]]`'s hub's; where a gimbal axis's `part` comes first on the way up, that joint's child body; a part under none rides the first body. So the hauler's `front`, `rear` and `bed` parts, posed in its frames 0, 1 and 2, ride the tractor, the trailer frame and the bed, and its `tailgate`, hanging under `bed` and posed in the tailgate's frame, rides the bed. Each hull stands where its part stands at rest, in its body's frame.

What gets no hulls is what the rig stretches between two parts: every cylinder's base, end, barrel and shaft, every pinned ram's barrel, rod and sleeve, every telescope's stages, a `[[rocker_link]]`'s rocker and link, a chain's link, everything hanging from them, and the hoses' segment part. Everything else drawn gets hulls, the inside of a cab with it, which a player should not stand in: `--skip REGEX` leaves out every part whose name, or the name of any part above it, the regular expression finds. On either example you would pass `--skip '^cab_'`, its cab's inside being the parts named `cab_`. `--skip` is also the way out when the fit makes more hulls or points than the game takes.

`--drawn BODY ...` names bodies, by their `[[body]] name`, whose hulls follow the drawn shape. `--skip` and `--drawn` apply to every item of the mod: an item with no body of a `--drawn` name has all its hulls stood plumb, and a name no item has is refused. Otherwise each hull stands plumb down to its body's lowest drawn point, filling whatever a top overhangs: right for a chassis, which its tracks or tyres stand on the ground, and wrong for a body that turns far from rest, such as a bucket or a boom, whose hollow under a top plate would be filled and stood on once it turns. The fit leaves out of each body's top every feature narrower than about 30 cm, a post, a mirror, a lamp, a handrail, but keeps a wall standing on what is under it, such as a blade or a bed's side.

What it leaves to you: it fits the rest pose only, so a part a script turns, a wiper or the seat's sprung part keeps the hulls it had at rest on its body, and belt shoes and track wheels have hulls where they stand at rest on the body they hang from. Nothing tells you whether the surface walks well but walking on it: try it in the game, and run the tool again with another `--skip` or `--drawn` where a player meets something they should not.

Where the `[[tailgate]]` names its `part`, the game also keeps the surface without the hulls of that part, which a machine with its gate taken off carries.

The examples' `dozer.walk.toml`, `hauler.walk.toml`, `truck.walk.toml`, `large_loader.walk.toml` and `crawler_excavator.walk.toml` were made by the game's own fitter, `tools/walk_fit.py`, from a run of the game; `tools/mod_walk.py` is the same fitting code run on the model at rest. On the hauler with `--skip '^cab_'` it fits hulls to the same parts on the same bodies as the committed file, 465 hulls against its 463.

### The far copy

`[model] coarse` names the model's far copy, a binary `.coarse` file beside the item made from the exact `.mesh` it belongs to: two lighter versions of each part of the model, simplified to within 1 cm and 5 cm of it, which the game draws when the machine is far away and in the sun's shadows. It is optional. Without one the game draws the full model at every distance, which looks the same and costs more to draw, the more so the heavier the model and the more of the machines are on the site: the crawler dozer's model has 221,434 triangles, its far copies 77,342 and 15,340.

`tools/mod_coarse.py` in this zip makes it. From the folder the zip unpacked into:

```sh
uv run tools/mod_coarse.py path/to/your_mod
```

For every item of the mod whose `[model]` names a `file`, it makes that `.mesh`'s far copy and writes the file `[model] coarse` names, or `<mesh name>.coarse` beside it where `[model]` names none, `dozer.mesh` to `dozer.coarse`, in which case add `coarse = "<that name>"` to `[model]` yourself, as it tells you. Items that share a `.mesh` share its far copy, under each name they give it, and each draws from it only the parts it draws near, its `leave_out` holding far off too, as the example's bucket does. It refuses, with the reason and writing nothing for any item, a `[model] coarse` that is not a plain `.coarse` file name, a `.mesh` that is not a packed model and a far copy over the game's 8 MB. Run it again after every `tools/mod_build.py` run: a far copy carries a code worked out from its `.mesh`'s bytes, and the game refuses the whole mod when the far copy was made from a `.mesh` that has changed since.

It needs uv, as `tools/mod_walk.py` does, and a C++ compiler the first time it runs. The library that simplifies the model, meshoptimizer, is published only as source code, so on the first run uv compiles it on your computer, which with the downloads took under a minute on a Mac, and then keeps it. Install a compiler before that first run: on macOS, Apple's command line developer tools (`xcode-select --install` in Terminal); on Linux, your distribution's C++ compiler (`g++`, in `build-essential` on Debian and Ubuntu); on Windows, Visual Studio's Build Tools with the "Desktop development with C++" workload, though the tool has not yet been tried on Windows. Without a compiler the first run stops with uv's error from building meshoptimizer. `tools/mod_walk.py` needs no compiler, since numpy and scipy come ready built, so a mod without a far copy can still have its walk surface.

The examples' `dozer.coarse`, `hauler.coarse`, `truck.coarse` and `large_loader.coarse` are the same bytes this tool writes from their `.mesh` files.

### The rig file

`[model] rig` names a TOML file that draws what moves on its own over the model: belt shoes running round a loop, the track wheels they turn, hydraulic cylinders stretched between their pins, hoses bent between two parts, an excavator's bucket rocker and link, and road wheels, axles, beams, rams, whole parts and chains placed by what the machine hands them. Every name in it is a part of the model, and each part is posed by one row at most. Its points are in the model's own frame, in metres; `forward` and `up` are the model's, as `[model] axes` says. The examples' `dozer_rig.toml`, a tracked machine's, and `hauler_rig.toml`, a wheeled one's, are complete ones; nothing in this zip writes one for you.

| Table | Keys | Meaning |
|---|---|---|
| `[path]`, required | `points`, 3 to 1024 [forward, up] points, each -20 to 20 m, required; `length`, 0 to 1000, optional and not used | The belt's loop seen from the side, closing from the last point to the first; no two points in a row at one place. |
| `[[track]]`, 1 to 512 | `node`, a part; `side`, 1 the left belt or -1 the right; `phase_m`, -1000 to 1000 m; all required | One shoe: carried round the loop, `phase_m` along it at rest, by its belt's travel. It keeps its own place across the machine. |
| `[[wheel]]`, up to 128 | `node`, a part; `side`, 1 or -1; `radius_m`, 0.01 to 5 m; all required; `carrier`, true or false, false | A track wheel, spun at its own place by its belt's travel over its radius. A carrier is a top roller, which gathers dirt from the belt rather than the ground. |
| `[[cylinder]]`, up to 64 | `base`, `end`, `barrel`, `shaft`, parts, and `barrel_length_m`, 0 to 20 m, and `pin_axis`, a unit [x, y, z] in the base's frame; all required | A hydraulic cylinder: the barrel stands at the base part's origin aimed at the end part's, the shaft at the end's aimed back, stretched by their distance less the barrel's length. Four different parts. |
| `[[hose]]`, up to 64 | `anchors`, two parts; `points`, 2 to 64 [x, y, z] points within 20 m; `weight_min`, `weight_max`, -20 to 20; `inverse0`, `inverse1`, 16 numbers each, -1000 to 1000; all required; `radius`, 0.001 to 0.5 m, 0.015 | A hose between two parts drawn as a skinned part (the item file's `[[hose]]` is another, see "Hoses"): each point at rest is carried by the two anchors' motion, blended from the first's to the second's as the point's x runs from `weight_min` to `weight_max`. `inverse0` and `inverse1` are the inverses of the anchors' poses at rest, column by column. Each segment is drawn as the `[hoses] segment` part. |
| `[hoses]` | `segment`, a part with something drawn, 1 to 64 bytes | The part drawn as each hose segment; `"hose_segment"` where left out. Needed only with hoses. |
| `[[rocker_link]]`, up to 64 | `rocker`, `link`, `carrier`, parts; `lug`, [y, z] within 20 m; `length`, 0.01 to 20 m; all required | An excavator's bucket rocker and link, solved in the rocker's parent part's own y-z plane, turned about that part's own x whatever `[model] axes` says: the rocker turned on its own place and the link from the rocker's free pin to the lug, the point [0, y, z] in the carrier part's own axes, `length` from pin to pin. The link hangs from the rocker, its origin the free pin at rest, and both are modelled unturned in the parent's axes; the carrier, the part holding the lug, is neither of them nor hangs from them, and neither the carrier nor the rocker's parent is or hangs from a part a `[[cylinder]]`, `[[pinned_ram]]`, `[[telescope]]` or `[[driveshaft]]` row or a `[[tp_linkage]]`'s link or guide draws, nor the rocker or link of a `[[rocker_link]]` row after it, since those are placed after the rocker; and no `[[tp_linkage]]` row's `arm`, or its `lug`'s parent, is or hangs from the rocker or the link, since the linkage is solved before them. Both are placed before the rams, so a ram rod hung from the rocker follows it. |
| `[[road_wheel]]`, up to 64 | `part`, required; `wheel`, 0 to 63, or `wheels`, two different ones, exactly one of the two keys; `half_turn`, true or false, true | A road wheel, drawn as modelled at the hub `wheel` turned half round about its up, turned by `[model] axes`, carrying the wheels' dirt; it spins about the machine's left-right line. With `half_turn = false` it is drawn in the hub's own frame, which faces backward: for a wheel modelled that way, as the game's loaders' are. With `wheels = [a, b]` the one part is drawn at the middle between the two hubs, turned as hub `a` turns: a roller's drum over its two halves. |
| `[[rigid_axle]]`, up to 64 | `part`; `wheels`, two different hubs; `frame`, 0 to 63; all required | A rigid axle, drawn as modelled at the middle of its two hubs, turned by `[model] axes`, the machine's left from the first hub to the second and its forward the frame's forward. |
| `[[beam]]`, up to 64 | `part`; `frame`, 0 to 63; `at`, [x, y, z] within 20 m; `axis`, a unit [x, y, z]; `angle`, 0 to 63; all required | A walking beam, drawn as modelled at `at` in the frame, turned by `[model] axes` and about `axis` by the angle; `at` and `axis` are in the frame's axes, the item's. |
| `[[pinned_ram]]`, up to 64 | `barrel`, `rod`, parts, required; `frame`, 0 to 63, required without `across` or `along`; `sleeve`, a part, none; `up`, `"x"`, `"y"` or `"z"`, `"y"`; `across`, `"x"`, `"y"` or `"z"`, none; `along`, `"x"`, `"y"` or `"z"`, none; `rod_on`, a part, none | A ram drawn whole between its pins with no stretch: the barrel at its own place on its parent looking to the rod's, the rod at its own looking back and the sleeve half way, the frame's `up` axis their up. With `across`, the axis of the barrel's parent its pins turn about, their up is instead the line from the barrel's pin to the rod's crossed with that axis, standing across both, so a ram that swings past upright, as an excavator's boom rams do at full raise, keeps its roll where a fixed up would turn it half round; such a row has no `frame` or `up`. With `along`, their up is that axis of the barrel's parent itself, as the game's rock claw rolls its jaw rams; such a row has no `frame`, `up` or `across`. With `rod_on`, the rod's pin rides that part, where the rod's own place stands on it as modelled, rather than the rod's parent: a ram whose rod the model hangs from another part than the one it works, as the claw's jaw rams hang from its rotor. The barrel and the rod do not hang from one another, and `rod_on` is none of the ram's parts and hangs from none. |
| `[[telescope]]`, up to 64 | `parts`, 2 to 16 parts, the stages base first; `from`, `to`, 0 to 63, two different frames on bodies; `stage_len`, 0.001 to 20 m; all required | A telescopic ram's stages drawn between frame `from`'s point and frame `to`'s, as the game's tipping trailer draws its tip ram: each stage `stage_len` long, spread from `from` along the line by what the drawn-out ram leaves past one stage, the first at `from` and the last ending at `to`, each looking at `to` with `from`'s y its up. Its frames are `{ body, at }` points, not a `{ tailgate }`. |
| `[[posed]]`, up to 64 | `part`, `frame`, 0 to 63, required; `hide`, 0 to 63, none | A part drawn whole as modelled in the frame, turned by `[model] axes`, and with what hangs from it not at all while the word `hide` is set. |
| `[[driveshaft]]`, up to 64 | `tube`, `slip`, parts; `wheel`, 0 to 63; `ratio`, -100 to 100; `frame`, 0 to 63; all required; `stubs`, up to 8 parts, none; `up`, `"x"`, `"y"` or `"z"`, `"y"` | A driveshaft turned by a wheel: each stub turned where it is modelled about its own +z, and the sliding middle's `tube` and `slip` each at its own place on its parent looking at the other's, the frame's `up` axis their up, turned about that line, the tube one way and the slip the other. The turn is the hub `wheel`'s drawn spin times `ratio`. The tube and the slip do not hang from one another. |
| `[[tp_linkage]]`, up to 64 | `arm`, `lug`, `crank`, `link`, `dogbone`, `dog_front`, `dog_lug`, `guide`, parts, and `frame`, 0 to 63; all required | A wheel loader's TP linkage on its arm, solved in the arm's up-and-forward plane from where `lug`, the bucket's pin, stands: the bellcrank `crank` and the dog-bone `dogbone` turned on the arm about its x before what rides them is placed, so a ram rod hung from the crank follows it, and the long `link` and the `guide` link each turned at its pin, about the frame's x alone, to the dog-bone's pin it meets. Each piece's origin is its pin: the crank, the dog-bone and the guide link hang from the arm, the long link from the crank, and `dog_front` (the guide link's pin) and `dog_lug` (the bucket's pin) from the dog-bone; the lug hangs from what holds the bucket, never the arm or the linkage. |
| `[[chain]]`, up to 64 | `part`; `lines`, 1 to 64 indices from 0 to 63; `pitch`, 0.01 to 5 m; `frame`, 0 to 63; all required; `across`, `"x"`, `"y"` or `"z"`, `"x"`; `hide`, 0 to 63, none | A chain: the part, one link `pitch` long along its +z, drawn along each segment of each line, stretched to the segment and every other one turned a quarter, the frame's `across` axis its up; none while the word `hide` is set. |

`[[road_wheel]]`, `[[rigid_axle]]`, `[[beam]]` and `[[posed]]` draw their part as it is modelled, at a place the machine hands them in the item's axes, the part turned by `[model] axes` as the whole model is: a part stands as it does on the model at rest, and a wheel modelled with its axle along the machine's left-right line spins about that line. `[[cylinder]]`, `[[pinned_ram]]`, `[[telescope]]`, `[[chain]]` and the driveshaft's middle lay their part along a line by the part's own +z, whatever `[model] axes`. The last nine rows draw by what the machine hands them by number, each from 0:

- frames: the item's `[model] frames`, in their order;
- hubs (`wheel`, `wheels`): the item's wheels in the order it adds them, a `[[track_pair]]`'s stations first, then each body's `[[axle]]` rows, the bodies in the order of their first `[[axle]]` row and each body's rows in the file's, the right wheel (-x) of each pair before the left, so the game's articulated hauler's front right is 0 and its rear left 5, and the wheel loader's front right 0 though its front axle is on its second body; a `[[driveshaft]]` reads the hub's drawn spin;
- angles: each `[[bogie]]`'s two walking beams, the right then the left, each the negative of the beam's rock, whose front end rises with it, so a `[[beam]]` turning about [1, 0, 0] lifts the front end as the beam does; then the oscillating `[[axle]]`'s roll, its left wheel up positive, so a `[[beam]]` at the axle's pin turning about [0, 0, 1] rolls the axle as the machine rolls it;
- lines: the `[[tailgate]]`'s two chains, the right then the left;
- words: 0 is set while the `[[tailgate]]` is taken off.

A row that names a number the item does not hand refuses the mod, naming the row, the part and what the item hands. The hauler example draws its two halves, bed, tailgate, wheels, axles, beams, rams and chains by them, the game's own hauler's rig file unchanged, its frames 0 the tractor at the ground under the hitch, 1 the trailer frame there, 2 the bed at its tip hinge, 3 the trailer frame and 4 the tailgate.

A rig file with belt shoes has a `[path]` and at least one shoe; one without a `[path]` has no belt. Without a rig file, or with one without a belt, the game draws plain tracks of its own on a tracked item.

## Sounds

A sound is a `.wav` file: uncompressed 16-bit PCM in one channel (mono), at a sample rate of 8000 to 96000 Hz, between 0.05 and 60 seconds long, and at most 4 MB, which at 48000 Hz is 43.7 s, so a longer sound is recorded at a lower rate. The game plays it at 48000 Hz, resampling it from its own rate. An item's voice rows may name at most 64 files, each counted once however many rows name it, and at most 16 MB together. A loop, an engine sample or a track bed, should run round with no seam: its end flows into its start.

## Pictures

The game takes its own picture of every item: your item alone on flat sand at noon, seen from the front and its left, the same view for every mod. The forward station's card shows it, and when you publish, the Workshop thumbnail is that picture of the mod's first item, the first `[[item]]` in `mod.toml`, so put the machine you want shown first. You do not make either picture, and the game draws no picture of yours: a `.jpg` in the mod's folder is ignored like a readme, shown nowhere and uploaded nowhere.

## Limits and troubleshooting

A refused mod's line is on the Mods page and in the log. It names the file and the key. An inactive mod's line is there too; it is no fault of the mod. The ones you are most likely to meet:

| The line says | It means |
|---|---|
| `mod.toml: written for mod format 1, this game reads 2` | `format` must be 2. A mod of format 1 was made for an earlier version of the game, and its item files must be written again in this format. |
| `unknown key 'grain' in [[body]] 'hull' shape[0]` | A misspelt key, or one the table does not take. |
| `unknown key 'format': an item reads name, [scripts], ...` | An item file has its own set of tables; `format` belongs in `mod.toml`. |
| `[[body]] 'hull' mass is missing` | A required key is not there. |
| `[[track_pair]] 'tracks' radius = 3 is outside 0.05..1.5` | A number out of its range. |
| `mod id 'crawler_dozer' is taken: the folder ... has a mod of that id and was read first` | Two mods share an id; the one in the folder named was read first and won. The same for an item id. |
| `needs a newer game: made for build 20263561405, this game is build 20263512248` | Inactive: a preview made on a newer game build. Update the game, or switch to the Steam branch the author made it on; meanwhile your game uses the author's own item if you subscribe to it. In your own mods folder, take `needs_build` out of `mod.toml`. |
| `replaced by version 4, Workshop item 3389021877` | Inactive: you subscribe to two Workshop items of one mod id, such as an author's own item and its preview, and the one named, a higher `version`, is used. Nothing to do; unsubscribe from the one you do not want. If the item named is refused, nothing of the mod loads: unsubscribe from that item, usually the preview, and press RELOAD. |
| `the same version 3 as Workshop item 3389021877` | Inactive: two Workshop items of one mod id have the same `version`, and the one named is used: the one without a preview's `needs_build`, or with the lower, else the one read first. So once you publish your mod's own item at the preview's version, its subscribers play your own item. Otherwise, if you are the author, raise `version` in the item that should win, a preview's above the mod's own item's. If the item named is refused, unsubscribe from it and press RELOAD. |
| `mod.toml: item id 'dozer' is the game's own` | Pick another item id. |
| `needs the mod 'crawler_dozer', which is not loaded` | A `[[requires]]` row names a mod that is not installed or was refused itself; install it or see its own line. |
| `needs the mod 'crawler_dozer', which is switched off` | Switch that mod on again on the Mods page. |
| `needs version 2 of the mod 'crawler_dozer', this one is 1` | The installed copy is older than `min_version`; update it. |
| `publish the mod 'crawler_dozer' first, or subscribe to it` | Beside PUBLISH: a mod this one requires is no Workshop item yet. |
| `the mod 'crawler_dozer' is loaded from its preview: unsubscribe from the preview, or publish this as a preview too` | Beside PUBLISH or UPDATE WORKSHOP: a mod this one requires is loaded from its author's preview item, which players on an older game cannot use. Unsubscribe from that preview so its own item is loaded, or publish this mod as a preview. |
| `raise version in mod.toml above 3, the version of the mod's own item, to publish a preview` | Beside PUBLISH PREVIEW: a preview's `version` must be higher than the last one published to your mod's own item, so players who subscribe to both use the preview. |
| `[[body]] 'arm' is no [[joint]]'s child: ...` | Every body but the first hangs from a joint. |
| `[[joint]] 'tilt' parent = 'arm' is neither the root, ... nor the child of a [[joint]] written before this one: ...` | Write the joints in order from the root out. |
| `[[body]] 'pad' hangs from a posed joint and states mass: a posed part is shapes of 'frame', ...` | A posed part's mass, friction and solver are its carrier's; state them there. |
| `[[ram]] 'leg_ram' is on posed joint 'leg' and has relief: ...` | A posed joint goes where its ram puts it and gives to nothing; drop the key. |
| `[[ram]] 'lift_ram' ask = 'blade_lif.value' names no unit: ...` | A signal names a unit row that does not exist. |
| `[[ram]] 'lift_ram' ask = 'blade_lift.val' names no output of [[control]] 'blade_lift': its outputs are value` | The output's name is wrong; the line lists the right ones. |
| `[[ram]] 'lift_ram' has an ask and no pump: ...` | A ram is asked through the pump it draws on. |
| `[[seat]] 'cab' with no [[engine]]: ...` | Every seat has its engine. |
| `[[engine]] 'engine' has neither a seat nor a run: nothing would start it, ...` | An engine is started by its seat's taking or by its `run` signal, such as a panel switch's value. |
| `[[engine]] 'engine' has both a seat and a run: ...` | An engine is started from its seat or by a signal, not both: a seated machine's engine is its seat's. |
| `[[control]] 'lift' is on no [[panel]] of a machine with no [[seat]], [hooks], [s_pins] or [tow_eye]: nothing could work it, ...` | On a machine without a seat, put the control on a `[[panel]]`. |
| `[[panel]] 'box' controls names 'lift', which [[panel]] 'rear' works: ...` | A control is worked from one panel. |
| `[[panel]] 'box' controls names more than one axis or hold: ...` | The Trailer jack keys work one held control at a panel; put another on a panel of its own. |
| `[[control]] 'drive' shows on an axis: ...` | Only a press or a toggle has a line on the seat card. |
| `[[control]] 'legs' has needs and no [[panel]] works it: ...` | `needs` and `prompts` are a panel control's. |
| `[[control]] 'legs' needs = 'engine.runing' names no output of [[engine]] 'engine': its outputs are ...` | A condition names a signal, with or without `not ` before it. |
| `[[control]] 'jack' prompts[0] text must be an array of two lines, an axis's in its ends' order, ...` | An axis's prompt says each end; any other control's says one line. |
| `[[seat]] 'cab' on a machine with no [[track_pair]], [[wheel_drive]], [[road_drive]] or [[motor]]: ...` | A seat drives its tracks or its wheels: on `[[wheel]]` rows, through a `[[motor]]`. |
| `[[seat]] 'cab' pedals on a machine whose drive is not its [[motor]] rows alone: ...` | A wheel or road drive's `throttle` and `brake` are its pedals; drop the key. |
| `[[seat]] 'cab' pedals throttle = 'drive' names no [[control]]: ...` | Name the axis control the driver pushes, not the value a script makes of it. |
| `[[wheel]] beside [[axle]]: an item stands on [[wheel]] rows or on the older rows, [wheels], [[axle]], [[bogie]], [[track_pair]], their drives and [tow_eye], not both` | See "Two kinds of running gear". |
| `[[track]] 'left_track' path names 'left_road_a', on a tyre mount: a track's station is a strut` | A track's wheels are on struts. |
| `[[wheel]] 'drum_left' drum beside = 'drum_right', whose own beside is left out: a drum's two halves name each other` | Give each half the other's name; one copied by `like` states its own `drum`. |
| `[[exciter]] 'drum_shaft' on names 'rear_left', a [[wheel]] with no drum: an exciter's wheel has a drum` | Give the wheel a `drum`, or leave it out. |
| `[[diff]] 'rear' in = 'front_left', a [[wheel]]: a wheel is a leaf, which turns nothing` | A wheel or a track is where a shaft ends: give the row a shaft of its own as its `in`. |
| `[[gear]] 'box' out = 'prop' turns nothing: a shaft ends in a [[wheel]] or a [[track]], or is the in of a row` | A shaft goes on down to a wheel or a track. |
| `[[brake]] 'service' on = 'left_road_a', a wheel in [[track]] 'left_track''s path: it turns with its track, which is the shaft` | Name the track, not its wheel. |
| `[[frame]] 'pod' is free with no [[wheel]] under it: a free frame turns by its wheels' loads` | A free frame carries a wheel, or a frame that carries one. |
| `[[jaw]] 'rock' onto = 'side' names no [[belt]]: nothing takes what it chews` | A jaw chews onto one of the item's belts. |
| `[[track_pair]] 'tracks' with no [[hydrostatic_drive]]: ...` | Every track pair has its drive. |
| `[[joint]] 'blade_mount' axis 'level' is set = true and the item has no [scripts] step: ...` | A set axis stands where the step script sets it. |
| `[[belt]] 'main' and no [scripts] step: its step script runs it (Belt:run), so nothing would ever start it` | A belt runs at its step script's share. |
| `[[belt]] 'main' loop = 'side' names no [loop.side] of crusher_rig.toml` | The rig file has no such loop. |
| `[[belt]] 'main''s [loop.main] has no "drive" support the loop's points run onto the wrap of: ...` | The head pulley is the `"drive"` support, and the loop's points run onto it along the top run. |
| `[[intake]] 'chamber' has no onto, so nothing takes what it holds: an intake lays onto a belt` | Name the `[[belt]]` it lays on. |
| `[[intake]] on an item with no [scripts] step: its step script runs it (Intake:run), so nothing would ever start it` | An intake takes at its step script's share. |
| `[[jaw]] on an item with no [scripts] step: its step script runs it (Jaw:run), so nothing would ever start it` | A jaw works at its step script's share. |
| `[[shaker]] on an item with no [scripts] step: its step script runs it (Shaker:run), so nothing would ever start it` | A shaker shakes at its step script's share. |
| `unknown key 'region' in [[jaw]] 'rock'` | Since the shaker came, a jaw has no region and no hop: the box its rocks are kicked in is a `[[shaker]]`'s `at`, `half` and `also`, the kick its `hop_mps`, `hop_s`, `hop_spin` and `hop_in`, and the rock drawn in the jaw its `draw` table's `fixed_top`, `fixed_foot`, `swing_top`, `swing_foot`, `stroke_s`, `parts` and `least_m3`. |
| `[[value]] 'shaft' on an item with no [scripts] step: its step script sets it (Value:set), so it would stand at 0` | A value is what the step script sets. |
| `[[body]] 'frame' shape[18] passes grains and has no grains = true: ...` | A box that passes the grains where the machine is simulated rests them on another player's game, so it is one the grains meet. |
| `[[body]] 'frame' shape[18] radius = 0.04 rounds past the box's least half extent, 0.03 m` | A box's edges round within its thickness. |
| `[[body]] 'jack' hangs from a posed joint and states gripped: ...` | A posed part is its carrier's body: say it on the carrier. |
| `[[jaw]] 'rock' draw swing = 'swing_jow' names no part of wheeled_crusher.mesh (its parts: ...)` | The part's name is not in the model. |
| `crawler_dozer.toml: [[body]] 'hull' part = 'body' names no part of dozer.mesh (its parts: ...)` | The part's name is not in the model; the line lists the model's parts. |
| `dozer.mesh: not a packed mesh (no DIGM): build it with tools/mod_build.py` | `[model] file` names something that is not a packed model. |
| `[model.paint] hood names no paint area of dozer.mesh` | No material in the model is named `slot:hood`. |
| `dozer.coarse: made from another mesh (stale) ...` | The far copy belongs to another version of the model. |
| `hauler_rig.toml: [[posed]] part 'tailgate' frame = 4: the item hands 4 frames, ...` | A rig row names a frame, hub, angle, line or word the item does not hand; see "The rig file". |
| `engine.wav: 2 channels: a mod's sound is mono` | Save the sound as mono 16-bit PCM. |
| `the voice rows name 70 WAV files: an item's voices have at most 64` | Use fewer recordings. |
| `my_mod.luau:3: Expected identifier when parsing expression, got '='` | The script does not compile; the line is given. |

A script that stops does not refuse the mod: the log has its line, `mod <id>: script <file> stopped, ...`.

What is not possible yet:

- One of each: one driver's seat, one engine, one pump, at most 4 panels of 8 controls, 24 toggles on them together, one drive of the older rows' three, one select, one grade hold, one hitch, one winch, on the first body, one deck, on its one body, one screen, one driver, one of each voice but up to 4 loop voices, one body with a cut face, at most 2 belts, at most 4 intakes, at most 4 shakers and one jaw.
- A belt carries loose material alone: a stone on it is a body the belt does not move, and nothing but its container and its intakes lays on it yet. An intake takes loose material alone and lays it on a belt: a stone in its box is a body it leaves, and it has no hold of its own and throws nothing.
- On the older rows, tracks come as one pair, the two belts mirrored, on a rigid frame, the game's dozer's, driven by a hydrostatic drive whose range caps the levers' stroke, with no sprung track stations; wheels come in mirrored pairs on rigid axles or walking beams, sprung as the game's wheeled machines are; a wheel steers only on a road drive's first axle, both of its wheels at one angle, the game's truck's, and any other wheeled machine steers by an articulation; a road drive's axles are the machine's first wheels, and its steer is the input's or a signal's, never a ram's or a script's. The running gear's rows have none of these limits, and limits of their own (see "What the running gear does not do yet").
- A gimbal's ram axes and an articulation stand at 0 at rest, the pose the file draws; only a hinge or a slider takes a start.
- A posed part is a shape of its carrier and nothing else: no joint the physics works hangs from it, and its contacts read as its carrier's.
- A passenger seat faces the item's forward on its body, and rides as a drawn figure only: it has no controls, and a passenger cannot drive, work or brake the machine.
- A machine without a seat is not offered at the station but as an attachment, with `[hooks]` or `[s_pins]`, or as a trailer, with a `[tow_eye]`. Nothing carries a mod machine that has no seat, and nothing tows one but by its `[tow_eye]`.
- A trailer has no seat of its own, and a `[[hitch]]`'s `takes`, which its `like` is asked against, keeps it off neither that pin's Hitch nor the game's machines' pins: it decides what the station shows and what a site may start coupled, as for the game's trailers. A trailer's jack is its own rows and starts at its slider's `start` however the trailer is built: built coupled on a pin, the example's script winds it home over its first three seconds. A machine without a seat is heard by its voice rows as a seated one is; one with none, as the example trailer, is silent.
- No textures: a model's colours are vertex colours under the game's material slots and the paint colours.
- A script's own variables are neither saved nor seen by other players, nor by the item's other scripts: a load or a join starts the scripts again, a hand-over the step script. A `[[value]]` is how a script's state is saved, sent to other players and shared with the item's other scripts.
- A script reads its own machine alone and cannot push its bodies: what moves the machine is its rams, tracks and the physics.
- A condition reads one signal against 0.5; a prompt's text is the mod's own English, which the game's languages translate only where its catalogue holds the same words. A toggle starts off, and nothing but a player's Use or ask or the step script's `machine.latch` latches one.
- A mod you got from a host is used in that game only and is not added to your mods.
- Mods are read when the game starts and again by RELOAD on the Mods page, never while a site is open.
