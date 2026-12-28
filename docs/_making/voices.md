# Voices

## Voices

A machine is heard through the game's own mixer voices, the same ones its own machines play: a synthesized engine with your recorded loops over it, a pump's whine and relief valve, the tracks' hits and beds, klonks, a pinned bucket's clonks, wiggles and slams, a tipping bed's klonks, loops and steel floor, an arm's hydraulic loops, a truck's jolts, its driveline, air brake and parking brake, a horn, and recorded loops of your own. Each voice is a row, one of each kind a machine but up to four loop voices, on a machine with a seat or without one, the horn alone needing the seat its player sounds it from. A machine with no voice rows is heard only rolling and scraping. The render script tells the engine voice how hard the machine works, the klonk when to sound and each loop voice how loud to play (see "Scripts"); the bed and jolt voices hear the machine itself, as the game's articulated hauler is heard. The WAVs each row names are plain `.wav` names beside the item, 5 to 64 bytes; "Sounds" gives their format and caps.

A figure a voice row leaves out keeps the mixer's own default.

### `[[engine_voice]]`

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

### `[[pump_voice]]`

The pump's whine off its `ask`, and its relief valve's hiss off its `stall`, heard on the game that simulates the machine.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `pump` | the pump's name | required | |
| `whine` | true or false | true | false hears the relief valve alone and no whine, as the game's hauler, whose tip rams are heard by its bed's loops. |
| `relief` | `{ file, gain = 0 to 20, pitch = 0.1 to 4 }`, each optional | the game's own relief valve | The relief valve's loop, its level over the game's relief level (1) and the rate it plays at (1). |

### `[[track_voice]]`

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

### `[[klonk]]`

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

### `[[horn]]`

The horn, sounding while its hold control is held, a tap sounding at least a short blast. It sounds whether or not the engine runs, as the game's horns do, while every other control waits for the engine. With no `control` the game's own Horn binding sounds it from the seat, on the player's Horn key. It needs the item's `[[seat]]`: a horn sounds only the machine its player sits in.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `control` | a hold control's name | the game's Horn | |
| `file` | a WAV name | required | The horn's take. |
| `release_s` | 0.05 to 60 s, before the take's end | required | Where the take's own release begins: a hold past it loops the take's body, and the let-go plays the release. |
| `pitch` | 0.5 to 2 | 1 | The take played at this share of its own speed and pitch. |

### `[[bed_voice]]`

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

### `[[jolt_voice]]`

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

### `[[ram_voice]]`

An arm's hydraulics: one loop while a ram's joint goes up and another while it comes down, each louder the faster it moves over the ram's full lever rate, from a twentieth of it, as the game's wheel loaders' boom; with a flipper pinned on a `pinned` klonk's bracket, the flaps' swing too, the faster of the two heard. It plays on every game, a watching one off the joint's streamed angle. A tipping bed's loops are its `[[bed_voice]]`'s, so a machine has one or the other.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `ram` | a ram's name | required | The ram whose joint's rate it plays by. |
| `hydraulic_raise`, `hydraulic_lower` | WAV names, at least one | none | The loops while the joint rises and while it comes down. |
| `hydraulic_gain` | 0 to 20 | 0.04 | Their level at a full lever's rate. |

### `[[loop_voice]]`

A recording played round as recorded, from its start, at its `gain` times the share the render script plays it at (`Voice:play`), eased over its `ease_s`, silent until it is played: the game's crusher's rock crushing and its rock in the jaw are two. Up to four on a machine. It plays on every game alike, since the render script runs on each.

| Key | Type and range | Default | Meaning |
|---|---|---|---|
| `name` | id, no other voice row's | required | What `machine.voice` finds it by. |
| `file` | a WAV name | required | The loop. |
| `gain` | 0 to 20 | 1 | Its level at a share of 1. |
| `ease_s` | 0.01 to 10 s | 0.3 | How long its share takes to come most of the way to what the script last played. |
| `start` | `{ file, gain, fade_s }` | none | A take played once each time the script's share rises from 0, before the loop: a WAV name, required, its own level (0 to 20, 1) and the seconds at its end over which it crossfades into the loop (0 to 10, 0.2). |

With a `start` the voice comes in at once at the script's share, the loop silent until the crossfade. Played at 0 before the take has ended, the take runs on and fades away over `ease_s` with the voice; played again, it starts from its head. The game's roller's exciter spinning up into its compacting loop is one.

### `[[drive_voice]]`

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
