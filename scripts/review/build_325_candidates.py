"""Assemble the editorial input and diagram on a local checkout, without SQL."""
import csv
import html
import re
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

commit = "f56fb6fe8188a51cc9ff9bed09769e7503484c82"
base = f"https://github.com/arm-x64/agregation-bibliography/blob/{commit}/"
path = "data/drawio/mathematics-roadmap.drawio"
xml = Path(path).read_text(encoding="utf-8")
z,l = "ZpYR9GBJYjBJ57970Wno-", "xL-RMtT2ga-J8ltklIkg-"
groups = {z+"49":"Algèbre linéaire", z+"54":"Équations différentielles ordinaires", l+"1":"Équations aux dérivées partielles"}
with open("data/review/325_candidates.psv",encoding="utf-8",newline="") as src:
    reader = csv.DictReader(src,delimiter="|")
    content = {r["repere"]:r for r in reader}
assert len(content)==10
output = []
for elem in ET.fromstring(xml).iter("mxCell"):
    parent = elem.get("parent")
    if parent not in groups:
        continue
    key = elem.get("id")
    short = key.replace(z,"Z").replace(l,"L")
    title, authors = [html.unescape(re.sub("<[^>]+>","",v)).strip()
                      for v in re.split(r"<br\s*/?>",elem.get("value"))[:2]]
    line = xml[:xml.index('id="'+key+'"')].count("\n")+1
    r = content.pop(short)
    assert None not in r and all(r.values())
    digits = r["isbn_13"][3:12]
    check = -sum(int(x)*(10-i) for i,x in enumerate(digits)) % 11
    isbn10 = digits + ("X" if check == 10 else str(check))
    reviewed = short in {"Z55","L2","L3"}
    record = dict(repere=short,domaine=groups[parent],titre_drawio=title,auteurs_drawio=authors)
    for k,v in r.items():
        record[k] = v
        if k=="isbn_13":
            record.update(isbn_10=isbn10,langue="en",support="Imprimé",
                          choix_edition="Examinée dans la revue 325" if reviewed else "Exemple documenté pour cette recherche",
                          edition_indiquee_dans_drawio="Non")
    record.update(statut_catalogue="Aucun couple titre–auteurs exact parmi 134. ISBN absent des 2 310 notices.",
                  id_drawio=key,id_parent=parent,source_drawio=base+path+f"#L{line}",
                  source_revue=base+"docs/325_differential_equations.md",
                  source_filtre=base+"sql/diagnostics/review_325_editions.sql",
                  date_verification="2026-12-30")
    output.append(record)
assert not content and len(output)==10
with open(sys.argv[1],"x",newline="",encoding="utf-8-sig") as dest:
    writer = csv.DictWriter(dest,fieldnames=list(output[0]),delimiter=";",quoting=csv.QUOTE_ALL)
    writer.writeheader()
    writer.writerows(output)
print(len(output),"records written to",sys.argv[1])
for r in output:
    print(r["repere"],r["titre_candidat"],r["isbn_13"],r["isbn_10"])
