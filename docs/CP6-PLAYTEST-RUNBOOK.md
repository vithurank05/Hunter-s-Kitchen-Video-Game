# CP6 — Neutral playtesting protocol (run with two real people)

**Status:** Two initial independent sessions have been reported (Brandon and Abirami); their broad feedback is recorded in `CP6-TESTER-NOTES.md`. Use this protocol for the **post-change retest** and to collect missing measured outcomes. Do not backfill old session details by guessing.

## Setup (before each session)
1. Build and start the exact same CP6 version from the project root (`odin build src -out:CampusCafe.exe`, then `./CampusCafe.exe`). Keep `data/difficulty/*.txt` unchanged across comparable sessions.
2. Ask **two people who are not the developer** to play separately. Label them *Tester A* and *Tester B* (names not required).
3. Offer 90 seconds on Medium with `D`; for any follow-up on Easy/Hard, record the selected mode. Do not reset a shift mid-session unless it crashes or a blocking issue occurs.
4. Observe and write down actions/time stamps, not interpretations. Let the person explore without telling them which keys to press unless they become completely stuck.
5. Photograph or capture the **real results screen** (if the player agrees), and transcribe served, left, unfinished, mistakes, defended and raids into `CP6-TESTER-LOG.csv`.

## Suggested script — read this aloud verbatim
> Please play this short café game as if you found it for the first time. You can use the instructions shown on the title screen. Try to serve students and finish a short shift. I'll observe silently; there is no right or wrong score, and I'm testing the game rather than you. Please say what you expect to happen whenever you are confused. I will ask a few questions afterward.

Do **not** explain the controls in advance: discoverability is a test question. If they cannot proceed for 30 seconds, offer one neutral prompt: “What do you think you can try next?” Record whether a hint was required. If still blocked, give the smallest factual hint needed and **record it**.

## Five observation targets (not instructions to the player)
- Can the tester pick Easy/Medium/Hard and find the short-shift option?
- Can they select a student, read an order, choose food, enter the correct total and serve?
- Do they notice that changing students clears the tray and price?
- When the raccoon appears in Medium/Hard, do they notice the threat and discover the `F`/click response?
- Can they pause/resume and interpret the end-of-shift counters, including **Unfinished**?

## Ask these questions AFTER the game
1. “What were you trying to do most of the time?”
2. “At which moment, if any, did you feel unsure what to do next?”
3. “What did you think would happen when you changed students?”
4. “What did the raccoon seem to be doing? How did you respond?”
5. “If you could change one thing, what would it be?”

Avoid leading questions such as “Was the interface easy?” or “Was the raccoon too fast?”. Let the tester answer in their own words.

## Capture and reproducibility
Record a date, tester code, difficulty mode, whether `D` or `Enter` was used, screenshot names, exact observed problems and steps needed to reproduce. **Write down a surprising finding**; the rubric explicitly requires one. Do not fill in observation fields by guessing or from synthetic test results.
