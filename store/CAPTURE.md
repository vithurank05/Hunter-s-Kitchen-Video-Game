# Campus Café — Store Media Capture

**Developer:** Vithuran Kankatharan
**December 2026**

## Completed Store Media

All promotional gameplay media was prepared using
actual Campus Café gameplay recordings.

| Deliverable | Result |
|---|---|
| Gameplay trailer | Completed |
| Trailer duration | 67 seconds |
| Trailer resolution | 1920 × 1080 |
| Trailer format | MP4 |
| Gameplay screenshots | Five completed |
| Screenshot resolution | 1920 × 1080 |

## Gameplay Trailer

Location:

`store/trailer.mp4`

The trailer showcases:

- Campus Café introduction.
- Customer orders.
- Food preparation.
- Price calculation.
- Successful customer service.
- Raccoon behaviour.
- Player defence against the raccoon.
- Increasing gameplay difficulty.
- Closing title and developer credit.

The trailer uses actual gameplay recordings, title cards,
captions, transitions, and game audio.

No generated gameplay mockups were presented as
implemented gameplay.

## Gameplay Screenshots

Location:

`store/screenshots/`

Five distinct gameplay screenshots showcase the café,
customer orders, service mechanics, raccoon encounters,
player defence, and gameplay difficulty.

The screenshots were extracted from actual gameplay
recordings and formatted to 1920 × 1080.

Black side padding preserves the original game aspect ratio.

## Additional Screenshot Capture Instructions

To capture more screenshots:

1. Launch Campus Café.
2. Enter a gameplay session.
3. Press F12 to capture the current game frame.
4. Locate the generated capture_NNN.png file.

Screenshot numbering skips existing capture files
to prevent overwriting previous screenshots.

To export captures at 1920 × 1080, run:

```powershell
powershell -ExecutionPolicy Bypass -File .\tools\prepare_screenshots.ps1
```

## Recording Workflow

Gameplay can be recorded using OBS Studio or Windows
screen recording.

Record the actual game window rather than the terminal.

Retain game audio and avoid substituting concept
mockups for implemented gameplay footage.

## AI Disclosure

ChatGPT assisted with editing the gameplay trailer,
adding titles and captions, and extracting screenshots
from the developer's original gameplay recordings.

The footage represents the actual Campus Café game.

## Final Presentation Videos

The academic presentation videos are separate from
the promotional store trailer.

They are located in:

- `presentation/Campus-Cafe-Gameplay-Demo.mp4`
- `presentation/Campus-Cafe-Technical-Presentation.mp4`