# Bodies, Joints and Planes

## Bodies `[[body]]`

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

## Joints `[[joint]]`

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

## Planes `[[plane]]`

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
