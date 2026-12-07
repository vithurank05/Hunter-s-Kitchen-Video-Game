# CP6 — Findings, change decisions, and verification

## What happened in the two real playtests
The developer reports that **Brandon (friend)** and **Abirami (sister)** both tested Campus Café. Both said they **had fun/enjoyed it** and found the **Hard difficulty very difficult**. This feedback was paraphrased by the developer; individual runs, scores, timestamps, crashes, and direct quotations were not supplied.

| Finding ID | Actual feedback | Interpretation | Change decision | Verification |
|---|---|---|---|---|
| F1 | Both testers enjoyed the game | Keep the café ordering loop, students, and raccoon gameplay | **Preserve** existing mechanics and visuals | Retest to confirm nothing was lost |
| F2 | Both described Hard as really difficult | The starting time pressure may be too sharp | **Implemented small Hard-mode tuning:** starting patience **32 → 36 seconds** (12.5% more time), in `data/difficulty/hard.txt` only | **Retest required**; not yet measured |

## Implemented response to F2
Only `customer_patience` on **Hard** was increased from **32 to 36 seconds**. The goal is to ease the opening of the shift while **keeping the bandit enabled**, the short spawn interval, and later escalation. The game still uses the original CP5 file-backed tuning, so this was a **data-file change without modifying Odin source code**. The prior configuration is saved at `data/difficulty-history/hard-before-CP6-feedback.txt` for a transparent before/after comparison.

This is a **design response**, not proof that the change has improved players' experience. We need another Hard demo to verify it.

## Deliberate non-change
**Do not remove the raccoon from Hard.** Doing so would erase Hard mode's distinguishing challenge and undermine the earlier CP4 AI work. The tester feedback was that Hard was difficult, **not** that the raccoon should be removed; retaining it is a design decision, not a suggestion attributed to the testers.

## Prior code-review improvements (not attributed to these testers)
The earlier CP6 build already added a separate `Unfinished` result count and visible feedback when changing students clears the tray. Those were proactive code-review fixes, **not** documented complaints from Brandon or Abirami.

## Surprising finding (developer reported)
Both testers struggled to keep up with the bandit on Medium and Hard, and thought it was too much while managing orders. The developer was surprised by that overlap of demands. CP6 increased Hard starting patience; no extra quantitative outcomes were recorded. Developer confirmed the CP6 game works and declared freeze November 27. See `CP6-LIVE-DEMO.md`; final candidate verification is separate.
