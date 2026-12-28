# Limits and Troubleshooting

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
