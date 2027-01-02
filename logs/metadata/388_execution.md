# Checkpoint 388 publication

- 2027-01-02T04:04:45Z — python3 -B scripts/review/check_date_edition_388_queue.py ../catalogue387-root.json; exit 0. Prior queue 3288 keys preserved, exact additions.

- 2027-01-02T04:04:45Z — python3 -B scripts/review/update_388_documentation.py; exit 0.
- 2027-01-02 04:04:45 UTC — `bash scripts/bash/restore_388_publish_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/test388-publish` started, base 6c45c5b0b23168602d409047877fdb54cac40f54.
- Success: 21 protected fingerprints including dependency; exact preview/apply, rollback and replay, unaffected fields unchanged, independent restore and undo to 387, all 23 baseline fingerprints matched. SHA-256: e6f24468bbaff8ca87145ac701c5e30fd89aca90ce6d4a2adcd2ee6847453718  agregation-enriched-2320-388.dump.
- 2027-01-02 04:05:03 UTC — publication validation exit 0. Reports retained in isolated scratch.

- 2027-01-02T04:05:18Z — normalized trailing empty TSV final cells to dash (columns preserved) and trailing spaces on new publisher logs, raw isolated outputs retained.

- 2027-01-02T04:05:22Z — trimmed trailing display whitespace in new Sudoc log, raw output retained.
- 2027-01-02 04:10 UTC — source a4dbf9c55bac19370d624ba8b80e085770528976; manifest 3c4e0db459542f61c541139f6a8c1d9fe5c2009a; CI [53245967499](https://github.com/arm-x64/agregation-bibliography/actions/runs/53245967499) succeeded; local catalogue_manifest_test.py and catalogue_manifest.py exit 0, byte-identical manifest. Historical work pin unchanged.
- Synchronisation [53246077182](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53246077182) and promotion [53246236088](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/53246236088) succeeded; Explorer commit e2605570cc807e2f602373bfaf9f9f9b8c03994b. Independent live commands `python3 -B scripts/review/verify_388_live.py ../catalogue387-root.json <staging>` and all 3 sites exit 0; catalogue SHA-256 dbc997ea28548bf30e70d1509344f4e5a96a4c21fbed91dc295366d19a53f8f0, graph 1024400b4de6063413b65ae5ed677b36669c445d8ab6f589725161d1230fc583. Exact 36 records +35 publication years, +3 edition labels; 795 ISBN, 1118 years, 402 editions; all protected fields, 107 edges, no personal data/D1 change.
