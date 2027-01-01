# Pass A3 journal

- `python scripts/review/inspect_373_prior_evidence.py > logs/metadata/373_evidence_candidates.txt`: exit0 ; cinq réserves datées strictement sélectionnées après exclusion de B3.
- `bash scripts/review/check_373_shortlink.sh > logs/metadata/373_shortlink_output.txt`: exit0 ; réponse HTTP 301, destination dp/2340097991, aucun suivi vers marchand.
- `python scripts/review/check_373_dated.py > logs/metadata/373_dated_screen.txt`: exit0 ; 402 HOLD datés, contrôle normalisé ISBN10/13 des quatre candidats 1090/1619/1816/2210 sans collision.
- `python scripts/review/check_373_authority.py > logs/metadata/373_authority_output.txt`: exit0 ; cinq PPN et notices UNIMARC exactes, 1090 imprimé 2024 distinct de numérique, 2442 DL1994, 2215 2015, 2214 double ISBN, 1438 imprimé. Aucun contenu de livre récupéré.
- Contrôles indépendants des pages originales PDF/HTML, métadonnées publiques, liens et site auteur : résultats et URL consignés dans `docs/373_dated_audit.md`. Une nouvelle manifestation certaine, les réserves restantes ne sont pas modifiées.
