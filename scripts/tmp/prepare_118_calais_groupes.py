import json
import sys
from pathlib import Path

wanted = {1035, 2608}
rows = {}
for line in Path(sys.argv[1]).read_text(encoding="utf-8").splitlines():
    fields = line.split("|")
    if len(fields) == 5 and fields[0].isdecimal() and int(fields[0]) in wanted:
        rows[int(fields[0])] = [json.loads(v) if v else None for v in fields[1:]]
assert set(rows) == wanted
assert all(len(row[3]) == 1 for row in rows.values())
assert rows[1035][2][0]["copies"] == 1 and rows[2608][2] is None
assert rows[1035][1][0]["author_id"] == rows[2608][1][0]["author_id"] == 157
quote = lambda s: "'" + s.replace("'", "''") + "'"
reason = ("Merged 2608. Les deux citations donnent Josette Calais, le titre et PUF. BnF et FerMI identifient le volume de 1984, ISBN 9782130384656. Le catalogue de Mostaganem donne le même ISBN et ajoute dans cette même notice une mention 1998 non corroborée. On regroupe sous la référence PUF sans fixer de date de tirage ni de numéro de révision. Le volume sur les anneaux reste distinct.")
lines = [
    "CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 1035 AS keep, 2608 AS retire, 2395 AS total,",
    "  NULL::integer AS yr, '9782130384656'::text AS code, " + quote(reason) + " AS reason;",
    "CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;",
    "INSERT INTO reviewed VALUES",
    ",\n".join(f"({k}, {quote(json.dumps(rows[k], ensure_ascii=False))}::jsonb)" for k in sorted(rows)) + ";",
    "\\ir verified_print_pair.inc",
]
Path("sql/data/118_calais_groupes_merge.inc").write_text("\n".join(lines) + "\n", encoding="utf-8")
