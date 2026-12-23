# L3 rosters and author-name conflict verification (238)

The conflicting first names in the imported strings of notices 1325, 1344, 1458, 2205, 2040, 3149 and 2428 are not corrections to make: the current normalized names are supported by authoritative evidence. Raw strings remain unchanged.

| Notices | Retained normalized author | Source |
|---|---|---|
| 1325 | Paul S. Toulouse, not Pierre | [University catalogue](https://pmb.univ-batna2.dz/opac_css/index.php?id=2413&lvl=notice_display), records Dunod 1999. Fill publisher Dunod; no specific year or ISBN selected for undated sources. |
| 1344 | Alain Pommellet, not André | [Ellipses catalogue](https://www.editions-ellipses.fr/PDF/SCIENCES_2010.pdf) lists Alain against the precise existing ISBN 9782729894160. |
| 1458, 2205 | François Rouvière, not Jacques | [Cassini](https://cassini.fr/94-petit-guide-de-calcul-differentiel-4e-ed.html). No edition/date change; 1458 has conflicting edition evidence in the raw rows. |
| 2040 | Claudine Ruget, not Catherine | [Springer](https://link.springer.com/book/9783540412793), editor of the collective volume. Correct publisher Scopos to Springer (SCOPOS is the series, volume 11); retain 2001 copyright/cited year, record December 2000 release here. Do not select ISBN without media evidence. |
| 3149 | Bertrand Hauchecorne, not Bernard | [Ellipses](https://www.editions-ellipses.fr/fr/accueil/5328-15654-les-contre-exemples-en-mathematiques-9782729834180.html). The publisher confirms the author's name; the undated citation does not justify selecting the 2007 edition. |
| 2428 | Jean-Pierre Escofier, not David | [University catalogue](https://catalogue-tech.univ-setif.dz/opac_css/index.php?id=7471&lvl=notice_display), confirmed for the 2006 second edition. |

The [APMEP contemporary review](https://www.apmep.fr/Mathematiques-L3-analyse) and [Publimath](https://publimath.fr/m1u09009/) give the exact seven-person author roster under the direction of Jean-Pierre Marco for the *600 tests* analysis volume. These match already verified record 1096. Add seven credits to 2354 and its missing publisher Pearson Éducation; retain Marco as cited director. For 1985 the source explicitly states Pearson, L3 Algèbre and Szpirglas, matching the same [APMEP review](https://www.apmep.fr/Mathematiques-L3-analyse) and 1097. Add twelve contributors to 1985, retain the cited director Aviva Szpirglas. These do not assert identical physical copies or formats. Do not duplicate the ISBNs already assigned to 1096/1097, do not merge. No year/edition inferred without source-level confirmation. Names reuse verified authorities and no authority itself is changed.

Guarded preview, application, global validation and metadata audit passed on the isolated PostgreSQL 17 copy. 19 contributor links added, two blank publishers filled, one wrong series-as-publisher corrected. 2,310 records, 3,082 raw rows, 3,211 citation links and 564 inventory rows unchanged; 1,169 authorities and 3,660 contributor links. No invalid ISBN, 964 publishers missing; all other missing-field counts unchanged. Archive and live databases unchanged.
