# ☕ Campus Café

**Developed by Vithuran Kankatharan**  
CSCI 4160U — Game Development  
Ontario Tech University | Fall 2026 | Final Boss

Campus Café is a cozy, single-player time-management game developed using Odin and Raylib. Prepare customer orders, calculate the correct prices, serve students before their patience runs out, and defend your café against a mischievous raccoon bandit.

The game combines café management, mental math, multitasking, and enemy AI into an increasingly challenging experience.

## Table of Contents

- [Game Features](#game-features)
- [Installation and Setup](#installation-and-setup)
- [How to Play](#how-to-play)
- [Controls](#controls)
- [Difficulty and Progression](#difficulty-and-progression)
- [Architecture and Technical Design](#architecture-and-technical-design)
- [Playtesting and Balancing](#playtesting-and-balancing)
- [Testing and Verification](#testing-and-verification)
- [Gameplay Trailer](#gameplay-trailer)
- [Gameplay Screenshots](#gameplay-screenshots)
- [Final Boss Presentation](#final-boss-presentation)
- [Project Structure](#project-structure)
- [Documentation](#documentation)
- [AI Acknowledgement](#ai-acknowledgement)

---

## Game Features

- Interactive café management gameplay.
- Easy, Medium, and Hard difficulty levels.
- Skippable illustrated opening cinematic.
- Four-minute demonstration mode.
- Ten-minute full gameplay mode.
- Five-state raccoon artificial intelligence.
- Seek and arrive steering behaviours.
- Data-driven difficulty and balancing.
- Original food and character sprites.
- Original background music and sound effects.
- Contextual gameplay instructions.
- Success and failure conditions.
- End-of-shift statistics and replay functionality.

---

## Installation and Setup

### Option 1 — Play the Windows Release

1. Visit the project's GitHub Releases section.
2. Download `CampusCafe-Windows-x64.zip` when available.
3. Extract the entire ZIP file.
4. Open the extracted folder.
5. Double-click `PLAY.cmd` to launch the game.

The compiled release does not require Odin or a development environment.

Keep the `assets` and `data` folders alongside the executable.

### Option 2 — Run From Source

Requirements:

- Windows x64
- Odin compiler
- Raylib through `vendor:raylib`

Odin installation instructions:

https://odin-lang.org/docs/install/

The project was successfully compiled using:

`dev-2026-09-nightly:a2fb372`

Open PowerShell inside the project folder and run:

```powershell
odin run src
```

Alternatively, double-click `RUN-GAME.cmd`.

### Build and Test

Run the following command:

```powershell
.\BUILD-AND-TEST.cmd
```

Alternatively:

```powershell
powershell -ExecutionPolicy Bypass -File .\tools\build_release.ps1
```

The build script runs automated tests, compiles the game, packages runtime assets, and generates a playable Windows release ZIP.

The generated files are located in the `dist/` directory.

Any separately redistributed runtime DLLs must include their applicable licenses.

---

## How to Play

Students arrive at the café with different food orders. Select a student, prepare the correct quantities of food, calculate the total price, and serve the order before their patience expires.

The objective is to complete the required number of accurate orders before the shift ends.

| Food | Price |
|---|---:|
| Coffee | $3 |
| Sandwich | $5 |
| Muffin | $4 |

Incorrect orders or prices result in a three-second patience penalty. Players can correct their mistakes and attempt to serve again.

Switching students resets the current tray and charge.

In Medium and Hard difficulty, the raccoon bandit targets students and drains their patience. Players must defend their customers while continuing to complete orders.

An illustrated controls guide is available through the **? Controls [H]** button on the title, pause, and results screens.

Close the guide using H, Esc, X, or Got it. Menu actions are blocked while the guide is open.

---

## Controls

| Action | Control |
|---|---|
| Skip opening cinematic | Enter / Space / Esc |
| Select difficulty | 1 / 2 / 3 or mouse |
| Start full shift | Enter |
| Start four-minute demo | D |
| Select student | Mouse / Left / Right / Tab |
| Add coffee | 1 |
| Add sandwich | 2 |
| Add muffin | 3 |
| Adjust price | Up / Down or +/- buttons |
| Serve order | Space |
| Clear tray and price | C |
| Defend against raccoon | F near selected student or click raccoon |
| Pause or resume | P / Esc |
| Return to title | T while paused or on results |
| Replay introduction | I on title or results |
| Open controls guide | H |
| Mute or unmute | M |
| Capture screenshot | F12 |

Mouse controls are also available for the main gameplay actions.

Audio is optional if the computer does not have an available audio device.

---

## Difficulty and Progression

The following are the intended final configuration values.

| Parameter | Easy | Medium | Hard |
|---|---:|---:|---:|
| Starting customer patience | 52s | 40s | 36s |
| Base spawn interval | 13s | 10s | 8s |
| Patience decay setting | 6 | 10 | 18 |
| Raccoon enabled | No | Yes | Yes |
| Full-shift target | 25 | 30 | 35 |
| Demo target | 10 | 12 | 14 |

### Easy

Designed for beginners to learn order preparation, pricing, and customer management without raccoon interference.

### Medium

Introduces the raccoon bandit and requires players to divide their attention between customer orders and enemy defence.

### Hard

Increases customer arrival frequency and reduces patience, creating a more demanding multitasking experience.

Each shift progresses through increasingly challenging phases, including the opening, lunch rush, and final bell.

A regular shift lasts 600 seconds, while the demonstration mode lasts 240 seconds.

---

## Architecture and Technical Design

Campus Café separates input, update, and rendering logic to maintain a manageable game architecture.

### Finite State Machines

The overall game uses separate states to manage:

- Introduction
- Title screen
- Gameplay
- Pause menu
- Results screen

The raccoon uses five behavioural states:

1. Patrol
2. Stalking
3. Stealing
4. Stunned
5. Retreating

The raccoon also tracks a customer identifier alongside its target slot to avoid attacking a replacement customer.

### Steering Behaviours

The raccoon uses seek and arrive steering behaviours to approach customer targets.

These behaviours were selected because the café contains a relatively open movement environment that does not require complex pathfinding.

### Resource Management

Seven PNG textures and four sound effects are loaded during initialization and reused throughout gameplay.

Background music is opened once and streamed. Resources are released when the game shuts down.

No AI service or network connection is required at runtime.

### Data-Driven Design

Gameplay balancing values are stored in external configuration files.

```text
data/
├── difficulty/
│   ├── easy.txt
│   ├── medium.txt
│   └── hard.txt
├── tuning.txt
└── ai.txt
```

These files control customer patience, spawn intervals, shift duration, raccoon behaviour, steering, difficulty progression, and target orders.

The difficulty configuration files override the legacy CP3 patience and spawn settings.

Configuration changes can be applied by restarting the same executable without recompiling the game.

### Architecture Diagram

![Campus Café Architecture](docs/architecture.svg)

Additional technical information:

- [Game Design Document](docs/gdd.md)
- [Architecture Diagram Source](docs/architecture.dot)

---

## Playtesting and Balancing

Campus Café was externally playtested by Brandon and Abirami during CP6.

Both testers enjoyed the game but identified Hard mode and raccoon management on higher difficulties as particularly challenging.

### CP4 to CP5 Balancing

| Parameter | CP4 Baseline | CP5 Medium |
|---|---:|---:|
| Customer patience | 34s | 40s |
| Spawn interval | 9s | 10s |
| Raccoon scan interval | 4s | 5s |
| Raid patience loss per second | 7 | 5 |

These were design and balancing adjustments rather than measured player-performance improvements.

### CP6 Playtesting Adjustment

Based on external feedback, Hard mode's starting customer patience was increased.

| Parameter | Before | After |
|---|---:|---:|
| Hard customer patience | 32s | 36s |

This represents a 12.5% increase in starting customer patience.

The raccoon remained enabled on Medium and Hard to preserve the intended gameplay challenge.

A quantitative before-and-after external playtest was not recorded.

Additional information is available in the [Playtesting Documentation](docs/playtest.md).

---

## Testing and Verification

The final project was successfully compiled and tested on December 7, 2026.

**Automated test result: 20/20 passed.**

| Verification | Status |
|---|---|
| Local compilation | ✅ Passed |
| Automated tests | ✅ 20/20 passed |
| Windows x64 release generation | ✅ Passed |
| Local gameplay | ✅ Successful |
| Customer order mechanics | ✅ Demonstrated |
| Raccoon AI and defence | ✅ Demonstrated |
| Difficulty configuration | ✅ Verified at build time |
| External Windows computer testing | ✅ Passed — developer confirmed |
| Gameplay trailer | ✅ Completed |
| Five gameplay screenshots | ✅ Completed |
| Technical presentation | ✅ Completed |
| Gameplay demonstration | ✅ Completed |
| GitHub publication | ✅ Yes — developer confirmed |

### Automated Test Command

```powershell
odin test src -define:ODIN_TEST_THREADS=1
```

Recorded test execution time: 16.5831 milliseconds.

The test runner uses one worker because legacy CP5 tests modify shared tuning globals.

The playable release was successfully tested on another Windows computer, with no problems reported.

These results do not guarantee that the game is free of every possible issue. Individual manual regression results and the exact external test checksum were not separately recorded.

See [Final Verification](docs/FINAL-VERIFICATION.md) and [Final Runtime Record](docs/evidence/FINAL-RUN-RECORD.md) for additional information.

---

## Gameplay Trailer

[Watch the Campus Café Gameplay Trailer](store/trailer.mp4)

The trailer showcases customer orders, food preparation, pricing, raccoon encounters, and increasing difficulty.

- Duration: 67 seconds
- Resolution: 1920 × 1080
- Format: MP4
- Footage: Actual Campus Café gameplay

---

## Gameplay Screenshots

Five Full HD gameplay screenshots are available in the following directory:

[Gameplay Screenshots](store/screenshots/)

All five screenshots are formatted at 1920 × 1080 using footage captured from the actual game, with side padding to preserve the original aspect ratio.

---

## Final Boss Presentation

The recorded Final Boss presentation is divided into two videos:

- [Gameplay Demonstration](presentation/Campus-Cafe-Gameplay-Demo.mp4)
- [Technical Presentation](presentation/Campus-Cafe-Technical-Presentation.mp4)

The gameplay demonstration is approximately five minutes.

The technical presentation is approximately four minutes and includes the presentation slide, architecture diagram, balancing values, course concepts, playtesting feedback, development successes, and challenges.

The edited demo includes the documented balancing comparisons. The actual live configuration edits and end-of-shift results were not visibly captured in the original footage used for the edit.

---

## Project Structure

```text
Hunters-Game/
├── src/                 # Game source code and tests
├── assets/              # Textures, music and sound effects
├── data/                # Gameplay configuration
├── docs/                # Design and development documentation
├── store/               # Trailer, screenshots and store listing
├── presentation/        # Final Boss presentation videos
├── tools/               # Build and development utilities
├── dist/                # Locally generated release package
├── README.md
├── ATTRIBUTION.md
├── RUN-GAME.cmd
└── BUILD-AND-TEST.cmd
```

---

## Documentation

| Document | Description |
|---|---|
| [Game Design Document](docs/gdd.md) | Game vision, mechanics, scope and progression |
| [Architecture Diagram](docs/architecture.svg) | Game architecture and system relationships |
| [Architecture Source](docs/architecture.dot) | Diagram source |
| [Playtesting](docs/playtest.md) | External feedback and balancing decisions |
| [CP6 Live Demo](docs/CP6-LIVE-DEMO.md) | Previous checkpoint verification |
| [Postmortem](docs/postmortem.md) | Development successes, challenges and lessons |
| [Final Demo](docs/FINAL-DEMO.md) | Gameplay demonstration plan |
| [Final Verification](docs/FINAL-VERIFICATION.md) | Testing and release verification |
| [Final Runtime Record](docs/evidence/FINAL-RUN-RECORD.md) | Recorded build and verification outcomes |
| [Store Listing](store/store.md) | Game description and promotional information |
| [Capture Guide](store/CAPTURE.md) | Media capture workflow |
| [Attribution](ATTRIBUTION.md) | Asset sources, licenses and AI disclosure |

---

## AI Acknowledgement

ChatGPT assisted throughout the development process with planning, implementation, debugging, artificial intelligence, resource creation, balancing, automated testing, documentation, and video editing.

External playtesting feedback was provided by actual testers. No fictional playtest measurements have been included.

AI-generated resources, development assistance, and asset information are documented in [ATTRIBUTION.md](ATTRIBUTION.md).

---

## Developer

**Vithuran Kankatharan**

CSCI 4160U — Game Development  
Ontario Tech University  
Fall 2026

**GitHub Repository:**

https://github.com/vithurank05/Hunter-s-Kitchen-Video-Game

---

*Prepare the orders. Beat the rush. Protect your café.*