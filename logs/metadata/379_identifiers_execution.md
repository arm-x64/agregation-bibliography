# B9 execution journal

- 2027-01-01T23:31:31Z — python3 -B scripts/review/inspect_379_identifiers.py ../bib-378 ../catalogue378-root.json; read-only 378 baseline e6448d1a8d76a87c4407d29280a77ee4a387635d, exit 0. Screen identifiers from projection, evidence, original CSV; 379_identifiers.txt/tsv.
- 2027-01-01T23:32:28Z — python3 -B scripts/review/audit_379_archive_identifiers.py ../bib-378 ../catalogue378-root.json; read-only archive scan, exit 0. Coverage and matched results in logs/metadata/379_archive_identifiers.txt, tsv.
- 2027-01-01T23:33:00Z — python3 -B scripts/review/audit_379_historical_identifiers.py ../bib-378; local historical note scan, exit 0. Output and evidence in 379_historical_identifiers.txt/tsv.
531b192cae0eb34d41b70513cafa06359b0f8bc000cab9545c2cc70009355f2a  logs/metadata/379_identifiers.tsv
82d914de116eb435019a384f90f125679c9a3312aac0863a3950db32f7809bcb  logs/metadata/379_archive_identifiers.tsv
9a800f812b498215587e202f0b54eb526ba39e31460a4deba634b9c37b182dde  logs/metadata/379_archive_identifier_coverage.tsv
ed910a9eadea4daab6f9acad54a153ab1a256d05fe7c8b465eb4e6d44b9c46ef  logs/metadata/379_historical_identifiers.tsv
- 2027-01-01T23:34:19Z — python3 -B scripts/review/check_379_root_authority.py ../catalogue378-root.json; independently check exact national manifestations, global equivalent ISBNs, exit 0.
- 2027-01-01 23:35:01 UTC — trimmed trailing whitespace on two copied B9 screen lines in TSV/TXT for git diff --check; exact raw copies and original hashes remain in audit workspace.
