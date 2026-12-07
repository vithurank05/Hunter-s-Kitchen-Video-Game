# Campus Café — Architecture Postmortem

**Developer:** Vithuran Kankatharan  
**Course:** CSCI 4160U — Game Development  
**Submission:** Final Boss  
**December 2026**

## Project and Scope

Campus Café is a time-management game where players operate a café and serve students during a campus rush. Players must read customer orders, select the correct food quantities, calculate the total price, and serve customers before their patience runs out.

The main twist is a raccoon bandit that targets students and reduces their patience unless the player intervenes. My goal was to combine traditional café management with mental math, prioritization, and multitasking to create a challenging but enjoyable experience.

The game was developed using Odin and Raylib. Throughout the semester, it progressed from basic gameplay and architecture to resource management, artificial intelligence, difficulty balancing, external playtesting, and final presentation polish.

## Three Things That Went Well

### 1. Architecture Made Development Easier

One of the most successful aspects of the project was separating input, update, and rendering logic. This allowed me to make changes to the game's appearance without unnecessarily modifying the underlying gameplay mechanics.

The game uses different states to manage the title screen, introduction, gameplay, pause menu, and results screen. This structure helped prevent gameplay actions, such as reducing customer patience or spawning customers, from continuing while the game was paused.

Customer information is stored in a fixed-size collection, while player actions are captured through an Actions record and passed into the update logic.

Although this approach is less flexible than a complete entity-component system, it was appropriate for the size and scope of my game.

This architecture helped me expand the project throughout the semester without having to completely rewrite the original gameplay loop.

### 2. Enemy Design and Resource Management

The raccoon bandit became one of the most distinctive features of Campus Café.

The raccoon uses a finite state machine with five states:

- Patrol
- Stalking
- Stealing
- Stunned
- Retreating

These states allow the raccoon to identify customers, approach them, attempt to steal their food, and respond when the player intervenes.

The raccoon prioritizes customers with lower patience, creating additional pressure for the player.

Seek and arrive steering behaviours were used because the café contains a relatively open movement area. Using A* pathfinding would have introduced unnecessary complexity for this environment.

Resource management was another successful aspect of the project. Textures and sound effects are loaded during initialization and reused throughout gameplay rather than repeatedly loading them during rendering.

Together, these techniques helped create a more complete and distinctive gameplay experience.

### 3. Playtesting and Data-Driven Balancing

External playtesting helped me identify problems that I did not immediately notice during development.

My friend Brandon and my sister Abirami tested the game. Both enjoyed the overall experience but found Hard mode particularly challenging. They also found it difficult to manage the raccoon while completing customer orders on Medium and Hard.

Based on their feedback, Hard mode's starting customer patience was increased from 32 seconds to 36 seconds, representing a 12.5% increase.

| Parameter | Before | After |
|---|---:|---:|
| Hard customer patience | 32 seconds | 36 seconds |

I kept the raccoon active because it is an important part of the game's identity. Easy mode provides an opportunity for new players to learn the core mechanics without dealing with the enemy.

Storing balancing values in external configuration files made adjustments easier because I could modify settings without changing the underlying game logic.

Although the adjustment was implemented, a quantitative before-and-after external playtest was not recorded.

## Three Things That Did Not Go Well

### 1. Technical Integration and Repeated Revisions

Throughout development, some implementations required multiple revisions before they worked as intended.

During CP3, an early implementation replaced more of the existing CP2 project than intended. Other revisions introduced Odin compilation issues involving struct initialization, Boolean values, string types, and coordinate calculations.

These issues delayed progress and demonstrated the importance of preserving existing functionality when introducing new features.

In future projects, I would make smaller changes, test each feature individually, and verify compilation immediately after integrating new code.

### 2. Interface Design and Player Guidance

The earlier versions of the game did not fully capture the café environment I originally envisioned.

The interface contained too much text, and customers were initially represented through basic cards rather than visually engaging characters. Some food assets were also missing during earlier development stages.

Several revisions were necessary to introduce student characters, visual speech bubbles, food sprites, a continuous café counter, and a clearer gameplay interface.

The final version also introduced contextual hints, a progress indicator, an incoming-bandit warning, and accessible controls.

This experience taught me that a mechanic can function correctly from a programming perspective while still being difficult for a player to understand.

In future projects, I would prioritize interface readability and first-time player guidance earlier in development.

### 3. Balancing Multiple Gameplay Mechanics

Balancing the game was more difficult than I originally expected.

The raccoon was designed to create an additional challenge, but its presence required players to divide their attention between customer orders, food preparation, price calculations, and enemy defence.

External playtesting revealed that these combined responsibilities could become overwhelming, particularly on Medium and Hard.

Increasing Hard mode's customer patience from 32 to 36 seconds was one response to this feedback. However, further comparative playtesting would be useful to determine whether additional adjustments are necessary.

This taught me that increasing difficulty does not automatically create a better gameplay experience. Difficulty must remain challenging while allowing players to understand and respond to the game's mechanics.

## Final Implementation and Verification

The final version of Campus Café includes:

- A skippable illustrated opening cinematic.
- Easy, Medium, and Hard difficulty settings.
- A four-minute demonstration mode.
- A ten-minute full gameplay mode.
- Explicit success and failure objectives.
- Music and sound effects.
- Improved customer and raccoon visuals.
- Contextual gameplay instructions.
- End-of-shift results and replay functionality.

The raccoon also tracks a customer identifier alongside its target slot to prevent it from accidentally attacking a replacement customer.

Final polishing addressed issues involving results-screen difficulty labels, countdown rounding, and screenshot overwriting.

The final presentation and completeness improvements occurred after the original November 27 CP6 feature freeze and are documented as post-freeze additions.

On December 7, 2026, the project was successfully compiled using the Odin dev-2026-09-nightly compiler.

All 20 automated tests passed, and a playable Windows x64 release ZIP was successfully generated.

| Verification | Result |
|---|---|
| Local compilation | Successful |
| Automated tests | 20/20 passed |
| Windows release ZIP | Successfully generated |
| Gameplay recordings | Completed |
| Gameplay trailer | Completed |
| Five gameplay screenshots | Completed |
| Technical presentation | Completed |
| Gameplay demonstration | Completed |
| External Windows computer test | Passed |
| GitHub publication | Yes — developer confirmed |

The playable Windows release was successfully tested on another computer, and no issues were reported during that testing.

Together with successful local compilation and all 20 passing automated tests, this provides additional confidence in the release's functionality.

These results do not establish that the game is completely bug-free or compatible with every Windows computer. Individual manual regression outcomes and quantitative comparative playtest measurements were not separately recorded.

## What I Would Do Differently

If I were to develop Campus Café again, I would focus on establishing a clear visual identity earlier, conducting external playtests throughout development, and introducing new features through smaller, more manageable changes.

I would also collect more quantitative playtesting information, such as completed orders, missed customers, successful defences, and completion rates. This would allow me to evaluate balancing changes more accurately.

Finally, I would prioritize testing and documentation throughout development rather than leaving several verification tasks until the final submission period.

## AI Disclosure and Accountability

ChatGPT was used throughout the development process to assist with planning, code generation, debugging, resource management, artificial intelligence, balancing, automated tests, asset creation, synthesized audio, documentation, and video editing.

The external playtester feedback came from actual players. No fictional playtest measurements or player quotations have been included.

AI assistance helped support the development process, but understanding the implementation, reviewing the code, verifying gameplay behaviour, and accurately reporting the results remain my responsibility.

Asset sources, licenses, and AI-generated resources are documented in `ATTRIBUTION.md`.

This postmortem was prepared with AI assistance and is subject to my personal review and revision.

## Conclusion

Campus Café helped me understand how gameplay mechanics, software architecture, artificial intelligence, interface design, and player feedback contribute to the development of a complete game.

Although several features required repeated revisions, the project evolved from a basic café management system into a more complete game with distinct mechanics, multiple difficulty levels, and an identifiable visual style.

The most valuable lesson was that successful game development involves more than implementing features. It also requires understanding how players experience those features, responding to feedback, maintaining reliable code, and continuously testing the game.