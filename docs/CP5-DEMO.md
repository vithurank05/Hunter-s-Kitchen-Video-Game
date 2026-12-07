# Campus Café CP5 TA live demo (5 marks)

1. **Build once** from project root: `odin build src -out:CampusCafe.exe`, then launch `./CampusCafe.exe` (PowerShell: `.\CampusCafe.exe`). Confirm console prints `CP5 loaded EASY / MEDIUM / HARD` with values from `data/difficulty/*.txt`.
2. **Select Easy** using key **1** or clicking its card. Start demo with **D**. Confirm three student portraits and the food menu work exactly as CP4, but **the raccoon is not drawn, updated, or permitted to raid**. The top panel reads `EASY MODE: NO RACCOON`.
3. Return to title with **T** when paused (P then T), or finish shift. Select **Medium** (2), then D. Observe the raccoon patrol, stalk, steal and react to F/click. The top shows MEDIUM and the bandit HUD.
4. Select **Hard** (3), then D. Compare starting patience, spawn speed and bandit behavior. **Early/middle/late** order counts change on data-file phase thresholds. In Hard the raccoon scans sooner and drains patience faster.
5. Open `data/baseline_cp4.txt` and `data/difficulty/medium.txt`. Compare 34→40 sec patience, 9→10 sec initial spawn, 4→5 sec bandit scan, 7→5 damage/sec, and phase thresholds. Explain these are proposed adjustments based on pacing calculations; actual tester results should be recorded separately.
6. **Proof CP3 still holds:** edit `data/difficulty/medium.txt`, changing `customer_patience=40` to `customer_patience=55`; save, close the game and rerun the **same compiled executable** with `.\CampusCafe.exe` (do not run `odin build` or `odin run` again). Choose Medium and verify console/title and customer patience changed. Restore 40 afterward.
7. Finish a demo shift and show the actual `phase 1 / 2 / 3` counts on Results and in terminal. Transfer **observed** numbers to `docs/CP5-PLAYTEST-LOG.csv`, along with brief observations about workload and bandit response.
8. **Tests:** `odin test src`. Discuss `src/cp5_balance.odin`, `src/cp5_balance_test.odin`, `src/update.odin`, `src/cp4_ai.odin`.

Be prepared to distinguish **designed/calculated** pacing evidence from **measured** player outcomes; never invent testers, timings or results.
