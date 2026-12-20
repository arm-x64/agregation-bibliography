# Book 138: one citation interpreted as referring to two books

## Editorial decision (2026-12-20)

Francis decided to treat the abbreviated citation as referring to **both** the algebra course and the exercise book. This is a catalogue decision, not a claim that the source explicitly names both titles.

A read-only check on the reconstructed PostgreSQL 17 catalogue confirmed two separate existing records:

| Catalogue ID | Record | Publisher and year in the catalogue |
|---:|---|---|
| 2389 | Cours de mathématiques spéciales : Volume 1 : Algèbre | Masson, 1989 |
| 2396 | Exercices avec solutions : CPGE : tome 3 : Algèbre | Masson, 1988 |

The [Agreg-maths citation](https://agreg-maths.fr/livres/137) reads only “Ramis” and “Algèbre”. Retain that wording unchanged. The two books remain distinct; do not create a third bibliographic record from the abbreviated reference, or infer editions or ISBNs from it. The tested editorial migration archives placeholder 138 and links the one preserved raw source row to both existing books.
