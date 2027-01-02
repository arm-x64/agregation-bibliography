
- 2027-01-02T02:31:38+01:00: `python scripts/review/audit_385_current_holdings.py > logs/metadata/385_current_holdings.txt 2>&1`; exit 0. All current collection candidate rows.

- 2027-01-02T02:31:58+01:00: `python scripts/review/audit_385_current_holdings.py` corrected physical jury range to pp153–187 (188 begins online) and high recall wrapped titles; exit 0.

- 2027-01-02T02:32:21+01:00: `python scripts/review/review_385_current_differences.py`; exit 0. All jury rows compared against full raw transcription including lexical differences.

- 2027-01-02T02:32:29+01:00: `python -B scripts/review/extract_cyu_cover_evidence.py data/original/html/cyu.libguides.com__c.php-questionmark-g=673239-ampersand-p=5093681.html`; exit 0.

- 2027-01-02T02:32:29+01:00: `python -B scripts/review/extract_cyu_ebook_evidence.py data/original/html/cyu.libguides.com__c.php-questionmark-g=673239-ampersand-p=5093681.html`; exit 0.

- 2027-01-02T02:32:48+01:00: `python scripts/review/join_385_cyu_links.py`; exit 0. Join exact original card ordering; title recall indicates possible OCR.

- 2027-01-02T02:33:38+01:00: Relecture ciblée des 16 indices de qualificatifs, 13 divergences de mots, 12 notices IREMS et 18 liens CY ; zéro attribution sûre. Rapport docs/385_current_holdings_audit.md.
