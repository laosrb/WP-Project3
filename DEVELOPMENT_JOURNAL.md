# Santa's Workshop — Development Journal

## Phase 0 — Repository isolation (2026-12-10)

**Decision:** Use this project folder as the only GitHub repository (`laosrb/WP-Project3`), not the parent Web Programming course folder.

**Why:** The parent folder is an accidental git root with no commits and tracks homework, zips, and other courses. Committing from there could publish credentials or unrelated files.

**Trade-off:** Nested git (this folder inside a parent `.git`) is slightly confusing in File Explorer. Benefit: GitHub history contains only Santa's Workshop.

**Not done yet:** MySQL schema, puzzle engine, PHP API. No performance measurements (nothing to measure).

