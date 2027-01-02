# 411 — vérification locale
- Base vérifiée : checkpoint410, SHA projection 2ca0ea4d5767f745b67075ce10f9855ed35fec9f1fa46fa6b5859c0ea0ca4194.
- Canonique 328cb46c4ae093ee1f731fe92ba97e5e6a0d205d585bd02d4e881c5302c6c763, CSV 2853701d69e0dee094f21f5e3c7c41192cf1b976c4860ba13df48450942f229c, file 9228e9e9f18bd13f1e875f1708e5408f34abf8639a3fc65a067923429886e95f.
- Huit notices : année +1, éditions +8, ISBN +0. Décisions et réserves durables dans les fichiers de revue.
- `bash scripts/bash/restore_411_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg411-metadata-review-final` PostgreSQL17.12 : exit0; six refus attendus; preview/apply/undo/replay, empreintes et invariants préservés.
- Aucune publication ou modification distante réalisée par l’agent de revue.
