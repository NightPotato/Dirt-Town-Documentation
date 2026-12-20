# Sounds and Pictures

A sound is a `.wav` file: uncompressed 16-bit PCM in one channel (mono), at a sample rate of 8000 to 96000 Hz, between 0.05 and 60 seconds long, and at most 4 MB, which at 48000 Hz is 43.7 s, so a longer sound is recorded at a lower rate. The game plays it at 48000 Hz, resampling it from its own rate. An item's voice rows may name at most 64 files, each counted once however many rows name it, and at most 16 MB together. A loop, an engine sample or a track bed, should run round with no seam: its end flows into its start.

# Pictures

The game takes its own picture of every item: your item alone on flat sand at noon, seen from the front and its left, the same view for every mod. The forward station's card shows it, and when you publish, the Workshop thumbnail is that picture of the mod's first item, the first `[[item]]` in `mod.toml`, so put the machine you want shown first. You do not make either picture, and the game draws no picture of yours: a `.jpg` in the mod's folder is ignored like a readme, shown nowhere and uploaded nowhere.
