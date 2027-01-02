# B15 structural audit
- 2027-01-02T01:31:34Z — python3 -B scripts/review/audit_385_html_structure.py ../bib-384 ../catalogue384-root.json; exit 0. Output 385-html-output.txt.

- 2027-01-02T01:32:01Z — python3 -B scripts/review/audit_385_html_residual.py ../bib-384 ../catalogue384-root.json; exit 0. Supplementary 70% title-token and author overlap, no title-only candidate.

- 2027-01-02T01:32:31Z — python3 -B scripts/review/summarize_isbn_completion_385.py ../bib-384 ../catalogue384-root.json; exit 0. Totals and exact hold/added queue-to-projection reconciliation.

- 2027-01-02T01:33:30Z — from bib-384: python3 -B scripts/review/verify_384_live.py ../catalogue383-root.json https://invariant.fun https://www.invariant.fun https://invariant-bibliography-staging.cloudflare-broadside020.workers.dev; exit 0. All 3 environments compared to baseline and ISBN-only delta.
