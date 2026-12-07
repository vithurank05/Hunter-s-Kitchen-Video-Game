# CP5 — Campus Café difficulty tuning report

## Aims & testable hypothesis
Make a **rising but readable difficulty curve**: familiar single-item orders early, more two-item orders in the middle, and complex three-item orders late. More frequent arrivals and less patience add tension gradually; the raccoon adds a second task only for Medium and Hard.

## Before/after numbers — recovered CP4 baseline vs new CP5 Medium

| Value | CP4 baseline | CP5 Medium | Design reason |
|---|---:|---:|---|
| Customer starting patience | 34 s | 40 s | Offset the cognitive cost of building 2–3-item orders and defending a customer |
| Patience decay by final phase | 14 s | 10 s | Avoid the final section becoming overly punishing for new players |
| Initial spawn interval | 9 s | 10 s | More time to understand price/tray workflow initially |
| Spawn acceleration | 5 s | 4 s | Smoother progression and a less dramatic end-of-shift rush |
| 2-item phase starts | 33% | 38% | Longer teaching phase |
| 3-item phase starts | 66% | 74% | Push hardest orders into final quarter |
| Raccoon scan interval | 4 s | 5 s | Longer windows between threat checks |
| Raccoon patience damage | 7 per second | 5 per second | Make a missed defense recoverable |

Original CP4 values are preserved in `data/baseline_cp4.txt`; new values are *actually read* from `data/difficulty/medium.txt` at startup. To demonstrate external retuning, edit a value in the Medium text file and restart **the same compiled executable**, without touching Odin source or recompiling.

## Three playable difficulty presets

| Attribute | Easy | Medium | Hard |
|---|---:|---:|---:|
| Starting patience | 52 s | 40 s | 32 s |
| Patience decay by shift end | 6 s | 10 s | 18 s |
| Spawn interval at shift start | 13 s | 10 s | 8 s |
| Spawn interval near end | 11 s | 6 s | 3 s |
| Phase 2 begins | 55% | 38% | 25% |
| Phase 3 begins | 83% | 74% | 58% |
| Raccoon present | NO | YES | YES |
| Bandit scan interval | n/a | 5 s | 3 s |
| Bandit patience damage | 0 | 5/s | 9/s |

All rows are configurable without recompiling in `data/difficulty/*.txt`. `data/ai.txt` still supplies the CP4 movement/stun/shoo tuning; `data/tuning.txt` still supplies the shift durations. No new external art required.

## Evidence available now — calculated model, NOT observed playtest data

* Arrival pressure at shift start (60/initial spawn interval): **CP4 baseline 6.67**, CP5 Easy **4.62**, Medium **6.00**, Hard **7.50 arrivals/minute**.
* Approximate arrival pressure near shift end: baseline **15.0**, Easy **5.45**, Medium **10.0**, Hard **20.0 arrivals/minute**. These are theoretical rates, not actual counts; empty customer slots and other game rules limit actual spawns.
* Starting patience: baseline **34 s**, Medium **40 s**, a 6-second (17.6%) increase, intended to account for simultaneous serving + bandit counterplay.
* **Hypothesis:** Medium should have fewer missed orders and fewer unavoidable raids than the CP4 baseline, while Hard should clearly require more triage. This has NOT been established by player measurements yet.

These calculations provide a reproducible tuning rationale, **not** a substitute for the TA's requested empirical evidence. Do not claim that testers observed these outcomes unless they did.

## What to measure with actual testers

Conduct at least 2–3 repeated demo shifts under comparable conditions for each selected mode (or compare CP4 baseline and CP5 Medium). On the result screen, write down served, left, mistakes, defenses, raids and the **phase 1/2/3** counts. Copy the numbers into `docs/CP5-PLAYTEST-LOG.csv`, leaving tester identities anonymous. Note where players became overwhelmed and whether defense was discoverable. Use these observations to confirm or modify the balance values before demonstrating to the TA.

Ideally, aim for Easy to let beginners learn, Medium to challenge without routine failure, and Hard to create a clear risk/reward trade-off. The thresholds can be revisited after gathering actual outcomes; they are **design targets**, not claimed measured facts.

## Trade-offs / design rationale

* Simple linear changes within phases are easier to explain and retune than adaptive AI that secretly punishes players who are doing well.
* Switching off the bandit in Easy removes an entire cognitive burden while retaining exactly the same order/pricing mechanics.
* Medium/Hard share the CP4 raccoon state machine; only data-driven timings/damage differ. AI steering isn't replaced.
* A short 90-second quick demo is for TA comparisons. Full shifts still use `data/tuning.txt` duration.

## AI disclosure
ChatGPT helped reconstruct the existing CP4 code changes, author tuning presets, calculated rate comparisons, instrumentation, tests and documentation. The student must compile, test, collect genuine player evidence and explain each parameter. No invented playtest results are included.


## Subsequent CP6 retune (based on initial tester feedback)
The CP5 table above records the original CP5 version: Hard started with **32 seconds** of patience. After independent testers Brandon and Abirami both enjoyed the game but described Hard as very difficult, CP6 changed Hard's `customer_patience` to **36 seconds** in `data/difficulty/hard.txt`. The initial 32-second preset is archived in `data/difficulty-history/hard-before-CP6-feedback.txt`. This is a small, testable response, **not yet an observed improvement**; player retesting remains required. The raccoon still appears only in Medium and Hard.
