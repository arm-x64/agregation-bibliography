# Passe A2 : vérification des supports numériques et reliquats des indices archivés

Base 371 : projection `catalogue371-reviewed.json`, SHA-256 `9ab528e1aaa66cc19c5425dc42c91fcb70e4e824e12c0d29558742f7d97fcc79`. Les 35 notices restantes `3_NUMERIQUE_LIEN` / `HOLD_CONCRET` ont été examinées en repartant de la citation originale, indépendamment de la première passe par ISBN apparent dans les archives. `inspect_372_digital.py` vérifie l'effectif exact, affiche les champs et les citations originales (séparateur CSV déterminé), et les réserves existantes. La liste du jury, rapport 2026 p.188–189, est explicitement une bibliothèque numérique, mais ne donne pas les formats PDF/ePub ni de lien de manifestation pour la plupart des ouvrages. Elle comprend des documents HAL et des ouvrages commerciaux; ne pas assimiler un ISBN papier à un ISBN numérique. Pour CY, la nature du lien d'origine (Koha papier, ScholarVox/EBSCO numérique) prime sur le nom de fichier de couverture.

## Deux nouvelles preuves positives

- **1708 9782340102743** : HTML CY l.1618/1781, lien ScholarVox `88968318`; la notice [même identifiant chez Université de Côte d'Ivoire/ScholarVox](https://univci.scholarvox.com/catalog/book/88968318?_locale=en) indexée identifie explicitement 2025, 2e, ISBN papier 9782340100497 et eISBN 9782340102743. [Ellipses](https://www.editions-ellipses.fr/fr/accueil/15746-loral-en-poche-agregation-interne-de-mathematiques-2e-edition-9782340100497.html) confirme même édition et distinction papier/numérique ; [Decitre](https://www.decitre.fr/ebooks/l-oral-en-poche-agregation-interne-de-mathematiques-9782340102743_9782340102743_10075.html) atteste PDF. Ancienne première édition autre eISBN, désormais exclue par identifiant de source exact. Le crédit additionnel de la plateforme n'est pas ajouté.
- **971 9782100744763** : jury numérique, ligne CSV10, titre et trois auteurs, Dunod 2e, année déjà normalisée 2016. Google Books [métadonnées éditeur](https://books.google.com/books/about/Programmation_en_Python_pour_les_math%C3%A9m.html?id=KyZOCwAAQBAJ) donne cette édition et cet ISBN; la recherche Sudoc ISBN2PPN retourne deux PPN, dont [193845849](https://www.sudoc.fr/193845849.xml) est le document électronique exact (UNIMARC 010 ISBN, 183 code ceb, 200 titre et auteurs, 205 2e, 214 Dunod 2016, 304 titre électronique, 305 numérisation de l'édition 2016, 452 homologue imprimé ISBN9782100738311, 856 liens institutionnels y compris ScholarVox 88832568). Le deuxième PPN [284599417](https://www.sudoc.fr/284599417.xml) associe par erreur le même ISBN au *Grand manuel de l'entretien motivationnel*, Rosengren, 2024, dont la manifestation papier 9782729620950 est différente; nous n'utilisons pas cette notice incohérente. BnF titre/auteurs renvoie trois éditions **imprimées**, dont 2016 ISBN9782100738311; ne pas attribuer cet ISBN à 971 ni à un autre en conséquence. Le catalogue national documente précisément la version numérique recherchée, et les métadonnées Google la corroborent; aucun équivalent ISBN dans le catalogue. Le champ support d'origine suffit à choisir la manifestation électronique identifiée, la notice 560 imprimée reste distincte.

## 33 autres maintiens, motifs concrets

| IDs | Motif et contrôle |
|---|---|
| 962 | Jury numérique sans édition; [éditeur de l'X](https://portail.polytechnique.edu/editions/catalogue/sciences-fondamentales/mathematiques-appliquees/analyse-numerique-et-optimisation) confirme 2012 ISBN papier 9782730212557 seulement ; 2005 autre édition ; documents auteur distincts. |
| 965 | Original numérique 2e et citation physique 2010 1re incompatibles ; ne pas corriger date/ouvrage en ISBN seul. |
| 967 | Original jury aucune édition ni format ; 2018/2023 Dunod, plusieurs manifestations numériques ; absence de nouveau discriminant. |
| 968 | Source jury HAL Inria, document gratuit identifié 2017, 1032 ISBN imprimé distinct. |
| 969 | Jury indique Cambridge University Press, mais le [document auteur](https://maths-people.anu.edu.au/~brent/pub/pub226.html) existe séparément de [Cambridge numérique](https://www.cambridge.org/core/books/modern-computer-arithmetic/B345DF9E08B232BC5BAFE05C2F3A36D8); aucun lien exact identifiant la source consultable au concours. |
| 970 | EDP PDF et EPUB distincts, pas de format dans citation. |
| 972 | CreateSpace 2013 et site Sage libre; ISBN imprimé déjà 559, source numérique sans manifestation ISBN spécifique. |
| 973 | [Ellipses](https://www.editions-ellipses.fr/fr/accueil/2578-12888-probabilites-et-statistiques-pour-lepreuve-de-modelisation-a-lagregation-de-mathematiques-9782340013063.html) ne donne qu'un ISBN papier, déjà 564. |
| 974,975 | Source jury explicite HAL (975 hal-01897577 v3), ne pas transférer un ISBN KDP/print aux publications HAL. |
| 979 | [Éditeur X](https://portail.polytechnique.edu/editions/catalogue/sciences-ingenieures/informatique/les-demonstrations-et-les-algorithmes) donne le papier 9782730215695, pas d'eISBN attesté. |
| 980 | 3e eISBN déjà en 1696, imprimé 1680, aucun transfert. |
| 986 | Deux formats EDP 9782759829798 PDF/9782759807000 EPUB, source jury ne discrimine pas malgré autres citations, pas de transfert. |
| 988 | Titre exact Le Floch/Testard 2020 papier 9782916352732; IREM Strasbourg et ENP physique ; requête numérique/ebook ne fournit pas d'eISBN vérifié. |
| 989,990 | Numéros 9782916352374/9782916352770 sont imprimés; aucun identifiant numérique distinct vérifié dans recherche ciblée. |
| 992 | [Cassini](https://cassini.fr/25-probabilites-ii-maitrise-agregation.html) 2009 3e imprimé distinct de 2004 2e, version anglaise Zenodo autre manifestation ; aucune preuve eISBN français. |
| 993 | [Auteur Perifel](https://lipn.univ-paris13.fr/~perifel/livre_complexite.html) confirme PDF libre et [Ellipses](https://www.editions-ellipses.fr/fr/accueil/7799-complexite-algorithmique-9782729886929.html) seul ISBN papier; aucun report. |
| 994 | EDP PDF/EPUB 9782759824199/9782759828128, pas de format source. Lien PDF chez Skyost ne fait pas partie des citations d'origine de 994; ne pas transférer. |
| 1332,1641 | CY couvertures éditions récentes et références CYTech 2009/2008 plus anciennes, mélange ; pas de transfert. |
| 1458 | 1999 multiple citations vs jury numérique 4e nettement plus récente, discordance manifeste ; ne pas corriger uniquement ISBN. |
| 1648,1650 | Sources CY papier et anciennes éditions possibles, ISBN 2450/1445 déjà assignés ; pas de discriminant précis. |
| 1671,1981 | Sources CY papier et numérique mélangées; impossible de sélectionner un support par notice. |
| 1673 | Source CY papier, titre générique et couverture sans ordinal; 1994 déjà2465 vs 1999 autre manifestation. |
| 1679,1692 | Couverture CY exacte, ISBN déjà attribués 959/597 ; aucune duplication. |
| 1684 | Série à plusieurs volumes sans tome, pas d'ISBN unique. |
| 1718 | EBSCO AN3119744 sans métadonnées électroniques publiques trouvées, [éditeur](https://www.deboecksuperieur.com/livre/9782807330771-analyse-pour-la-licence) indique explicitement broché et 9782807330771 ; BnF [imprimé](https://catalogue.bnf.fr/ark:/12148/cb46557982j) et [Sudoc XML 248809377](https://www.sudoc.fr/248809377.xml) même papier, 183 nga, 010 br. Ne pas attribuer ce numéro à EBSCO. |
| 1719 | Document numérique De Boeck 2021 confirmé, éditeur normalisé Vuibert incompatible ; correction hors ISBN seul. |
| 2010 | CY physique et Nouméa plus ancien, titre de plusieurs éditions, 1700 numérique 4e désormais distinct ; ne pas choisir l'imprimé récent d'après la couverture seule. |

## Reliquats de la première passe archives

`check_372_archive_residual.py` applique la projection 371 et la normalisation ISBN10/13 aux occurrences conservées (`371_archive_hits.csv`). Il reste 15 ISBN distincts non alloués : formule mathématique 9781122030007 (faux positif), 9782212135435 manuel ISN non catalogué, 9782383953210 nouvelle 2e Pruneau 2026 non correspondante à la notice 2025, autres couvertures CY voisines d'un ouvrage déjà muni d'un eISBN ou d'un autre titre. Les seules références réellement pertinentes restent 1207/1671/1981 sources mixtes, 1332/1641/2010 édition source contradictoire ou non précisée, 1718 papier sur document EBSCO, 1719 conflit éditeur; aucun nouvel ISBN possible au-delà des deux cas résolus ci-dessus. La proximité de page ou de carrousel n'est pas un lien d'ouvrage.

## Reproduction et limites

Scripts conservés avec résultats exacts : `inspect_372_digital.py`, `check_372_archive_residual.py` (exit 0), `check_372_digital_authorities.py` (exit 0; BnF exact et Sudoc ISBN2PPN), `check_372_sudoc.py` (exit 0, UNIMARC national). `check_372_google_metadata.py` a reçu HTTP 429; aucune relance insistante. La page publique indexée Google Books reste consultable en métadonnées. Le lien ScholarVox exact du nouveau 1708 est trouvé dans l'index public (site direct parfois bloque robots); les résultats sont corroborés par deux éditeurs/distribution avec support exact. Pas de téléchargement de livres protégés, seules archives d'origine et métadonnées. Les autres 33 restent HOLD, et 1207 n'est pas dans la cohorte priorité3, mais son cas de source mixte est couvert par la réconciliation. Aucun changement de métadonnée hors ISBN, aucun push. Deux nouveaux ISBN => cette passe n'est pas une passe de clôture sans gain.
