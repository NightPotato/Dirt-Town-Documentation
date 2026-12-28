# Dirt Town Mods

A mod adds machines to Dirt Town, built from a few rigid bodies on joints, with every other part one row of a TOML file and up to three small Luau scripts for behaviour.

The guide is a docsify wiki in [`docs/`](docs/README.md), split by topic (start at [`docs/_sidebar.md`](docs/_sidebar.md) for the contents).

| Folder | What it holds |
| --- | --- |
| [`docs/`](docs/README.md) | The guide: playing, sharing, making a mod, scripts, models, reference |
| [`examples/`](examples/) | Ten example mods: crawler dozer, articulated hauler, flatbed truck, wheel loader, crawler excavator, tipping trailer, wheeled crusher, drum roller, semi trailer, running gear |
| [`tools/`](tools/) | `mod_build.py` (pack a model), `mod_coarse.py` (far copy), `mod_walk.py` (walk surface) |

To read it as a site, serve `docs/` with any static server (for example `python -m http.server -d docs`) and open it in a browser; docsify loads from a CDN.

`README.full.md` is the single-file guide (the developers' own text) this wiki was split from.
