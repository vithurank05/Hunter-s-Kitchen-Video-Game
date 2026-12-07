# Campus Café — Playtesting and Balance Evidence

**Developer:** Vithuran Kankatharan
**Course:** CSCI 4160U — Game Development
**December 2026**

## 1. External Playtesting

Two external participants tested Campus Café during CP6.

| Tester | Relationship | Feedback |
|---|---|---|
| Brandon | Friend | Enjoyed the game but found Hard mode particularly difficult. |
| Abirami | Sister | Enjoyed the game but found managing the raccoon and customer orders challenging. |

Both testers enjoyed the core gameplay experience.

The main surprising observation was that managing the
raccoon alongside customer orders created more pressure
than originally intended on Medium and Hard.

Exact scores, session durations, dates, and direct player
quotations were not separately recorded.

## 2. Balancing Objectives

The balancing process aimed to:

- Keep Easy accessible for new players.
- Introduce raccoon interference on Medium.
- Preserve Hard as the most challenging difficulty.
- Give players sufficient time to respond to customer orders.
- Maintain the original order preparation and pricing mechanics.
- Avoid removing the raccoon as a core gameplay challenge.

## 3. Before-and-After Balancing Values

| Tuning Parameter | CP4 | CP5 Medium | CP5 Hard Before CP6 | Final Hard |
|---|---:|---:|---:|---:|
| Starting patience (s) | 34 | 40 | 32 | 36 |
| Spawn interval (s) | 9 | 10 | 8 | 8 |
| Bandit scan interval (s) | 4 | 5 | 3 | 3 |
| Raid patience loss/sec | 7 | 5 | 9 | 9 |

The CP4-to-CP5 adjustments were design and balancing
decisions, rather than measured player-performance improvements.

### CP6 Feedback-Driven Change

| Parameter | Before | After |
|---|---:|---:|
| Hard customer patience | 32 seconds | 36 seconds |

Increase: 4 seconds (12.5%).

This change gives players additional starting patience
while retaining the raccoon and the intended Hard-mode
challenge.

The change was made in:

`data/difficulty/hard.txt`

The previous setting is retained in:

`data/difficulty-history/hard-before-CP6-feedback.txt`

## 4. Final Difficulty Curve

| Mode | Opening Patience | Final Nominal Patience | Opening Spawn | Final Nominal Spawn | Two/Three-Item Transitions |
|---|---:|---:|---:|---:|---|
| Easy | 52s | 46s | 13s | 11s | 55%, 83% |
| Medium | 40s | 30s | 10s | 6s | 38%, 74% |
| Hard | 36s | 18s | 8s | 3s | 25%, 58% |

These are calculated configuration values rather than
observed player-performance statistics.

Raccoon interference can further reduce customer patience.

## 5. Final Order Targets

| Difficulty | Demo — 240s | Full Shift — 600s |
|---|---:|---:|
| Easy | 10 | 25 |
| Medium | 12 | 30 |
| Hard | 14 | 35 |

These targets define the intended completion objectives.
Their attainability across different player skill levels
has not been quantitatively established.

## 6. Deliberate Design Decisions

The raccoon remained active on Medium and Hard because
it provides an important part of the game's identity.

Easy remains bandit-free so new players can learn the
ordering and pricing mechanics without additional distractions.

Medium's settings were retained rather than changing
multiple variables simultaneously.

The final presentation revision also introduced an
incoming-bandit warning to improve threat visibility.

No claim is made that Brandon and Abirami separately
evaluated this later presentation revision.

## 7. Post-Change Verification

The developer confirmed that the revised CP6 game worked
and declared a feature freeze on November 27, 2026.

A numerical comparison of player performance before and
after the Hard patience adjustment was not recorded.

The configuration change is documented, but no measured
improvement in completion rates or customer orders is claimed.

## 8. Final Release Verification

On December 7, 2026:

- The final project compiled successfully.
- All 20 automated tests passed.
- The Windows x64 release ZIP was generated successfully.
- The developer confirmed successful external Windows testing.
- No problems were reported during that external testing.

The successful external release test demonstrates that
the game operated on another Windows computer.

It is separate from a controlled comparative playtest
of the 32-second and 36-second settings.

## 9. Evidence and Limitations

The original qualitative tester evidence is retained in
`CP6-TESTER-LOG.csv`.

Additional verification information is available in:

- `CP6-LIVE-DEMO.md`
- `postmortem.md`
- `FINAL-VERIFICATION.md`
- `evidence/FINAL-RUN-RECORD.md`

No fictional scores, player quotations, or performance
measurements are included.

## 10. Conclusion

External playtesting helped identify that the raccoon
created more pressure than originally intended.

The Hard patience adjustment was a focused response
to that feedback without removing the game's core challenge.

Data-driven configuration made it possible to adjust the
difficulty while preserving the underlying gameplay architecture.