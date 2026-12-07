# Final Submission Verification

**Project:** Campus Café  
**Developer:** Vithuran Kankatharan  
**Course:** CSCI 4160U — Game Development  
**December 2026**

## Final Implementation

- [x] Preserved the original CP2–CP6 gameplay mechanics.
- [x] Implemented the complete customer order gameplay loop.
- [x] Implemented food preparation and price validation.
- [x] Implemented three difficulty settings.
- [x] Implemented five-state raccoon artificial intelligence.
- [x] Implemented seek and arrive steering behaviours.
- [x] Implemented data-driven gameplay configuration.
- [x] Added the skippable opening cinematic.
- [x] Added explicit success and failure conditions.
- [x] Added contextual gameplay instructions.
- [x] Added original background music and sound effects.
- [x] Added a four-minute demonstration mode.
- [x] Preserved the ten-minute full gameplay mode.
- [x] Improved café visuals and player guidance.
- [x] Implemented end-of-shift results and replay functionality.
- [x] Added controls guide to title, pause, and results screens.

## Final Source-Level Fixes

- [x] Fixed inactive customer selection.
- [x] Added customer identity protection for raccoon targeting.
- [x] Improved control-guide input isolation.
- [x] Fixed completed-difficulty labels on the results screen.
- [x] Corrected countdown rounding.
- [x] Prevented screenshot overwriting.
- [x] Added regression test definitions.
- [x] Improved Windows build and release workflow.

These fixes were implemented at source level. Individual manual runtime outcomes are not claimed solely because the fixes are present.

The final post-freeze presentation and completeness improvements are disclosed in ATTRIBUTION.md and the postmortem.

## Build and Automated Testing

The final build was successfully completed on December 7, 2026.

| Verification | Result |
|---|---|
| Odin version | dev-2026-09-nightly:a2fb372 |
| Local compilation | Passed |
| Automated tests | 20/20 passed |
| Test execution time | 16.5831 ms |
| Windows release generation | Passed |

Actual automated test output:

> Finished 20 tests in 16.5831ms. All tests were successful.

### Build Commands

```powershell
odin test src -define:ODIN_TEST_THREADS=1
```

```powershell
.\BUILD-AND-TEST.cmd
```

The test runner uses one worker because legacy CP5 tests modify shared tuning globals.

## Final Difficulty Configuration

| Parameter | Easy | Medium | Hard |
|---|---:|---:|---:|
| Starting customer patience | 52s | 40s | 36s |
| Base spawn interval | 13s | 10s | 8s |
| Patience decay setting | 6 | 10 | 18 |
| Raccoon enabled | No | Yes | Yes |
| Full-shift target | 25 | 30 | 35 |
| Demo target | 10 | 12 | 14 |

The starting patience, spawn interval, decay, and bandit settings were confirmed by the December 7 automated test output.

The difficulty files are located in:

```text
data/difficulty/easy.txt
data/difficulty/medium.txt
data/difficulty/hard.txt
```

Temporary balancing changes used during presentation recordings should be restored to the intended final values.

- [ ] Confirm the current configuration files match the final settings.

## External Playtesting

- [x] Two genuine external playtesters participated.
- [x] Tester feedback was recorded.
- [x] Hard-mode difficulty was identified as a challenge.
- [x] Raccoon management difficulty was identified.
- [x] Hard-mode patience was increased from 32 to 36 seconds.
- [x] Balancing decisions were documented.
- [x] CP6 stability and feature freeze were previously confirmed.

The final Hard customer patience increased by 12.5%.

A quantitative before-and-after external playtest was not recorded.

## External Windows Computer Testing

- [x] Playable Windows release successfully generated.
- [x] Release tested on another Windows computer.
- [x] Successful external gameplay reported.
- [x] No problems reported during external testing.

**Result: PASSED**

The developer confirmed successful testing on another Windows computer.

The exact external test date, tester name, Windows version, and tested archive checksum were not separately recorded.

## Release Package

**Release file:** CampusCafe-Windows-x64.zip

**Location:** dist/CampusCafe-Windows-x64.zip

**Build date:** December 7, 2026

**SHA-256:**

8C475BA1AA636F7624AF4D337C1F587DC73E7C49B11D93A05E407BA6746D194B

**Build transcript:**

dist/build-and-test.log

The Windows release includes the compiled executable, runtime assets, configuration files, instructions, and launcher.

The recorded checksum applies to the December 7 candidate archive. If the source or configuration files are changed and the release is rebuilt, a new checksum and external test are required.

- [ ] Confirm the distributed archive is the exact externally tested version.

## Documentation and Deliverables

- [x] README.md prepared.
- [x] ATTRIBUTION.md prepared.
- [x] Game Design Document prepared.
- [x] Architecture diagram prepared.
- [x] Architecture diagram source included.
- [x] Checkpoint documentation prepared.
- [x] External playtesting documentation prepared.
- [x] Before-and-after balancing values documented.
- [x] Architecture postmortem prepared.
- [x] Final runtime record prepared.
- [x] Store listing prepared.
- [x] Final demonstration plan prepared.

The developer must review the final postmortem in their own words and confirm that all documentation accurately represents the project.

## Store Kit

- [x] Gameplay trailer completed.
- [x] Trailer duration between 30 and 90 seconds.
- [x] Trailer uses actual gameplay recordings.
- [x] Five gameplay screenshots completed.
- [x] Screenshots formatted at 1920 × 1080.
- [x] Store description prepared.
- [x] Game tags prepared.
- [x] Controls and system requirements documented.
- [x] AI and asset disclosure included.

### Media Details

| Deliverable | Result |
|---|---|
| Gameplay trailer | 67 seconds |
| Trailer format | MP4 |
| Trailer resolution | 1920 × 1080 |
| Gameplay screenshots | Five |
| Screenshot resolution | 1920 × 1080 |

## Final Boss Presentation

- [x] Single presentation slide prepared.
- [x] Architecture diagram included in technical presentation.
- [x] Gameplay demonstration video prepared.
- [x] Technical presentation video prepared.
- [x] Core gameplay mechanics demonstrated.
- [x] Raccoon behaviour demonstrated.
- [x] Difficulty settings explained.
- [x] Three course concepts explained.
- [x] Balancing values presented.
- [x] Development successes and challenges discussed.

| Presentation | Duration |
|---|---|
| Gameplay demonstration | 5 minutes 3 seconds |
| Technical presentation | 3 minutes 51 seconds |

The presentation uses the developer's actual recordings and narration.

The edited demo presents documented balancing comparisons. Actual live configuration edits and end-of-shift results were not visibly captured in the footage used for the edit.

- [ ] Confirm the presentation satisfies the professor's specific value-change, results-screen, and duration requirements.

## GitHub Publication

- [x] GitHub publication completed, as confirmed by the developer.
- [x] Final project upload reported complete.
- [ ] Independently confirm the original checkpoint history was preserved.
- [ ] Confirm final commit hash.
- [ ] Confirm final tag.
- [ ] Confirm GitHub Release and playable ZIP attachment.
- [ ] Verify repository and release access using an incognito browser.

**GitHub repository:**

https://github.com/vithurank05/Hunter-s-Kitchen-Video-Game

GitHub publication status: **Yes — developer confirmed.**

## Individual Manual Verification Details

The local build, automated tests, gameplay recordings, and external Windows testing support the final verification status.

Separate manual results were not recorded for every individual check, including:

- Controls guide input isolation.
- Intro skip and replay.
- Audio mute controls.
- Full-shift and demo quota completion.
- Success and failure results.
- Countdown rounding.
- Completed-difficulty label retention.
- Screenshot overwrite prevention.

No comprehensive zero-bug or crash-free guarantee is made.

## Final Verification Summary

| Requirement | Status |
|---|---|
| Complete game | Completed |
| Core gameplay | Completed |
| Enemy AI | Completed |
| Difficulty balancing | Completed |
| External playtesting | Completed |
| Local compilation | Passed |
| Automated tests | 20/20 passed |
| Windows release generation | Passed |
| External computer testing | Passed |
| Documentation | Prepared |
| Gameplay trailer | Completed |
| Five screenshots | Completed |
| Technical presentation | Completed |
| Gameplay demonstration | Completed |
| GitHub publication | Yes |
| Final tag and release attachment | Not separately confirmed |

Campus Café has successfully completed its development, local build, automated testing, external computer testing, and media preparation stages.

GitHub publication has been confirmed by the developer.

The remaining verification details should be confirmed before the final submission is considered fully complete.

No fictional verification results or player-performance measurements have been included.