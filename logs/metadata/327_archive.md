# Archive historique 327 et synchronisation de l’explorateur

## 2026-12-31 10:24 +01:00 · PARTIAL

Préparation locale. Les premiers accès Git HTTPS sans le certificat du proxy ont échoué (chaîne de certificats). Avec `GIT_SSL_CAINFO="$SSL_CERT_FILE"`, clones de `arm-x64/agregation-bibliography:work` et de `arm-x64/agregation-bibliography-ie:main`, puis `git pull --ff-only origin work` à jour. `git push --dry-run origin HEAD:work` sans identifiant Git local, publication prévue via le connecteur GitHub. Aucun serveur distant modifié.

- Base `584d3d39ac99fa14cd872526fd7c3db2b7a39dab` déjà au 329. Migration 327 de `b6a288efc998b5ca259d1c8be4e6b64d85ebe771`. Conserver le manifeste courant.
- Explorateur `6adaa7019ec8b4ad77556d0d78abeaba1625221b` au 326. Tester la projection historique hors ligne et séparément le manifeste actif.
