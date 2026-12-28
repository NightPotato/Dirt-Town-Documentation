# Playing with Mods

## Where the mods folder is

Dirt Town reads your own mods from one folder, `mods`, inside its data folder, beside your saves. The game makes the folder, empty, the first time it starts. For the Steam game it is:

- Windows: `%APPDATA%\Dirt Town\<your Steam account number>\mods`
- macOS: `~/Library/Application Support/Dirt Town/<your Steam account number>/mods`

The demo's folder is `Dirt Town Demo` in place of `Dirt Town`. You do not have to work any of this out: press MODS at the bottom left of the main menu, beside SETTINGS, and the page shows the folder's exact path under FOLDER.

## Installing a mod

1. Copy a mod's folder, the folder that holds its `mod.toml`, into the mods folder. To try an example, copy `examples/crawler_dozer`, `examples/articulated_hauler`, `examples/flatbed_truck`, `examples/wheel_loader`, `examples/crawler_excavator`, `examples/tipping_trailer`, `examples/wheeled_crusher`, `examples/drum_roller`, `examples/semi_trailer` or `examples/running_gear` from this zip, so that you have `mods/crawler_dozer/mod.toml`.
2. Press MODS on the main menu, then RELOAD. The game reads the mods folder when it starts and again at each RELOAD, so a mod copied in or changed while the game runs is read at the next RELOAD; leave a site for the main menu first.
3. Each mod is listed under FOUND as loaded, with its size and its machines under it, as inactive, with the line saying why it is not used, or as refused, with one line saying why. The box at the right of a loaded mod switches it off: it stays listed as off, its machines leave the station and a save's machines of it are kept for when it is back on, as for a mod that is not installed. The game remembers what you switched off. An inactive mod has nothing wrong with it and has no switch: it "needs a newer game: made for build N, this game is build M", a preview made for a game newer than yours, which loads once your game is updated, or it is one of two subscribed Workshop items of one mod id, "replaced by version N, Workshop item M" where the other has a higher `version` and "the same version N as Workshop item M" where both have the same.

Each mod sits in a folder of its own directly inside the mods folder. A folder without a `mod.toml` is ignored. A mod with anything wrong in it is refused whole, none of its machines loaded, and the game goes on without it. A mod's files, the ones the game reads, may hold 256 MB together.

## From the Steam Workshop

Mods are on the Steam Workshop beside the sites. Press BROWSE WORKSHOP on the Mods page, or open Dirt Town's Workshop in Steam, and subscribe to a mod: Steam downloads it, and the next time you are at the main menu it is on the Mods page under FOUND, marked "from the Workshop" with a key to its page, and its machines are at the station. You do not copy anything into the mods folder. When its author updates it, Steam downloads the update and the game takes it at the main menu; a save's machines of a mod that changed stand where they were saved, at rest. Unsubscribe in Steam to remove it: a running game notices at the main menu, when you come back to it or press RELOAD on the Mods page, at the latest when it next starts. A Workshop item that is too large or has too many files is listed as refused with the reason.

If a mod in your own mods folder has the same id as a subscribed one, yours is used, whatever the versions, and the Workshop copy is listed as refused, saying so. If you subscribe to two Workshop items of one mod id, an author's stable item and its preview, the higher `version` your game can read is used and the other is listed as inactive; if the one used is refused, unsubscribe from it to use the other.

## Getting the machines

A mod's machines are at the forward station like the game's own: every player owns every loaded mod's machines without finding or buying them, and a vehicle's delivery and its recovery from the field cost what the game's own vehicles' do, an attachment being free. A machine with a seat is listed as a vehicle. A machine with `[hooks]` is listed as an attachment: ordered alone it is delivered beside the station, and it goes on every machine with a bracket, the game's large wheel loader and every mod machine with a `[bracket]`, which may be ordered wearing it or have it put on at the station, and it is sent back as the game's attachments are. A machine with `[tow_eye]` is listed as a trailer: ordered, it is delivered beside the station standing on its tyres, at what the game's trailers' delivery costs, and it is hitched by backing a pin up to its eye, the game's machines' and every mod machine's with a `[[hitch]]`, and sent back as the game's trailers are. Any other machine without a seat is not offered at the station, and the Mods page lists it as "not at the station".

## Multiplayer

A session plays with the host's mods, file for file. Each loaded mod's line on the Mods page shows its id, its version and a content code, eight hex digits worked out from the files the game reads. When a player joins with mods that differ from the host's, a page lists the host's mods with their sizes and which the player already has, and asks before anything is downloaded. On "download and join" the game gets the rest, a mod published on the Workshop from the Workshop where its latest version is the host's and from the host otherwise, checks each mod as it checks one in your `mods` folder, and plays with exactly the host's set: a mod of yours the host does not have is off for that game, and a mod you got from the host is used in that game only. It is kept under the game's data folder for that game alone and downloaded again the next time you join, and it is never added to your own mods, which are back as they were when you leave.

Hosting a game is how you let friends try a mod you have not published: they get it from you when they join.

## Saves

A save that holds a mod's machine still loads if you remove the mod: that machine is left out, the game tells you so once, and the save keeps its record. When the mod is back, the machine comes back where it was saved. A save keeps, and every other player's game is sent, where the machine's first body stands, every joint axis's position, each articulation's two turns, each bogie's two beams, an oscillating axle's roll, a road drive's front wheels' steer, each `[[value]]`, each moving `[[frame]]`'s place, the panels' latched toggles, the engine, the seat's revs and speed, the parking brake, the tailgate and what is on its hitch, so a machine saved steered, tipped and laden comes back so, and another player sees it so. If a mod's machine changed the number of its bodies, its joints' names, kinds or bodies, its articulations, bogies, oscillating axle, road drive, belts, values or frames, or whether it has a seat, tracks, a hitch, a tailgate, a bracket, a coupler or a tow eye since the save, it stands where it was saved with every joint at its rest position.

## What a mod can do

Mods are other people's files, so the game treats them carefully. A mod's files are data the game checks key by key, and its scripts run in a sandbox: a script can read its own machine, ask its own rams, set its own joints, turn its own model's parts and tell its own sounds how hard the machine works. It cannot open files, reach the network, read a clock, change the ground, or reach other machines or players. A script that errors, or uses more than its share of time or memory, is stopped for good with one line in the game's log, and its machine goes on without it.

The game's log is a file under the `log` folder beside the `mods` folder.
