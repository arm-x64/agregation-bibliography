# A5 execution journal

- 2027-01-01 22:30:31 UTC — python scripts/review/inspect_375_candidates.py, exit 0. Live 374 projection, read-only authority screening, outputs 375_candidate_occurrences.tsv and 375_candidates_output.txt.

- 2027-01-01 22:32:13 UTC — python scripts/review/check_375_authority.py exit 0, output 375_authority_output.txt. Four ISBN authority checks and three title-author queries.

- 2027-01-01 22:32:30 UTC — python scripts/review/check_375_candidates.py exit 0. All candidate stems screened against all stored identifiers incl invalid legacy checksums, target intersections and author-family comparison.

- 2027-01-01 22:32:40 UTC — python scripts/review/check_375_authority_extra.py exit 0. Four additional ISBN authority checks and three title-author queries.
