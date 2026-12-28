# README compaction verification — 2026-12-28

Parent: `d731386e395bb9b131558f28c2bbb95a5d74c7a4`. The README is now 359 words (previously 1,537); detailed replay, historical checkpoints, and linked-author editing instructions moved to `docs/catalogue_guide.md`.

- 2026-12-28 13:31 CET: saved and ran `python3 scripts/review/check_readme_guide_links.py` in a fresh `work` clone. Success: 75 local links resolve, four inbound restore anchors retained, exact restore command block unchanged. `git diff --check` passed. No database or migration executed.
- 2026-12-28 13:32 CET: pinned the validation baseline to the pre-edit commit for reproducibility; reran the same command successfully with identical results. Earlier historical logs are unchanged.
