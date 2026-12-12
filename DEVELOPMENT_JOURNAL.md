# Santa's Workshop — Development Journal

## Phase 0 — Repository isolation (2026-12-10)

**Decision:** Use this project folder as the only GitHub repository (`laosrb/WP-Project3`), not the parent Web Programming course folder.

**Why:** The parent folder is an accidental git root with no commits and tracks homework, zips, and other courses. Committing from there could publish credentials or unrelated files.

**Trade-off:** Nested git (this folder inside a parent `.git`) is slightly confusing in File Explorer. Benefit: GitHub history contains only Santa's Workshop.

**Not done yet:** MySQL schema, puzzle engine, PHP API. No performance measurements (nothing to measure).

## Phase 1 — Schema on Codd (2026-12-11)

Created tables in database `rbouapheng1`. Seeded `demo_elf` with one completed

session and one abandoned session. `player_skill` stayed at 0 until an explicit

UPDATE. After UPDATE: skill_rating=10, games_completed=1, abandoned_runs=1.

Abandoned rows are stored but do not change skill.