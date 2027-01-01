# A8 — Audit des lacunes de preuve éditeur/auteur des réserves

Base 377 publique SHA-256 `20debbe5da980dd43b411a0e98bc956c4fc10a8cfc126beaad35085f33329681`, registre `1178e3264b8cf172c248e3f3c333bec0fd5168483ae2325b0ca8f5a70f0fc1b2`, 1 536 HOLD. Méthode indépendante d'A7 (numéros invalides): criblage structuré des motifs et témoins précédents en fonction de discriminants éditoriaux ou d'autorité effectivement manquants. `inspect_378_publisher_gaps.py` conserve le motif et la preuve de chaque notice dans `378_publisher_screen.tsv`.

| Catégorie de présélection hiérarchique | Notices |
|---|---:|
| Collision ou doublon non résolu | 783 |
| Manifestations concurrentes explicites | 170 |
| Identité/volume insuffisant | 69 |
| Ressource non-monographique | 42 |
| Auteur absent | 36 |
| Ancienne publication avant ISBN | 19 |
| Autorité déjà examinée | 7 |
| Lacune éditoriale/autorité | 113 |
| Éditeur absent | 141 |
| Autres motifs | 156 |
| **Total** | **1536** |

Les catégories sont des indices de tri, pas une nouvelle vérité bibliographique. Les **410 dernières notices** ont été relues à partir de leur motif et preuve, avec recherche d'une piste propre jusque-là non vérifiée. Le journal `378_publisher_screen_output.txt` permet une revue individuelle des trois dernières catégories. Les motifs souvent classés «lacune» signalent en réalité des différences de supports/éditions déjà documentées ; par exemple Gourmelen Hermann papier/PDF, Héron 1999/2005, Henrici trois tomes et variantes de reliure, FGN groupes ou tomes incomplets, Laudenbach éditions 2000/2011. Les ouvrages à plusieurs manifestations ou notices du même titre sans discriminant original (Debeaumarché tome3, Demengel, Gonnord/Tosel, Li, Lassaigne/Rougemont, etc.) ne sont pas redistribués. Les ouvrages d'avant ISBN ou autorités sans identifiant (Gramain 1428, Krée 747, Martin 2458, Lang 753/2767, Ramis 861/2856) ont déjà été traités dans A4/A6/A7 et ne sont pas réinterrogés artificiellement. Les PDFs de cours, articles et ressources Patrois ne sont pas assimilés à des livres. Les placeholders FGN/tomes groupés et ouvrages Habsieger/Martel mal délimités restent insuffisants. Aucune nouvelle manifestation n'est supposée pour les sources numériques ambiguës ou le conflit d'éditeur 1719.

## Une nouvelle autorité, notice 318

Dany-Jack Mercier, *Dualité en algèbre linéaire*. La source exacte agreg-maths.fr HTML l1338–1339 [notice 318](https://agreg-maths.fr/livres/318) identifie titre complet et auteur. Le précédent motif ne disposait que du libraire (9781492940685), sans autorité nationale. Nouvelle interrogation ISBN2PPN : **un PPN**, [182859657](https://www.sudoc.fr/182859657.xml), 010 ISBN9781492940685 broché, 183 nga, 200 titre et auteur exacts, 214 CreateSpace 2013, 215 71p. Le catalogue [Chasse aux livres](https://www.chasse-aux-livres.fr/prix/1492940682/dualite-en-algebre-lineaire-dany-jack-mercier-9781492940685) donne le même imprimé; [AbeBooks](https://www.abebooks.co.uk/9781492940685/Dualit%C3%A9-alg%C3%A8bre-lin%C3%A9aire-Volume-Dossiers-1492940682/plp) précise série Dossiers mathématiques volume2 (volume pas renseigné dans la notice). Recherches titre/ISBN et variantes ebook/Kindle/PDF ne donnent aucun autre numéro distinct de ce titre exact. La requête BnF titre/auteur renvoie 0 résultat (autoédition), pas une preuve d'absence. Sudoc et témoins physiques indépendants établissent le seul imprimé documenté, sans assertion du support d'un exemplaire individuel. Aucun ISBN équivalent ni autre titre exact du même auteur dans le catalogue local, comme démontré par `check_378_candidates.py`. Les autres Dossiers mathématiques restent des titres distincts ou agrégats, aucune attribution de numéro à la série.

Les anciens holds similaires Mercier *Codes secrets* 2078 (titre source abrégé, Sudoc404), *Moindres carrés* 2077 (titre incomplet), *Collection Dossiers mathématiques* 2382 (agrégat) ne sont pas comparables à ce titre individualisé. Pas de transfert.

## Reproduction

Dans `bib-378-audit` avec projection 377 dans le dossier parent : `python scripts/review/inspect_378_publisher_gaps.py`, `python scripts/review/check_378_authority.py`, `python scripts/review/check_378_candidates.py`. Toutes commandes exit0; journal et sorties exactes conservés. Une interrogation Sudoc ISBN2PPN+XML, une requête BnF titre/auteur et recherches publiques variées, aucune consultation de contenu d'ouvrage. Le criblage 1 536 n'est pas 1 536 nouvelles requêtes externes, et exclut de répéter les recherches sans nouveau discriminant. **A8 une confirmation**. La clôture ne peut être déclarée sur cette passe.
