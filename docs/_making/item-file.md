# The Item File

## The item file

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

### Signals

A unit row that produces values has named outputs, and another row's input names one as a signal, `"<unit>.<output>"`, such as `"blade_lift.value"` or `"drive.push"`. An input that takes a signal also takes a plain number, a constant, within that input's range. Each row's section lists its outputs, and "Signals and their order" below says when each is written in a tick.

A condition is a signal that stands or does not: `"<unit>.<output>"` stands while the signal is at 0.5 or over, and `"not <unit>.<output>"` while it is under, such as `"engine.running"` or `"not switch.value"`. A panel's controls' `needs` and `prompts` and a panel's `lead` take one. On another player's copy of the machine it reads what the copy has: a toggle's latch, the engine's `running` and `rpm`, and a `[[value]]`, as the machine's owner streams them.

```toml
[[ram]]
name = "lift_ram"
joint = "lift"
pump = "pump"
ask = "blade_lift.value"
```
