# Checkpoint 340 — ISBN et mentions d’édition vérifiés

Base : catalogue 339 (source `7a9e7c46ef9f2a57dc5a459d7a0ea94719713ccf`, manifeste `e6a3f30fd28d643c257692e18661ac49cd5788a6`, archive SHA-256 `6e5295a841e5af7873240425e10fbae66415d0f8f0dce1fde09655717e40e4b6`). Les 2 320 notices, 3 221 liens de citation, cotes et stocks, crédits, domaines et les 107 dépendances restent intacts. Aucun rapprochement ni changement d’auteur, titre, éditeur ou date.

## Décisions

Le [CSV de revue](../data/review/editions-340.csv) conserve les valeurs avant/après, toutes les lignes originales liées et les preuves publiques. Une valeur nouvelle ne remplace jamais une valeur existante; les colonnes `proposed_*` répètent l’ancienne valeur pour les champs non modifiés, y compris NULL. Le générateur vérifie le SHA-256 de la projection 339, les identifiants normalisés ISBN-10/13 et le registre préalable. SHA-256 canonique du lot : `26486afbd88653e4850d65f8d6d5a7a961f9d10063c46a14dfa02d44253f69d6`.

| Notice | Champ complété | Valeur |
|---:|---|---|
| 1185 | ISBN papier | 9782100039227 |
| 1314 | ISBN papier | 9782710808145 |
| 2738 | ISBN papier | 9780321117847 |
| 2817 | ISBN papier | 9780521780988 |
| 20 | édition | 1re édition |
| 438 | édition | 1st edition |
| 526 | édition | 1re édition |
| 585 | édition | 1st edition |
| 612 | édition | 1re édition |
| 670 | édition | 1st edition |
| 804 | édition | 1st edition |
| 832 | édition | 2nd edition |
| 850 | édition | 1st edition |

Cormen et Saporta ont une cote dans la malle physique de Lyon et un numéro d’édition explicite dans la citation. Leurs manifestations imprimées sont confirmées par deux catalogues concordants; ne pas confondre l’ISBN numérique de Cormen ou une impression ultérieure. Harel/Feldman (3e édition 2004) et Mitchell (2002) appartiennent à l’inventaire physique archivé du jury de session 2007; les catalogues des éditeurs et des institutions identifient précisément l’édition papier et distinguent les rééditions postérieures. L’ISBN ne décrit pas l’exemplaire individuel ni son tirage. Les mentions d’édition sont celles des éditeurs pour la même manifestation identifiée ou, pour Fulton et O’Rourke, l’édition bibliographique indiscutable sans sélection de reliure. En particulier, O’Rourke figure déjà comme « second edition » dans le titre. L’année Merkin demeure 1997: les anciens arbitrages sur l’année de copyright ne sont pas modifiés.

| Valeurs NULL | Avant | Après |
|---|---:|---:|
| ISBN | 1 727 | 1 723 |
| Année | 1 331 | 1 331 |
| Édition | 1 975 | 1 966 |
| Domaine | 64 | 64 |

## Réserves explicites

L'audit des champs de citation bruts pour les cohortes 1100–1499 et 2300–2999 n’a donné aucun champ explicite exploitable: des valeurs comme « Ellipses » dans l’année et « 2011 » dans l’édition proviennent de décalages CSV, non de métadonnées manquantes. La revue a privilégié les sources externes exactes; les anciens arbitrages restent applicables.

- 1176 Chow–Teicher : [Springer](https://link.springer.com/book/10.1007/978-1-4684-0504-0) distingue le souple et le numérique 2012, mais ne propose pas de choix entre l’ISBN allemand [9783540966951](https://books.google.com/books?id=TsGWB8wwq-wC) et l’ISBN américain 0-387-96695-1 [cité dans la littérature](https://www.maths.tcd.ie/EMIS/journals/EJP-ECP/article/view/602/826.html) de 1988. Ne pas attribuer arbitrairement à la malle Lyon.
- 1238 Grimmett–Stirzaker: [OUP](https://academic.oup.com/book/52807) donne l’ISBN imprimé 9780198572237, mais [broché](https://campusstore.miamioh.edu/probability-random-processes-3rd-grimmett/bk/9780198572220) 9780198572220 également en 2001. 2603 Bruce/Giblin/Rippon: [CUK](https://cuklib.cuk.ac.ke/cgi-bin/koha/opac-ISBDdetail.pl?biblionumber=1443) donne deux ISBN relié/broché de 1990. Pas de choix de reliure.
- 1438 Audin : [Publimath](https://publimath.fr/abm08001/) confirme l’ISBN de l’édition française, mais citation blog sans preuve du support. 2963 Lidl/Niederreiter : [Cambridge](https://www.cambridge.org/core/books/introduction-to-finite-fields-and-their-applications/84CD611976678E270A2146652E1773D6) et [KAIST](https://library.kaist.ac.kr/search/ctlgSearch/posesn/view.do?bibctrlno=264123&se=b0&ty=B) établissent le relié de 1994, mais la citation ENS-Cachan de 2019 est une recommandation « pas BA » et ne prouve pas une manifestation physique.
- 1166 Calais : l’ISBN 9782130384656 est déjà sur 1035 et aussi attesté en 1984; 1205 Duverney, 1271 Mérindol, 1292 Prasolov, 1267–1268 Marco et al., 1472 Peyré, 2556 Arnaudiès–Fraysse, 2604–2605 Cabane–Leboeuf, 2669 Ebbinghaus et al., 2744 Hirsch–Lacombe, 2843 Pedoe, 2953 Hindry: les notices équivalentes portent déjà un ISBN ou la décision historique maintient les notices séparées. Pas de transfert ou fusion. 2390–2395 Ramis et al., 2431 Frenkel, 2466 Merlin, 2476 Queysanne, 2514 Yebbou: dates/éditions concurrentes ou ISBN de manifestations anciennes non attestés.

## Reproduction et contrôle

```sh
python scripts/review/metadata_340.py catalogue339.json data/review/editions-340.csv
bash scripts/bash/restore_340_metadata_test.sh /chemin/vers/pg17/bin /chemin/vers/cluster-neuf
```

La projection source doit être celle du checkpoint 339, SHA-256 `3312aa4ec4f9d753ee11d2312d48a484b40ed43b7f09c3236ef8a419f4c28797`. SQL: [prévisualisation annulée](../sql/data/340_metadata_preview.sql), [application](../sql/data/340_metadata.sql), [annulation](../sql/data/340_metadata_undo.sql). Les gardes imposent les valeurs exactes de départ, le lot signé par SHA-256, l’absence de collision pour les nouveaux ISBN, le nombre exact de modifications et le résultat exact de chaque champ. Le test compare toutes les autres valeurs de chaque notice et les 21 empreintes protégées; le graphe (107 arêtes, 267 couples accessibles, profondeur 6, aucun cycle) reste inchangé. L’annulation doit restaurer les 23 empreintes; la réapplication doit reproduire les mêmes octets. Les cinq refus prévus couvrent identité altérée, collision ISBN-10/13, annulation prématurée, réapplication et modification externe d’une mention d’édition. Voir [journal d’exécution](../logs/metadata/340_metadata_execution.md) pour les résultats effectivement observés. Aucun accès à une base de production.
