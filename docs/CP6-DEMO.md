# CP6 — What to demonstrate live to the TA (5 marks)

The course rubric for CP6 is **2 marks for real playtesting and findings**, **2 marks for changes made and justified**, and **1 mark for a declared feature freeze and stability**. A game that merely launches is not enough.

## Before the lab — current playtest status
1. **Two testers have played:** Brandon (friend) and Abirami (sister). Their reported enjoyment and the Hard-difficulty concern are recorded in `CP6-TESTER-NOTES.md`. The exact session details and scores were not supplied.
2. Fill in **only actual** session dates, measured scores and screenshots in `CP6-TESTER-NOTES.md` / `CP6-TESTER-LOG.csv` if available. Do not invent these numbers.
3. `CP6-FINDINGS-AND-CHANGES.md` already records the reported feedback and **implemented Hard 32→36 patience retune**. Supply a genuine surprising observation and run a retest to verify the adjustment; do not invent any tester request.
4. Verify the change with a repeated Hard playtest, run `odin test src`, then **declare feature freeze** in `CP6-FEATURE-FREEZE.md`. Do not mark unperformed checks as complete.

For a concise live walkthrough, see `docs/CP6-LIVE-DEMO.md`.

## 90-second presentation sequence
1. Open `docs/CP6-TESTER-NOTES.md` and explain who tested (Tester A/B), what each did, and the **most surprising observed moment**.
2. Show the actual findings table in `docs/CP6-FINDINGS-AND-CHANGES.md` and any **actual** screenshot or result counter you collected; none have been supplied yet.
3. Demonstrate the **data-only Hard patience change (32 to 36)** in the before/after files and explain why; **do not claim it was verified by testers yet**. Source-reviewed improvements in this ZIP are separate from tester-driven changes.
4. Show **one design change you deliberately did not make** (removing the raccoon from Hard) and justify it. Neither tester is reported to have requested that change.
5. Start `CampusCafe.exe` and show one stable interaction, e.g. switching students (tray-reset message), letting a shift end (separate Unfinished counter), plus `odin test src` results; finally show the dated freeze file and commit hash.

## Precise technical explanations
- **CP6 score clarity:** `src/update.odin` → `cp6_finish_shift()` counts active customers as *Unfinished*, rather than incorrectly grouping them with *Left*. The result screen and console display the count.
- **CP6 clarity:** `select_customer()` and expiry handling now explicitly explain why the player's tray and charge reset.
- **CP6 stability:** `src/cp6_quality_test.odin` checks these paths, pause handling, restart reset, and order serving. Real gameplay needs to be checked separately.
- **CP2–5 still present:** game-state machine, external resources loaded once on boot, five bandit AI states, steering movement, Easy/Medium/Hard with no bandit in Easy, and three file-driven balance presets.

## Start/test commands (run from project root)
```powershell
odin build src -out:CampusCafe.exe
odin test src
.\CampusCafe.exe
```

This package was created without access to an Odin compiler. A successful Windows compile, actual playtest sessions, and freeze confirmation are **not claimed**.
