# The Folder, Ids and mod.toml

## The folder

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

## Ids and names

A mod's id and each item's id are 1 to 32 characters of `a`-`z`, `0`-`9` and `_`, starting with a letter, and not ending in `_` followed by digits (the game names a second machine of a kind `kind_2`). A save keeps a machine under its item's id and its mod's id, so change neither once players have saves: to a save, an item whose id or whose mod's id has changed is a mod that is not loaded, its machine left out with "Left out, its mod is not loaded" and its record kept for a later save, as under [Saves](_general/playing-with-mods.md?id=saves). There is no alias that maps an old id to a new one. An item's id may not be one of the game's own machines or attachment words, such as `dozer`, `bucket` or `none`, nor an item of another loaded mod. Mods are read in their folders' name order, and of two mods of one id the one read first is loaded and the other refused, "mod id ... is taken". Two subscribed Workshop items of one mod id are the exception: the game picks one by their `mod.toml` files before it reads either, the one with the higher `version`, or where the versions are equal the one with the lower `needs_build`, a stable item before its preview, else the one read first, and the other is inactive, "replaced by version N, Workshop item M" or "the same version N as Workshop item M". The other is never read, so if the one picked is refused, as when it requires a mod you do not have, nothing of that mod loads: unsubscribe from the refused item, usually the preview, and press RELOAD to use the other. So an author can keep two Workshop items of one mod, a stable one and a preview with a higher `version`, and a player subscribed to both plays the preview where their game reads it and the stable one where it does not. A Workshop copy never replaces a mod of the same id in your own mods folder: it is refused, as under [From the Steam Workshop](_general/playing-with-mods.md?id=from-the-steam-workshop). A game loads at most 256 mods: beyond that, those last by mod id are refused.

The names of bodies, joints, gimbal axes and unit rows inside an item follow the same rule. Bodies have names of their own, joints have names of their own, and every unit row (`[[ram]]`, `[[steer]]`, `[[roll_spring]]`, `[[track_pair]]`, `[[wheel]]`, `[[frame]]`, `[[track]]`, `[[motor]]`, `[[gear]]`, `[[diff]]`, `[[clutch]]`, `[[brake]]`, `[[exciter]]`, `[[seat]]`, `[[control]]`, `[[filter]]`, `[[engine]]`, `[[pump]]`, `[[hydrostatic_drive]]`, `[[wheel_drive]]`, `[[road_drive]]`, `[[grade_hold]]`, `[[hitch]]`, `[[container]]`, `[[tailgate]]`, `[[intake]]`, `[[shaker]]`, `[[jaw]]`, `[[value]]`) has a name no other unit row of the item has.

## mod.toml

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
| `version` | whole number, 0 to 2147483647 | 1 | The mod's own version, shown on the Mods page. Raise it to update your Workshop item. Of two subscribed Workshop items of one id, the higher version is loaded (see [Ids and names](_making/folder-and-mod-toml.md?id=ids-and-names)). |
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
