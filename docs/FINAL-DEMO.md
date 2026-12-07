# Campus Café — Final Boss Recorded Presentation

**Developer:** Vithuran Kankatharan
**Course:** CSCI 4160U — Game Development
**Submission:** Recorded Final Presentation
**December 2026**

## Presentation Format

The Final Boss presentation was prepared in recorded
video format following the professor's approval of an
alternative to the in-person presentation.

The presentation consists of two separate videos.

| Video | Duration |
|---|---|
| Gameplay Demonstration | 5 minutes 3 seconds |
| Technical Presentation | 3 minutes 51 seconds |
| Combined duration | 8 minutes 54 seconds |

## Presentation Files

- `presentation/Campus-Cafe-Gameplay-Demo.mp4`
- `presentation/Campus-Cafe-Technical-Presentation.mp4`

These videos are separate from the 67-second store trailer.

## Part 1 — Gameplay Demonstration

The gameplay demonstration covers:

- Introduction to Campus Café.
- Opening story and menu.
- Core customer order mechanics.
- Food preparation.
- Manual price calculation.
- Customer patience and time pressure.
- Easy, Medium, and Hard difficulty.
- Raccoon targeting and enemy behaviour.
- Player defence against the raccoon.
- Difficulty balancing and configuration values.

The demonstration uses actual gameplay recordings
provided by the developer.

## Part 2 — Technical Presentation

The technical presentation uses one presentation slide,
the original architecture diagram, and the developer's
spoken explanation.

### Course Concepts

1. Finite State Machines.
2. Seek and Arrive Steering Behaviours.
3. Data-Driven Design.

### Architecture

The architecture explanation covers:

- Separation of input, update, and rendering.
- Overall game states.
- Five raccoon AI states.
- External configuration files.
- Resource management.

## Balancing Values

| Parameter | Before | After |
|---|---:|---:|
| Medium customer patience | 34s | 40s |
| Medium spawn interval | 9s | 10s |
| Medium bandit scan interval | 4s | 5s |
| Medium raid patience loss/sec | 7 | 5 |
| Hard customer patience | 32s | 36s |

The Hard patience adjustment was made following
feedback from Brandon and Abirami.

The increase represents a 12.5% adjustment.

The earlier CP4-to-CP5 values represent design changes
rather than measured improvements in player performance.

## What Went Well

- Separation of gameplay and rendering architecture.
- Distinctive raccoon artificial intelligence.
- Data-driven balancing and external playtesting.

## What Did Not Go Well

- Technical integration and compilation issues.
- Overcrowded interface in earlier versions.
- Difficulty balancing and overwhelming raccoon pressure.

## Final Build Results

- Local compilation: Successful.
- Automated tests: 20/20 passed.
- Windows release: Generated successfully.
- External Windows computer testing: Passed,
  as confirmed by the developer.

## Recording and Editing

The original gameplay and presentation recordings were
provided by the developer.

ChatGPT assisted with video editing, transitions, slide
placement, architecture diagram placement, and the
presentation of documented balancing values.

Some recordings captured PowerShell instead of the
intended gameplay or configuration editor.

Supporting gameplay footage and documented configuration
values were used in the edited presentation.

The actual live configuration edits and end-of-shift
results were not visibly captured in the original footage
used for the edit.

## Submission

The gameplay demonstration and technical presentation
are provided as separate MP4 files.

The gameplay trailer and five promotional screenshots
are located in the `store/` directory.