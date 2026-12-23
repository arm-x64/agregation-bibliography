# Batch 005 — Verified new author identities and format-specific ISBNs

The CY guide's original archived covers and target links (see batch 004) allow seven remaining title-only records to be credited. The authority spellings come from publisher pages, not OCR; in particular **Erik Thomas**, not Éric. No exact or plausible first-initial authority match was found for David Delaunay, Marie-Cécile Darracq or Erik Thomas. Existing author Rombaldi (810) is reused. Do not copy printed identifiers onto electronic records.

All changed fields below were previously NULL; the two previously reviewed dated editions are unchanged except their ISBNs.

| ID | Author(s) added | Publisher added | Year | Edition | ISBN added | Evidence |
|---:|---|---|---:|---|---|---|
| 1647 | David Delaunay | De Boeck Supérieur | 2017 | 1re édition | 9782807306288 | CY print Koha 189381, [publisher](https://www.deboecksuperieur.com/livre/9782807306288-exercices-d-analyse-mpmp) |
| 1688 | David Delaunay | De Boeck Supérieur | 2017 | 1re édition | 9782807306271 | CY print cover 9782807306271, [publisher](https://www.deboecksuperieur.com/livre/9782807306271-exercices-d-algebre-et-de-probabilites-mpmp) |
| 1694 | Marie-Cécile Darracq; Jean-Étienne Rombaldi | De Boeck Supérieur | 2021 | 1re édition | 9782807332898 | EBSCO AN3343698, [digital edition](https://www.deboecksuperieur.com/numerique/9782807332898-mathematiques-pour-le-capes-probabilites) |
| 1695 | Marie-Cécile Darracq; Jean-Étienne Rombaldi | De Boeck Supérieur | 2021 | 1re édition | 9782807332874 | EBSCO AN3343697, [digital edition](https://www.deboecksuperieur.com/numerique/9782807332874-probabilites-pour-la-licence) |
| 1712 | Erik Thomas | Ellipses | — | — | 9782340054127 | ScholarVox 88912631, cover filename same as explicitly listed [digital ISBN](https://www.editions-ellipses.fr/fr/accueil/379-44-problemes-olympiens-de-mathematiques-de-la-mpsi-a-l-agregation-9782340036727.html). The publisher's general publication date is not applied to digital format. |
| 1714 | Marie-Cécile Darracq; Jean-Étienne Rombaldi | De Boeck Supérieur | 2021 | 1re édition | 9782807332881 | EBSCO AN3343693, [digital edition](https://www.deboecksuperieur.com/numerique/9782807332881-mathematiques-pour-le-capes-algebre-et-geometrie) |
| 1718 | Marie-Cécile Darracq; Jean-Étienne Rombaldi | De Boeck Supérieur | — | — | — | EBSCO AN3119744, archived cover and [publisher print witness](https://www.deboecksuperieur.com/livre/9782807330771-analyse-pour-la-licence); no verified digital identifier. |

| ID | ISBN added | Edition evidence |
|---:|---|---|
| 659 | 9782842250300 | Current reviewed 2001 first edition, Cassini. [2020 jury list p.54](https://www.devenirenseignant.gouv.fr/media/7064/download#page=54) distinguishes first and second edition; [BnF series](https://catalogue.bnf.fr/rechercher.do?index=TOUS3&numNotice=38914204&typeNotice=E) confirms 2001 witness. |
| 897 | 9782916352039 | Current reviewed 2007 first edition, Calvage & Mounet. [2019 jury list p.88](https://www.devenirenseignant.gouv.fr/media/8945/download#page=88) gives ISBN, [BnF author catalogue](https://catalogue.bnf.fr/affiner.do?afficheRegroup=false&critereRecherche=&index=AUT3&listeAffinages=FacLocal_Lcl2EHdjSalC%3BGFRMConstr_12167353_%3BFacOeu_86445067&motRecherche=&nbResultParPage=100&numNotice=&triResultParPage=6&trouveDansFiltre=NoticePUB&typeNotice=) lists the 2007 edition. No change to separate 3059. |
| 1686 | 9782807332201 | [Print publisher page](https://www.deboecksuperieur.com/livre/9782807332201-mathematiques-pour-l-agregation-algebre-et-geometrie) and archived print cover 9782807332201. |
| 1715 | 9782807332911 | [Digital publisher page](https://www.deboecksuperieur.com/numerique/9782807332911-mathematiques-pour-l-agregation-algebre-et-geometrie), EBSCO AN3343696. Separate from 1686. |

The guarded SQL aborts on possible matching author identities, ISBN equivalents on other notices, unexpected checkpoint or any changes to pre-existing authority/credit rows, citations, stock or raw imports. The preview transaction rolls back record changes but PostgreSQL identity sequences are non-transactional. No assumptions about edition-level stock; no merges.
