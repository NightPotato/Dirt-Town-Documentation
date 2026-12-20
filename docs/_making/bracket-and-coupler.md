# Bracket and Quick Coupler

## The bracket `[bracket]`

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

### Hooks `[hooks]`

An item with `[hooks]` is an attachment, the other side of the bracket: it stands on the site as a machine of its own, and every bracket's lock switch, the game's loaders' and every item's, pins it on its shaft, draws it home and lets it go, as it does the game's attachments. Beside `[hooks]` an item has `name`, `[[body]]`, `[[joint]]`, `[[ram]]`, `[[control]]`, `[[value]]`, `[scripts]`, `[model]`, `[bucket]`, `[catch]` and `[[recovery]]` alone, the rest being its carrier's (see "What an attachment cannot be yet"). Its first body, the root, is the one the bracket's lock holds; any other body hangs from it on joints as any item's do, and comes with it wherever it goes: pinned, drawn home, let go, respawned and put on at the station, each where its joints stand it. It may have `[[control]]` rows and step and render `[scripts]` of its own: while the bracket pins it, its controls are rows of the carrier's seat, listed on the Controls page in a view under the attachment's name and rebindable there, read in that seat beside the carrier's own; its rams, which name no `pump`, are fed by the carrier's pump and worked by their `ask` or the step script while the carrier's engine runs; and its step script runs on the game that simulates the carrier, each tick right after the carrier's own rams, with `machine.running()` and `machine.rpm()` the carrier's engine's and its `machine.toast` shown to the carrier's driver. With the carrier's engine off every control reads 0 and every ram holds where it stands; let go, every control reads 0, every joint with a ram is locked where it stands, as the game's rock claw's jaws and rotor are, so what falls on it does not turn its joints however hard it pushes, and its step script runs on the game that simulates it; pinned again, the locks come off and its rams take up from where its joints stand. Its positions here are in the coupler's frame, the bracket's, +z forward and +y up with the curl at 0, and not the item's. A site may start a carrier with it pinned: the game's large loader's row or a bracket item's `[[attachment]]` row states `attachment` as the item's id, and the carrier starts with it on its bracket where the game's bucket would hang and, respawned with its tools, takes it on again. At the forward station it is an attachment: ordered alone, worn by a carrier ordered with it, put on a carrier standing there, and sent back, on every bracket whatever its `takes` names, which names only the game's attachments. Let go or set down on the site, it stands as the game's bucket stands, its body's origin on the ground and nothing lifting it clear. A save keeps it pinned on its carrier's bracket, or standing where it was let go, and in a session every other player sees it on the bracket of their copy of the carrier. "Making an attachment" below walks through the example's.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `offset` | [x, y, z] | [0, 0, 0] | Where its body's origin stands in the coupler's frame as it hangs. The game's large bucket's is `[0.0, -0.2191, 0.4069]`. |
| `bar` | [x, y, z] | required | The shaft's place in the coupler's frame its hooks were built to. On a bracket whose shaft stands elsewhere it hangs by its own hooks, moved by the difference. |
| `ear_x` | 0.01 to 5 m | required | How far either side of the middle each ear stands, where the shaft through it is read against its seat. |
| `seat_radius` | 0.005 to 1 m | required | Each hook seat's radius: an ear whose seat holds the shaft within it hangs on the shaft. |

### Bucket `[bucket]`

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

## The quick coupler `[coupler]`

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

### S pins `[s_pins]`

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

### Catch `[catch]`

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
