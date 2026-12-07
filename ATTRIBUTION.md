# Attribution — Campus Café

**Developer:** Vithuran Kankatharan  
**Course:** CSCI 4160U — Game Development  
**Fall 2026**

## AI Assistance

ChatGPT (OpenAI) was used throughout the development of Campus Café as a resource for planning, implementation, debugging, technical explanations, asset generation, balancing, testing, and documentation.

The developer is responsible for reviewing, understanding, testing, explaining, and submitting the final project.

## CP1 — Game Concept and Planning

September 2026

ChatGPT assisted with:

- Brainstorming the initial Campus Café game concept.
- Organizing gameplay ideas and project scope.
- Preparing initial design documentation.
- Exploring potential game mechanics and development approaches.

## CP2 — Core Gameplay and Architecture

October 2026

ChatGPT assisted with:

- Odin implementation and technical explanations.
- Customer entities and game-state management.
- Separating input, update, and rendering logic.
- Order validation and customer patience mechanics.
- Reconstructing original CP2 files from the GitHub repository.
- Debugging and documentation.

## CP3 — Resource Management and Configuration

October 2026

ChatGPT assisted with:

- Integrating load-once sprite resources.
- External tuning and spawn configuration.
- Resource management and initialization.
- Automated tests and technical documentation.
- Programmatic generation of the original coffee and sandwich icons.

The original CP2 gameplay mechanics were retained and expanded upon.

## CP4 — Raccoon Artificial Intelligence

November 2026

ChatGPT assisted with:

- Designing and implementing the five-state Snack Bandit AI.
- Seek and arrive steering behaviours.
- Customer target selection.
- Player counterplay and raccoon defence.
- Automated tests and CP4 documentation.
- Creating the original chef-hatted raccoon sprite.

The raccoon feature was integrated into the existing café gameplay rather than replacing the original mechanics.

### CP4 Visual Improvements

ChatGPT also assisted with:

- Expanding the game layout to 1360 × 860.
- Introducing student character sprites.
- Creating visual order speech bubbles.
- Improving raccoon depth ordering and click handling.
- Adding the muffin sprite.
- Revising the appearance of the raccoon.

An AI-generated layout concept was used as visual guidance. It was not embedded as a static gameplay screenshot or shipped as a game asset.

All gameplay remains interactive and uses original cached PNG textures.

## CP5 — Difficulty and Balancing

November 2026

ChatGPT assisted with:

- Implementing Easy, Medium, and Hard difficulty settings.
- External difficulty configuration files.
- Disabling the raccoon on Easy mode.
- Adjusting Medium and Hard bandit behaviour.
- Customer patience and spawn balancing.
- Results-screen phase statistics.
- Difficulty-related automated tests.
- Before-and-after balancing documentation.

Tuning values and calculated demand rates were design choices and analytical estimates rather than verified player-performance measurements.

No new artwork was introduced during CP5.

## CP6 — Playtesting and Retuning

November 2026

ChatGPT assisted with:

- Reviewing gameplay logic.
- Improving student-switch feedback.
- Tracking unfinished customer orders separately.
- Adding regression tests.
- Preparing playtesting materials and feature-freeze documentation.
- Organizing actual external tester feedback.
- Increasing Hard mode's starting patience from 32 to 36 seconds.

The developer supplied genuine playtesting feedback from Brandon and Abirami.

Both testers enjoyed the game but found Hard mode particularly challenging and raccoon management demanding on higher difficulties.

No fictional player scores, direct quotations, timestamps, or comparative performance measurements were generated.

No new artwork, music, sounds, or fonts were added during CP6.

## Final Polish and Submission

December 2026

ChatGPT assisted with:

- Implementing the skippable illustrated opening.
- Improving contextual gameplay feedback.
- Adding explicit completion targets.
- Preventing stale raccoon customer targeting.
- Integrating original background music and sound effects.
- Adding regression tests.
- Preparing Windows build and release scripts.
- Improving the title and results controls guide.
- Making the controls guide accessible while paused.
- Simplifying the HUD and café environment.
- Improving food tray presentation and customer highlighting.
- Correcting completed-difficulty labels on the results screen.
- Correcting countdown rounding.
- Preventing screenshot overwriting.
- Reviewing and updating final submission documentation.

The final presentation and completeness improvements occurred after the November 27 CP6 feature freeze. These additions are disclosed rather than backdated.

The developer successfully compiled the final revision on December 7, 2026. All 20 automated tests passed.

The developer also confirmed that the game was successfully tested on another Windows computer.

## Original Visual Assets

All seven PNG assets were created specifically for Campus Café using Python/Pillow with ChatGPT assistance.

No third-party artwork was copied from external asset websites.

| Asset | Description | Origin |
|---|---|---|
| assets/coffee.png | Coffee cup icon | Original AI-assisted programmatic artwork |
| assets/sandwich.png | Sandwich icon | Original AI-assisted programmatic artwork |
| assets/muffin.png | Muffin icon | Original AI-assisted programmatic artwork |
| assets/snack_bandit.png | Chef-hatted raccoon with dark uniform | Original AI-assisted programmatic artwork |
| assets/student_1.png | Student wearing green hoodie | Original AI-assisted programmatic artwork |
| assets/student_2.png | Pink-haired student with headphones | Original AI-assisted programmatic artwork |
| assets/student_3.png | Student with blue jacket, glasses and purple beanie | Original AI-assisted programmatic artwork |

The café environment and illustrated opening use existing textures and Raylib drawing primitives.

The original assets were generated for this project and are intended for redistribution with the game.

No external artwork or custom font files are included.

## Original Audio Assets

All five WAV files were synthesized programmatically using Python/NumPy with ChatGPT assistance.

The audio was created specifically for Campus Café without using existing compositions, external music, samples, voices, or third-party recordings.

| Asset | Purpose |
|---|---|
| assets/audio/cafe_theme.wav | Original eight-bar background music loop |
| assets/audio/served.wav | Successful customer order |
| assets/audio/mistake.wav | Incorrect order, timeout, or raccoon raid |
| assets/audio/defend.wav | Successful raccoon defence |
| assets/audio/finish.wav | End-of-shift feedback |

The project owner permits redistribution of these original audio assets with the game.

No third-party audio license is required for these original files.

## Dependencies and Licenses

### Odin

Odin programming language and standard library.

- Website: https://odin-lang.org/
- License: BSD-3-Clause

### Raylib

Used for game rendering, input, audio, and resource management.

- Website: https://www.raylib.com/
- License: zlib/libpng
- Included through Odin's vendor:raylib package.

### Python, Pillow and NumPy

Used during the creation of original visual and audio resources.

These tools are not required to run the compiled Campus Café game.

### Fonts

Campus Café uses Raylib's built-in default font.

No separately downloaded font files are included.

Applicable dependency license notices must be retained. Any separately redistributed runtime DLLs must include their applicable licenses.

## Gameplay Trailer and Screenshots

ChatGPT assisted with editing the promotional gameplay trailer and extracting five gameplay screenshots from actual recordings supplied by the developer.

The trailer includes gameplay footage, title cards, captions, transitions, and game audio.

The screenshots were extracted from actual gameplay and formatted to 1920 × 1080 with side padding to preserve the original aspect ratio.

No AI-generated gameplay screenshots were used as evidence of implemented features.

## Final Boss Presentation Videos

ChatGPT assisted with:

- Preparing the presentation structure.
- Preparing the speaking script.
- Organizing the single presentation slide.
- Displaying the original architecture diagram.
- Editing the technical presentation.
- Editing the gameplay demonstration.
- Displaying documented balancing values.
- Combining recorded gameplay, narration, and supporting visuals.

The developer supplied the original gameplay recordings and spoken presentation.

Some recordings captured PowerShell rather than the intended gameplay or configuration editor. Supporting footage and documented balancing values were used during editing.

The actual live configuration edits and end-of-shift results were not visibly captured in the footage used for the edited gameplay demo.

## Documentation

ChatGPT assisted with preparing and revising:

- README.md
- Game Design Document
- Architecture documentation
- Playtesting documentation
- Checkpoint documentation
- Postmortem
- Final verification records
- Store listing
- Attribution documentation

The developer is responsible for reviewing all documentation and ensuring that technical explanations and personal reflections accurately represent the project and development experience.

## Academic Accountability

Actual external playtesting feedback, local build results, and external computer testing confirmation were supplied by the developer.

AI assistance does not replace genuine playtesting, code comprehension, personal reflection, or final verification.

The project successfully compiled and passed all 20 automated tests. External Windows testing was reported successful by the developer.

GitHub publication has also been confirmed by the developer.

No fictional test results, player quotations, or comparative playtesting measurements have been included.