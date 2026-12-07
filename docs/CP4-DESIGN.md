# CP4 design notes: Snack Bandit

The Snack Bandit is a cafe-themed adversary that increases *urgency*, not combat complexity. Since the primary verb is still *assemble and charge correctly*, an enemy that changes customer patience reinforces the original core loop without replacing it. Players make a strategic choice: keep assembling a tray, or click/shoo the bandit and protect a customer.

## Architecture

- `Bandit` is a single data record inside the `Game` state, including its state, target, position, timers and counters.
- Inputs are mapped to `Actions`, keeping mouse and keyboard checks out of the AI update code (except the current cursor position used for a precise click hit-test).
- `update_bandit` has the only state transitions or damage writes; `draw_bandit` is read-only.
- Bandit movement uses one-dimensional *arrive* steering because customer stations are on a line and no obstacles require a path planner. The moving threat occupies the countertop and does not alter collisions.
- The AI's game-play values are externalized in `data/ai.txt` and loaded at boot.

## Constraints and trade-offs

This is a small solo game, so the bandit is one enemy with five states rather than a large entity AI framework. The AI chooses the customer with the least patience, making its threat legible and deterministic. It never teleports between customers and never targets a slot after it becomes inactive. The player can counter the threat by click or by defending the currently selected customer with F.

## AI use disclosure

ChatGPT assisted with the CP4 feature implementation, documentation, test cases and original sprite generation. The student should compile locally, playtest, verify the state transitions and be prepared to explain the code. See `ATTRIBUTION.md`.


## Updated visual presentation
The raccoon chef is drawn behind three original student sprites, with food bubbles and a wooden café counter as foreground. This is a rendering-layer change only: target selection, steering, stun/retreat, and the customer patience penalty remain gameplay logic. The enlarged scene uses a 1360x860 window and original muffin and student textures loaded at boot.
