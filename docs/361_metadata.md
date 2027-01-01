# Revue ISBN 361 — revue seule, sans migration

Base : manifeste 360 `dd7ca0ddf6e61e428dd7b87d934768db48b21455`, projection de référence SHA-256 `f67854a46d6033457e78690bc9a2fbdaeeb04cc6464d748cbfecc118cecb9043`.

Les 55 premières mentions historiques restantes de priorité 5 ont été relues en deux cohortes disjointes (35 + 20). Les citations originales et les indices historiques conservés ne permettent pas d'identifier une nouvelle manifestation ISBN sans collision, conjecture d'édition ou choix arbitraire de support. Les raisons spécifiques et les références sont conservées dans `data/review/isbn-review-361.csv` et la file `data/review/isbn-queue-361.csv` ; les indices antérieurs sont conservés dans les colonnes `prior_*`. Les références automatiques ne sont pas elles-mêmes des preuves.

- 55 HOLD_CONCRET ; 0 ajout ; 727 ISBN présents, 1 593 absents sur 2 320 notices.
- 1 125 réserves concrètes, 219 mentions historiques p5 à relire, 249 identités à préciser ; pas de nouvelles entrées A_REVOIR. La recherche doit continuer.
- Exemple : Laudenbach, l'éditeur distingue 2000 et 2011 ; Héron/Issard-Roch/Picard, deux ISBN imprimés distincts et une autre notice ; Gourmelen, imprimé et PDF ; Kloeckner, manuscrit et ouvrage imprimé déjà référencé. Ne pas transférer ces ISBN.

Reproduction : `python scripts/review/isbn_queue_361.py ../catalogue360-reviewed.json`. Le script contrôle le SHA de la projection 360, la version, les 1 593 identifiants absents, la cohorte exacte de 55 et la partition des 1 717 lignes du registre. Il interdit explicitement tout ajout lors de cette revue et vérifie que la population ISBN NULL est identique après mise à jour de la file. Exécution réussie (voir `logs/metadata/361_metadata_execution.md`).

Il ne s'agit pas d'une migration de catalogue : aucun SQL, export PostgreSQL, manifeste ni déploiement n'a été exécuté, aucun fichier de données bibliographiques existant modifié. La nouvelle file peut être publiée avec la documentation, puis servir au prochain lot réel. La projection et le dump 360 restent la référence de données.
