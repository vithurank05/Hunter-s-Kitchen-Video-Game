# Campus Café — Game Design Document

**Developer:** Vithuran Kankatharan
**Course:** CSCI 4160U — Game Development
**Submission:** Final Boss
**Version:** Final — December 2026

---

## 1. Game Overview

Campus Café is a cozy, single-player, 2D time-management game where players manage a university café during a busy shift.

Players must prepare customer orders, calculate accurate prices, and serve students before their patience expires.

The main twist is a mischievous raccoon bandit that interferes with customers, forcing players to balance customer service with enemy management.

### Project Information

| Category | Description |
|---|---|
| Game name | Campus Café |
| Genre | Time Management / Casual / Strategy |
| Platform | Windows Desktop |
| Programming language | Odin |
| Framework | Raylib |
| Players | Single-player |
| Full shift | 10 minutes |
| Demo shift | 4 minutes |
| Target audience | Casual and time-management players |

---

## 2. Design Pillars

- Speed versus accuracy.
- Simple actions with increasing pressure.
- Readable customer orders and prices.
- Meaningful prioritization and multitasking.
- A welcoming café atmosphere.
- Increasing difficulty throughout the shift.

The game should remain approachable while challenging players to improve their decision-making and efficiency.

---

## 3. Core Gameplay Loop

1. Read the customer's order.
2. Select the correct student.
3. Assemble the requested food quantities.
4. Calculate and enter the exact price.
5. Serve the customer before their patience expires.
6. Defend customers against the raccoon when necessary.
7. Repeat under increasing pressure.
8. Review the final results.

The primary gameplay challenge is completing accurate orders while managing multiple competing responsibilities.

---

## 4. Gameplay Mechanics

### Primary Mechanics

- Reading customer orders.
- Preparing the correct food items.
- Calculating the total price.
- Serving accurate orders.

### Secondary Mechanics

- Selecting and prioritizing customers.
- Managing customer patience.
- Defending customers against the raccoon.
- Clearing and correcting incorrect orders.
- Managing multiple active customers.

### Tertiary Mechanics

- Revenue tracking.
- Difficulty selection.
- Shift progression.
- Results and performance feedback.
- Replay functionality.
- Screenshot capture.

---

## 5. Food and Pricing

| Food | Price |
|---|---:|
| Coffee | $3 |
| Sandwich | $5 |
| Muffin | $4 |

Players must prepare the exact requested quantities and enter the correct total price.

Incorrect food quantities or prices result in a three-second patience penalty.

Switching customers clears the current tray and charge.

---

## 6. Objectives and Win/Loss Conditions

The player must complete the required number of accurate customer orders before the shift ends.

| Difficulty | Four-Minute Demo | Ten-Minute Shift |
|---|---:|---:|
| Easy | 10 orders | 25 orders |
| Medium | 12 orders | 30 orders |
| Hard | 14 orders | 35 orders |

### Success

The player successfully completes the required number of orders before the shift ends.

### Failure

The player finishes the shift without meeting the required order target.

The results screen provides performance feedback and allows the player to replay the game.

---

## 7. Difficulty and Progression

| Parameter | Easy | Medium | Hard |
|---|---:|---:|---:|
| Starting patience | 52s | 40s | 36s |
| Base spawn interval | 13s | 10s | 8s |
| Patience decay setting | 6 | 10 | 18 |
| Raccoon enabled | No | Yes | Yes |

### Opening Phase

Players begin with simpler orders and more manageable customer arrivals.

### Lunch Rush

Orders become more complex, requiring players to manage multiple food items and customers.

### Final Bell

Customer arrivals become more frequent, patience becomes more demanding, and larger orders increase the pressure.

Difficulty and progression values are controlled through external configuration files.

---

## 8. Raccoon Bandit

The raccoon bandit introduces an additional challenge on Medium and Hard difficulty.

The raccoon uses five behavioural states:

1. Patrol
2. Stalking
3. Stealing
4. Stunned
5. Retreating

The raccoon prioritizes customers with lower patience and approaches them using seek and arrive steering behaviours.

During a raid, the raccoon reduces customer patience.

Players can interrupt its behaviour by pressing F near the selected customer or clicking the raccoon.

Easy mode disables the raccoon to allow new players to learn the primary gameplay mechanics.

---

## 9. Intended Player Experience

Campus Café aims to create a combination of comfort, urgency, satisfaction, and challenge.

Players should initially feel welcomed by the café environment before gradually experiencing the pressure of a busy shift.

Successfully completing orders should feel rewarding, while the raccoon encourages players to react quickly and reconsider their priorities.

### Target Player

- Casual players.
- Fans of restaurant management games.
- Players who enjoy improving their performance.
- Players who enjoy multitasking and time-management challenges.

### Intended Pleasures

- Challenge.
- Visual and audio sensation.
- Achievement.
- The satisfying rhythm of repeated customer service.

---

## 10. Inspirations

### Game Inspirations

- Overcooked — service pressure and multitasking.
- Papa's Games — customer orders and food preparation.
- Restaurant management games — accuracy, customer satisfaction, and progression.

### Non-Game Inspirations

- University campus cafés.
- Real-world food service environments.
- Busy lunchtime queues.
- Customer service and prioritization.

These inspirations influenced the design but are not affiliations or sources of copied assets.

---

## 11. Visual and Audio Design

The game uses a cozy café environment with original illustrated student characters, food icons, and a chef-hatted raccoon.

The visual design emphasizes:

- Readable customer speech bubbles.
- Clear customer patience indicators.
- A continuous café counter.
- Visible food tray contents.
- Selected customer highlighting.
- Contextual gameplay instructions.

Original background music and four sound effects provide feedback for successful orders, mistakes, raccoon defence, and shift completion.

The game also includes a skippable 15-second illustrated opening cinematic.

---

## 12. Technical Design

The game uses:

- Separation of input, update, and rendering.
- Finite state machines.
- Seek and arrive steering behaviours.
- Load-once resource management.
- Data-driven gameplay configuration.
- Automated regression tests.

See `architecture.svg` for the game architecture and `architecture.dot` for the diagram source.

---

## 13. Scope Management

### Must-Have Features

- Title screen and instructions.
- Three food items.
- Customer order generation.
- Food preparation and price calculation.
- Customer patience.
- Multiple customers.
- Revenue and shift timer.
- Results and restart.
- Difficulty progression.
- Raccoon AI.
- Basic sound.

### Additional Completed Features

- Illustrated student characters.
- Improved café environment.
- Visual order bubbles.
- Contextual player guidance.
- Original music and sound effects.
- Opening cinematic.
- Four-minute demonstration mode.

### Features Deliberately Excluded

- Multiplayer.
- Multiple café locations.
- Character movement through the kitchen.
- Combat systems.
- Progression upgrades.
- Persistent high scores.
- Combo and streak systems.
- Advanced animations.

The game remains focused on one café, three food items, and a complete service loop.

---

## 14. Playtesting and Balancing

Two external testers, Brandon and Abirami, tested the game during CP6.

Both enjoyed the gameplay but found Hard mode particularly challenging.

Managing the raccoon while completing customer orders was identified as overwhelming on Medium and Hard.

Based on this feedback, Hard mode's starting customer patience was increased from 32 seconds to 36 seconds.

This represents a 12.5% increase.

The raccoon remained active to preserve the intended challenge.

A quantitative before-and-after player-performance comparison was not recorded.

See `playtest.md` for the complete balancing record.

---

## 15. Feature Freeze and Final Changes

The original CP6 feature freeze was declared on November 27, 2026.

The following final presentation and completeness improvements were requested after the freeze:

- Illustrated opening story.
- Explicit order completion targets.
- Four-minute demonstration mode.
- Original audio integration.
- Improved visual feedback and contextual guidance.
- Final bug fixes and release preparation.

These are disclosed post-freeze changes and are not represented as features that existed during the original CP6 submission.

No additional levels, multiplayer systems, progression upgrades, or unrelated mechanics were introduced.

---

## 16. Final Verification

The final project was successfully compiled on December 7, 2026.

- Automated tests: 20/20 passed.
- Windows x64 release: Successfully generated.
- External Windows testing: Passed, as confirmed by the developer.
- Gameplay trailer: Completed.
- Five gameplay screenshots: Completed.
- Technical presentation: Completed.
- Gameplay demonstration: Completed.

Additional verification details are available in `FINAL-VERIFICATION.md` and `evidence/FINAL-RUN-RECORD.md`.

---

## 17. Final Design Statement

Campus Café combines customer service, mental arithmetic,
time management, and enemy interference into a focused
single-player experience.

The final game retains its original café management identity
while introducing increasing difficulty, visual personality,
and meaningful player decisions.