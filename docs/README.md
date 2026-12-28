# Dirt Town Modding

A mod adds machines to Dirt Town. A mod's machine is built from a few rigid bodies on joints, and every other thing it has, its engine, hydraulic pump and rams, tracks or wheels and their drive, steering, seat and controls, grade hold, bed, hitch, winch, model, lamps and sounds, is one row of its file that adds that part. Rows pass values to each other by name, and the machine's own behaviour, what makes it this machine and not another, is up to three small Luau scripts.

The ten examples, eight of them the game's own crawler dozer, articulated hauler, pickup truck, large wheel loader, excavator, tipping trailer, wheeled crusher and single-drum roller written as mods and two of machines of their own, a tractor unit with its semi-trailer and three machines on the running gear's rows, and three tools for a mod of your own (`tools/mod_build.py`, which packs a 3D model, `tools/mod_coarse.py`, which makes the packed model's far copy, and `tools/mod_walk.py`, which fits to it the walk surface a player on foot stands on) sit beside this folder, in `examples/` and `tools/`.

## Where to Start

* **Playing:** [Playing with Mods](_general/playing-with-mods.md), then [Sharing a Mod](_general/sharing-a-mod.md).
* **Learning by example:** [The Examples](_examples/examples.md).
* **Making your own:** [The Folder, Ids and mod.toml](_making/folder-and-mod-toml.md), then [The Item File](_making/item-file.md); add parts one row at a time from the *Making a Mod* pages in the sidebar.
* **Scripts and models:** [Scripts](_scripting/scripts.md), [Models](_assets/models.md).
* **Something refused or wrong:** [Limits and Troubleshooting](_reference/limits-and-troubleshooting.md).
