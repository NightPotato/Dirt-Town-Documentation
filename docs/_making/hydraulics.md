# Pump, Rams, Steers and Roll Springs

## The pump `[[pump]]`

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

## Rams `[[ram]]`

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

## Steers `[[steer]]`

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

## Roll springs `[[roll_spring]]`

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
