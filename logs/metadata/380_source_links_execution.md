# B10 execution journal

- 2027-01-01T23:51:11Z — python3 -B scripts/review/audit_380_source_links.py ../bib-379 ../catalogue379-root.json; read-only 379 baseline 8da3f64e27dbd85651d3b9b79e28b574d709832f, exit 0. All original CSV/PDF/HTML links classified; 380_source_links.txt/tsv and coverage.tsv.
- 2027-01-01T23:51:32Z — dependency check `python3 -c 'import bs4; print(bs4.__version__)'` failed (bs4 not installed); exact code preserved as scripts/review/check_380_html_parser_dependency.py; standard library HTMLParser used, no new dependency.
- 2027-01-01T23:51:47Z — python3 -B scripts/review/check_380_shortlink_context.py ../bib-379; read-only exact anchor text, exit 0. Queries omitted in published context.
- 2027-01-01T23:52:22Z — bash scripts/review/check_380_shortlink_destinations.sh; public HEAD only, no merchants fetched, exit 0. Redirect observations and warnings in 380_shortlink_destinations.txt.
- 2027-01-01T23:52:58Z — python3 -B scripts/review/check_380_shortlink_authority.py ../catalogue379-root.json; validate checksums, equivalent ISBNs, national metadata only, exit 0.
- 2027-01-01T23:53:23Z — python3 -B scripts/review/redact_380_source_link_report.py; exit 0. Public report retains exact base URL, query/session parameters omitted, raw scratch retained.
14fc217e4ce58c71c1726eadae1418855f2c7e0b015c6c8a62a13c7e297c501a  logs/metadata/380_source_links.tsv
c3d679aaebc42fdf4ab10988f872f1406bfe0c4af36c9d5c5eae19317315b961  logs/metadata/380_source_links_public.tsv
- 2027-01-01 23:53:57 UTC — recherche bibliographique ciblée moteur web: titres correspondant à 2493/2505/2513, pages éditeur et témoins; conclusion documentée et contrôlée par Sudoc.
- 2027-01-01 23:55:30 UTC — trimmed line-end spaces/CR in copied audit reports for git diff --check; all exact raw output preserved in independent audit and agent workspace, public query redaction retained.
