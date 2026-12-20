import json
import sys
from pathlib import Path

keep = 1028
retire = [1482, 2567, 2997]
wanted = {keep, *retire}
rows = {}
for line in Path(sys.argv[1]).read_text(encoding="utf-8").splitlines():
    fields = line.split("|")
    if len(fields) == 5 and fields[0].isdecimal() and int(fields[0]) in wanted:
        rows[int(fields[0])] = [json.loads(v) if v else None for v in fields[1:]]
assert set(rows) == wanted
assert all(row[0]["publisher"] == "Masson" and row[1][0]["author_id"] == 49 for row in rows.values())
assert all(rows[b][2] is None for b in retire) and rows[keep][2][0]["copies"] == 2
assert {b: len(r[3]) for b, r in rows.items()} == {1028: 1, 1482: 7, 2567: 1, 2997: 1}
quote = lambda s: "'" + s.replace("'", "''") + "'"
reason = ("Fusion de 1482, 2567 et 2997. Même ouvrage d’André Avez, Calcul différentiel, Masson, ISBN 9782225790799. "
          "1983 est l’année de l’édition de référence ; les notices de tirage ou de diffusion de 1991 et 1997 ne décrivent pas de révision. "
          "Les années portées par les citations sont conservées et les tirages des deux exemplaires restent indéterminés. "
          "La ligne OCR commune au manuel Bages reste intacte, avec son autre lien.")
lines = [
    "CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 1028 AS keep, ARRAY[1482,2567,2997] AS retire, 2386 AS total,",
    "  1983::integer AS yr, '9782225790799'::text AS code, " + quote(reason) + " AS reason;",
    "CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;",
    "INSERT INTO reviewed VALUES",
    ",\n".join(f"({k}, {quote(json.dumps(rows[k], ensure_ascii=False))}::jsonb)" for k in sorted(rows)) + ";",
    "\\ir 127_avez_group_guard.inc",
]
Path("sql/data/127_avez_merge.inc").write_text("\n".join(lines) + "\n", encoding="utf-8")
