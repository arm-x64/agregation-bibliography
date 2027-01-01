# Journal A4

- `python scripts/review/inspect_374_gaps.py > logs/metadata/374_candidate_gaps.txt` : exit0, 1136 HOLD sans date p2/p5, 106 motifs de preuve insuffisante, huit B4 exclus et 98 motifs A4 conservés.
- `python scripts/review/check_374_authority.py > logs/metadata/374_authority_output.txt` : exit0, ISBN2PPN et XML pour 209/241/1222, ancienne et nouvelle Fresnel, Gramain 404. BnF titre/auteurs : Moret unique imprimé avec ISBN10, Hammad/Taranco exact ISBN10, Gramain unique sans ISBN.
- `python scripts/review/check_374_candidates.py > logs/metadata/374_collisions.txt` : exit0, nine early ISBN checks no equivalent collision, no matching same-title/roster record.
- `python scripts/review/check_374_hammad.py > logs/metadata/374_hammad_output.txt` : exit0; exact Hammad/Taranco PPN000845272 and duplicate misattributed unrelated PPNs identified, alternative commercial number 404.
- Source/archive and public metadata corroboration: Moret author CV, OBNB, Finna, Fresnel exact Lyon archive physical cutoff and publisher, Hammad BnF and Sudoc title/admissible ISBN. No protected publication retrieved. Three positive decisions and 95 retained holds, see `docs/374_evidence_audit.md`.
