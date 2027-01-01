#!/usr/bin/env python3
"""Regenerate the reviewed metadata batch from the exact published checkpoint 337."""
import csv
import hashlib
import json
import re
import sys
from pathlib import Path

SHA = "83154f5e1ceab8210117b5b644398e6bbc7a1d5c0eca26b3e4eb9d73d9244b49"
FIELDS = ["book_id","title","subtitle","authors","publisher","publication_year",
          "edition_label","volume","isbn","subject","proposed_isbn","proposed_publication_year",
          "proposed_edition_label","evidence"]
# ISBN-13 of the dated print edition, not the digital or another binding.
ISBN = {
 20: ("9782759806164", "Catalogue universitaire, imprimé français EDP 2011; le PDF a un autre ISBN: https://lib.lagh-univ.dz/pmb/opac_css/index.php?id=5825&lvl=coll_see"),
 408: ("9782340082700", "Éditeur, 03.10.2023, papier: https://www.editions-ellipses.fr/fr/accueil/15042-27934-probabilites-les-62-exercices-incontournables-pour-integrer-mp-mp-9782340082700.html"),
 409: ("9782340094413", "Éditeur, 2e édition, 16.07.2024, papier: https://www.editions-ellipses.fr/fr/accueil/15451-analyse-pour-lagregation-de-mathematiques-40-developpements-2e-edition-9782340094413.html; première édition distincte"),
 412: ("9782807349230", "Éditeur, 1re édition avril 2023, papier distinct du numérique ISBN 9782807350731: https://www.deboecksuperieur.com/livre/9782807349230-mathematiques-pour-l-agregation-analyse-et-probabilites"),
 417: ("9782807336612", "Éditeur, 3e édition février 2022, papier distinct du numérique ISBN 9782807337275: https://www.deboecksuperieur.com/livre/9782807336612-algebre-lineaire-reduction-des-endomorphismes"),
 438: ("9783319686301", "Éditeur Springer, tome 2, souple 05.12.2017, distinct du numérique ISBN 9783319686318: https://link.springer.com/book/10.1007/978-3-319-68631-8"),
 443: ("9782493230218", "BU Angers, notice imprimée, titre et auteurs 2024: https://bu.univ-angers.fr/rechercher/description?champ=sujet&notice=001328745&page=&recherche=+Analyse+fonctionnelle&tri=pertinence"),
 566: ("9782730212175", "Éditeur 2005 et ENP, imprimé, année concordante: https://portail.polytechnique.edu/editions/catalogue/sciences-fondamentales/mathematiques/algebre-corporelle ; https://catalogue1.biblio.enp.edu.dz/index.php?id=34014&lvl=notice_display ; citation 2092 datée 2004 et 1785 non datée non modifiées"),
 1646: ("9782100862122", "Auteur distingue la 2e édition papier ISBN 9782100862122 du numérique 9782100875153, éditeur Hachette 2024: https://python.guillod.org/livre/ ; https://www.hachette.fr/livre/programmation-python-par-la-pratique-2e-ed-9782100862122/"),
 1833: ("9782340036703", "BnF imprimé, DL 2020, et éditeur: https://catalogue.bnf.fr/ark%3A/12148/cb46523809m ; https://www.editions-ellipses.fr/fr/accueil/377-graphes-ordres-programmation-lineaire-cours-et-exercices-9782340036703.html"),
 1835: ("9782340028449", "Catalogue universitaire 2018 titre, auteurs et ISBN, plus éditeur papier: https://repository.univ-setif.dz/1/pmb/opac_css/index.php?id=129613&lvl=notice_display ; https://www.editions-ellipses.fr/fr/accueil/6135-16462-introduction-a-la-theorie-des-graphes-cours-et-exercices-corriges-9782340028449.html"),
 1849: ("9782340042612", "Éditeur, imprimé 2020, mêmes cinq auteurs: https://www.editions-ellipses.fr/fr/accueil/10777-21253-logique-pour-l-informatique-9782340042612.html"),
 1946: ("9782340035270", "Première édition imprimée 2019, éditeur (option papier) et libraire: https://www.editions-ellipses.fr/fr/accueil/248-10521-l-oral-a-l-agregation-de-mathematiques-une-selection-de-developpements-9782340035270.html ; https://www.decitre.fr/livres/l-oral-a-l-agregation-de-mathematiques-9782340035270.html ; 1015 est la 2e édition de 2024, inchangée"),
 2037: ("9782759803736", "Catalogue universitaire, imprimé EDP 2009, titre long et auteur: https://catalogue.univ-mosta.dz/fst/index.php?id=202&lvl=coll_see ; https://cl.univ-mila.dz/index.php?id=12564&lvl=author_see ; 986 non daté laissé inchangé; ne pas employer ISBN du numérique"),
}
YEAR = {
 1075: (2011, "ISBN imprimé préexistant 9780691113876, éditeur et catalogue KIT concordent 2011; année bibliographique, pas année de tirage individuel: https://press.princeton.edu/books/hardcover/9780691113876/functional-analysis ; https://katalog.bibliothek.kit.edu/bib/966069 ; https://obnb.uk/p15836866-functional-analysis-introduction-to-further-topics-in-analysis"),
}

def body(value):
    clean = re.sub(r"[^0-9X]", "", (value or "").upper())
    return ("978"+clean[:9]) if len(clean)==10 else clean[:12] if len(clean)==13 else None

def valid13(value):
    return bool(re.fullmatch(r"97[89][0-9]{10}", value)) and sum(
        int(c)*(1 if i%2==0 else 3) for i,c in enumerate(value))%10==0

def main():
    raw = Path(sys.argv[1]).read_bytes()
    assert hashlib.sha256(raw).hexdigest() == SHA
    data = json.loads(raw)
    assert data["version"] == 337 and len(data["books"]) == 2320
    assert len(data["sources"]) == 3221
    assert sum(b["isbn"] is None for b in data["books"]) == 1754
    assert sum(b["publication_year"] is None for b in data["books"]) == 1332
    assert sum(b["subject"] is None for b in data["books"]) == 64
    books = {b["book_id"]:b for b in data["books"]}
    used = {body(b["isbn"]) for b in books.values() if b["isbn"] is not None}
    rows = []
    for i in sorted(ISBN.keys() | YEAR.keys()):
        b = books[i]
        assert b["subject"] is not None and b["authors"] and b["publisher"]
        refs = "; ".join(f"{r['source_filename']}:{r['row']}" for r in data["sources"] if r["book_id"]==i)
        assert refs
        proposed = b["isbn"]
        year = b["publication_year"]
        if i in ISBN:
            proposed, evidence = ISBN[i]
            assert b["isbn"] is None and year is not None
            assert valid13(proposed) and body(proposed) not in used
            used.add(body(proposed))
        else:
            year, evidence = YEAR[i]
            assert b["publication_year"] is None and b["isbn"] is not None
        rows.append(dict({k:b[k] for k in FIELDS[:10]},
            proposed_isbn=proposed, proposed_publication_year=year,
            proposed_edition_label=b["edition_label"],
            evidence="Citation existante: "+refs+" ; "+evidence))
    with Path(sys.argv[2]).open("w",newline="",encoding="utf-8") as f:
        writer=csv.DictWriter(f, fieldnames=FIELDS,lineterminator="\n")
        writer.writeheader()
        writer.writerows(rows)
    canonical="\n".join("\t".join("" if r[k] is None else str(r[k]) for k in FIELDS) for r in rows).encode()
    print(len(rows),hashlib.sha256(canonical).hexdigest())
    print("ISBN:",len(ISBN),"year:",len(YEAR),"edition:",0)
if __name__ == "__main__":
    main()
