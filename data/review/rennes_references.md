# Le Barbenchon references with confirmed titles

The [source PDF](../original/pdf/perso.ens-rennes.fr__pierre.le-barbenchon__ref.pdf) on printed page 17 gives author names and citation keys for three computer science books. The user confirmed the titles. The [full bibliography](https://fr.scribd.com/document/817403446/Agregation-comple-te-compressed) on printed pages 524 and 526 supplies the publication details below.

| CSV data row | Key | Confirmed title | Citation | Existing catalog ID |
|---|---|---|---|---:|
| 21 | CAR14 | Langages formels, calculabilité et complexité | Olivier Carton, Vuibert, 2014 | 188 |
| 22 | CLRS10 | Algorithmique | Cormen, Leiserson, Rivest and Stein, Dunod, 2010 | 1550 |
| 23 | LDR93 | Logique et fondements de l’informatique | Richard Lassaigne and Michel de Rougemont, Hermes Science Publications, 1993 | 229 |

The [Bibliothèque nationale de France](https://catalogue.bnf.fr/ark:/12148/cb42363501z) identifies the 2010 Dunod publication as the third edition. This distinguishes book 1550 from the fourth edition and the records titled *Introduction à l’algorithmique*.

The [SQL correction](../../sql/data/05_link_rennes_references.sql) links each source row to a single existing book and records the confirmed title and citation in its review notes. The original CSV and raw staging fields stay intact. The publication details apply to these citations. The script leaves shared book metadata unchanged.

Run with psql for a rollback by default. Use `-v apply=1` only on a catalog with the three outstanding rows and matching books. The script looks up books by their metadata and rejects multiple matches or previously handled rows.

## Applied result

[Three source links](../../tmp/rennes_references_applied.txt) were added to the reconstructed catalog. It contains 2,509 books and 3,207 source links. [Restore validation](../../tmp/rennes_validation.txt) passed and the restored query output matched the [post-commit records](../../tmp/rennes_references_after.txt) exactly. The [two remaining rows](../../tmp/rennes_remaining.txt) are Al Fakir and the detached year 2022.

The separate PostgreSQL export `agregation-bibliography-2509-rennes.dump` has SHA-256 `7a9352f81f8e3940647f839f2f569ea4f3dc21a6eca706d6a5cefe4f6f0808c5`.
