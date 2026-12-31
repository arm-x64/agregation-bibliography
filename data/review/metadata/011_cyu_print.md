# Batch 011 — Further CY print edition identification

The archived CY print-book slider and cover filenames give edition-specific ISBNs. The cover image, title/author, and a second bibliographic source agree on the following seven records. Existing raw title and authorship remain unchanged, as do the original citations and inventory. All ISBNs below were blank. Consulted 2026-12-23.

| ID | ISBN | Publisher before → after | Year before → after | Edition before → after | Evidence |
|---:|---|---|---|---|---|
| 1653 | 9782748309959 | blank → Publibook | blank → 2005 | unspecified | [Publimath](https://publimath.fr/mcs05003/), CY Koha 111564; publisher imprint EPU |
| 1655 | 9782342009408 | blank → Publibook | blank → 2013 | unspecified | [BnF author bibliography](https://catalogue.bnf.fr/rechercher.do?index=AUT3&numNotice=12292381), [ISBN publication record](https://www.chasse-aux-livres.fr/prix/2342009402/annales-de-l-agregation-interne-de-mathematiques-2005-a-2013-dany-jack-mercier-9782342009408), CY Koha 166056 |
| 1670 | 9782100068104 | Ediscience unchanged | blank → 2003 | blank → Nouvelle édition | [BnF](https://catalogue.bnf.fr/ark:/12148/cb39065913w), CY Koha 97714; earlier 1999 edition distinct |
| 1681 | 9782493230195 | blank → Calvage & Mounet | blank → 2024 | blank → 2e édition revue et augmentée | [Publisher](https://www.calvage-et-mounet.fr/agregation-interne-analyse-resumes-de-cours-et-exercices-corriges-georges-skandalis), [ISBN-specific release date and edition](https://www.eyrolles.com/Sciences/Livre/agregation-interne-9782493230195/), CY cover explicitly states edition; publisher website article dated 2025 is not the book publication date |
| 1687 | 9782100484454 | blank → Ediscience | blank → 2004 | unspecified | [BnF](https://catalogue.bnf.fr/ark:/12148/cb392858799), CY Koha 105750. Paul Métier credited as collaborator, not silently added as principal author; schema lacks contributor roles |
| 1689 | 9782100498376 | Dunod unchanged | blank → 2006 | blank → 5e édition | [Perpinianum library](https://perpinianum.fr/Perpinianum/doc/SYRACUSE/370721/analyse-mpsi-cours-methodes-et-exercices-corriges-jean-marie-monier), [edition-specific record](https://www.decitre.fr/livres/analyse-mpsi-9782100498376.html), CY Koha 117900 |
| 1693 | 9782868836816 | EDP Sciences unchanged | 2004 unchanged | unspecified | [University of Mostaganem](https://catalogue.univ-mosta.dz/fst/index.php?dcote=&id=11&lcote=3&location=7&lvl=section_see&main=0&nb_per_page_custom=50&nbr_lignes=3747&nc=0&page=20&plettreaut=&ssub=0), CY Koha 101230 |

The source title of 1655 contains an erroneous extra phrase about session 2013; the cover and matching ISBN identify the 2005–2013 compilation, not the separate 2013-B volume. The original source is not rewritten.

## Two ISBN collisions held for later deduplication review

- CY 1679, Claude Zuily, Koha 92092, cover 9782100057351, matches ISBN already on record 959. 
- CY 1692, Jean-François Dantzer, Koha 125282, cover 9782711740260, matches ISBN already on record 597; the [2019 jury list](https://www.devenirenseignant.gouv.fr/media/8945/download#page=76) confirms the Vuibert ISBN.

Neither record was changed or merged. ISBN evidence should inform a separately authorized deduplication review. 

Preview rollback, applying the migration, global validation and audit all passed on isolated PostgreSQL 17. See `logs/execution_log.md`.
