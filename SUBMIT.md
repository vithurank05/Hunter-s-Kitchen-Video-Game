# Campus Café — Final Submission

**Developer:** Vithuran Kankatharan
**Course:** CSCI 4160U — Game Development
**Ontario Tech University**
**Fall 2026 — Final Boss**

## Project Overview

Campus Café is a completed single-player time-management
game developed using Odin and Raylib.

The project includes the complete game source, original
assets, difficulty configurations, development documentation,
playtesting evidence, promotional media, and recorded
Final Boss presentation.

## Build and Testing

The project successfully compiled on December 7, 2026,
using Odin dev-2026-09-nightly:a2fb372.

- Local compilation: Passed
- Automated tests: 20/20 passed
- Windows release generation: Passed
- External Windows computer testing: Passed,
  as confirmed by the developer.

To build and test the project, run:

```powershell
.\BUILD-AND-TEST.cmd
```

The release package is generated at:

`dist/CampusCafe-Windows-x64.zip`

The build transcript and SHA-256 checksum are also
generated in the dist directory.

If the release is rebuilt after configuration changes,
verify the new checksum and test the rebuilt archive.

## Required Documentation

- [README](README.md)
- [Game Design Document](docs/gdd.md)
- [Architecture Diagram](docs/architecture.svg)
- [Playtesting and Balancing](docs/playtest.md)
- [Postmortem](docs/postmortem.md)
- [Attribution and AI Disclosure](ATTRIBUTION.md)
- [Final Verification](docs/FINAL-VERIFICATION.md)
- [Final Runtime Record](docs/evidence/FINAL-RUN-RECORD.md)
- [Store Listing](store/store.md)

## Store Kit

The promotional store kit includes:

- A 67-second gameplay trailer.
- Five gameplay screenshots at 1920 x 1080.
- Short game description.
- About this game section.
- Nine Steam tags.
- Similar games.
- Controls and system requirements.
- Content note and AI disclosure.

Media locations:

- `store/trailer.mp4`
- `store/screenshots/`

## Recorded Final Boss Presentation

The recorded presentation was prepared following
the professor's approval of an alternative to the
in-person presentation.

The presentation consists of two separate videos:

| Video | Duration |
|---|---|
| Gameplay Demonstration | 5 minutes 3 seconds |
| Technical Presentation | 3 minutes 51 seconds |

Files:

- `presentation/Campus-Cafe-Gameplay-Demo.mp4`
- `presentation/Campus-Cafe-Technical-Presentation.mp4`

The technical presentation includes the single
presentation slide, architecture diagram, course concepts,
balancing decisions, playtesting feedback, and postmortem.

The edited demonstration includes documented balancing
values. Actual live configuration edits and end-of-shift
results were not visibly captured in the footage used
for the edit.

## GitHub Repository

https://github.com/vithurank05/Hunter-s-Kitchen-Video-Game

The original repository and semester checkpoint history
must be preserved when transferring the final project.

Do not overwrite or delete the original .git directory.
Do not initialize an unrelated replacement repository.

## Final Release Publication

Before publishing the final project:

1. Confirm all final configuration values.
2. Review the source and documentation.
3. Confirm all required screenshots and videos are included.
4. Review Git changes and check for private information.
5. Commit the final project to the original repository.
6. Push the final commit.
7. Create and push the final tag.
8. Publish a GitHub Release.
9. Attach the tested Windows release ZIP.
10. Verify public repository and release access.

Example Git commands, assuming the main branch:

```powershell
git status
git diff --stat
git add -A
git diff --cached --stat
git commit -m "Final Campus Cafe submission"
git push origin main
git tag -a final -m "Final Campus Cafe submission"
git push origin final
```

If the final tag already exists, inspect it before
making changes. Do not overwrite an existing tag blindly.

The dist and release-stage directories are excluded
from normal Git commits.

The compiled Windows ZIP should be attached to the
GitHub Release rather than committed to the source tree.

## Final Submission

Submit the public GitHub repository URL and both
presentation videos according to the professor's
submission instructions.

See README.md for installation, controls, gameplay,
architecture, and additional documentation.