# Step 324 published archive verification

Local test on 2026-12-28 (UTC), PostgreSQL 17.12. Base [29c8eaf](https://github.com/arm-x64/agregation-bibliography/commit/29c8eaf97c3ec3c369970b8964e55d3e33ed0be3) with the runner changes in this commit. All databases were created in isolated clusters and both servers stopped cleanly. The archives in Git were left unchanged.

## 15:27:35–15:28:17 UTC — Rebuild step 320

```bash
LD_LIBRARY_PATH=$PWD/../pg/usr/lib/x86_64-linux-gnu bash scripts/bash/export_metadata_checkpoint_320.sh ../pg/usr/lib/postgresql/17/bin ../rebuild320
```

SUCCESS (exit 0). Restored step 213, ran 107 migrations and 58 rollback previews, and verified the protected data. The rebuild matched all step 320 reference fingerprints before and after restoring the new archive. Both checksum checks passed.

## 15:28:25–15:28:51 UTC — Compare both step 324 restores

```bash
LD_LIBRARY_PATH=$PWD/../pg/usr/lib/x86_64-linux-gnu bash scripts/bash/export_metadata_checkpoint_324.sh ../pg/usr/lib/postgresql/17/bin ../rebuild324
```

SUCCESS (exit 0). The [test runner](../../scripts/bash/restore_324_test.sh) in export mode verified the checked-in 320 archive and replayed steps 321–324. The two archives passed their own SHA-256 checks.

| Archive | SHA-256 |
| --- | --- |
| Published 324 | `e198b803878417fe62ea8c7fc3b206d59ff8adb8ea4ff663ffb9a9ed88171453` |
| Local rebuild | `57c22877fd9b97943a616eb7c2e9964c204e0a8b0f1621b3047e5d14644e0be6` |

Both restores passed `verify_324_catalogue.sql`, `324_dependency_cycles.sql`, `10_validate_database.sql` and both metadata audits. Each matched all 23 logical fingerprints. Only `dependency` changed since 320.

- 2,310 books, 3,082 imports, 3,211 citations, 564 stock rows, 1,236 copies, 1,203 authors and 3,865 credits.
- 8 essential and 14 recommended dependencies, 53 reachable pairs, maximum depth 5 and zero cycles.
- All four undo checkpoints matched. Eleven expected refusals returned psql status 3 with the correct diagnostics. No unexpected errors or warnings.

## 15:28:57 UTC — Documentation

`python3 scripts/review/check_readme_guide_links.py` — SUCCESS (exit 0). Verified 140 local links, four replay anchors and both restore procedures.
