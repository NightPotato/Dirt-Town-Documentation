# Containers, Belts, Jaws, Tailgate, Winch and Deck

## The container `[[container]]`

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

## The belt `[[belt]]`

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

## The intake `[[intake]]`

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

## The shaker `[[shaker]]`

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

## The jaw `[[jaw]]`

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

## The tailgate `[[tailgate]]`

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

## Recovery points `[[recovery]]`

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

## The winch `[winch]`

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

## The deck `[deck]`

A flat deck that carries, as the game's truck's does: a dirt bike nobody rides that stands with a tyre on the deck's body is loosened onto it as the machine's load and rides there as a loose body. The table's presence is the deck; a machine without it carries nothing. One a machine, on one body. The machine's `[[container]]`, a bed of dirt, is another thing.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `body` | a body's name | required | The body that is the deck. |

```toml
[deck]
body = "chassis"
```
