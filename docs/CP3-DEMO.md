# Checkpoint 3 live demonstration — retain all CP2 features

1. Run `odin run src` from this project's root, not from `src/` or a separate patch folder.
2. Show the title-screen DATA readout, including patience, shift length, and spawn rate.
3. Open `data/tuning.txt`, change `customer_patience=34` to `customer_patience=50` and `shift_seconds=600` to `shift_seconds=120`. Save, close the game, rerun. Show the title readout and a customer bar / shift countdown.
4. Open `data/spawn.txt`, change `spawn_interval=9` to `spawn_interval=3`. Save, restart. Explain the customer arrival interval will drop to 3 seconds at the beginning of the shift (if all 3 queue slots are occupied no new arrival is added). Restore values after demonstration if preferred.
5. Point to `src/main.odin`: `load_cp3_tuning()` reads both data files; `load_cp3_assets()` is called once after `InitWindow`, with `defer unload_cp3_assets()`.
6. Point to `src/render.odin`: the coffee and sandwich sprites are drawn using cached handles and never loaded per-frame.
7. Play the existing CP2 game: use 1/2/3 to select food, Up/Down to set correct price, Space to serve; demonstrate a wrong order and pausing.
8. Show `ATTRIBUTION.md`, listing the AI assistance, art origins, and tool dependencies.

## Tuning and gameplay
- `customer_patience`: initial customer waiting time, reduced as the shift progresses.
- `shift_seconds`: length of the full shift (D starts `demo_seconds`).
- `spawn_interval`: beginning arrival gap, shrinking with `spawn_acceleration` over the shift.
- `data/spawn.txt` holds external spawn/level progression timing; no hardcoded spawn schedule in `update.odin`.

No recompilation edits are needed to change the values, but close and rerun the app to reload files.

## Show that the PNGs load at boot
- From the project root, run `odin run src`. In the PowerShell terminal, two `BOOT: ... loaded once into GPU memory` messages appear right when the application opens.
- On the **title screen**, coffee and sandwich sprites appear on opposite sides of the start buttons; you have not entered gameplay yet.
- In `src/main.odin`, point to `CP3_ASSETS = load_cp3_assets()` before `for !rl.WindowShouldClose()`.
- In `src/cp3_resources.odin`, show the two `rl.LoadTexture` calls inside `load_cp3_assets`, not inside render/update.
- In `src/render.odin`, both title and gameplay call `cp3_draw_sprite` using the already-loaded `CP3_ASSETS` handles.
- On shutdown, `defer unload_cp3_assets()` releases both textures.
