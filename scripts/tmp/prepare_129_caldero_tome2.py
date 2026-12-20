import json
import sys
from pathlib import Path

keep = 548
retire = [35, 1115, 1598, 2235]
wanted = {keep, *retire, 546, 547, 549, 1102, 2237}
rows = {}
for line in Path(sys.argv[1]).read_text(encoding="utf-8").splitlines():
    fields = line.split("|")
    if len(fields) == 5 and fields[0].isdecimal() and int(fields[0]) in wanted:
        rows[int(fields[0])] = [json.loads(v) if v else None for v in fields[1:]]
assert set(rows) == wanted
assert all([a["author_id"] for a in row[1]] == [158, 390] for row in rows.values())
assert all(rows[b][2] is None for b in retire) and rows[keep][2][0]["copies"] == 3
assert all(len(rows[b][3]) == 1 for b in [keep, *retire])
quote = lambda s: "'" + s.replace("'", "''") + "'"
reason = ("Regroupement de 35, 1115, 1598 et 2235. Les citations identifient le tome 2 Encores de 2015, distinct des Nouvelles histoires de 2018. La fiche 547 reste séparée pour vérifier si ses trois exemplaires du même rapport sont un second lot ou une répétition des trois exemplaires de 548.")
lines = [
    "CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 548 AS keep, ARRAY[35,1115,1598,2235] AS retire, 2382 AS total,",
    "  2015::integer AS yr, '9782916352435'::text AS code, " + quote(reason) + " AS reason;",
    "CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;",
    "INSERT INTO reviewed VALUES",
    ",\n".join(f"({k}, {quote(json.dumps(rows[k], ensure_ascii=False))}::jsonb)" for k in sorted(rows)) + ";",
    "\\ir 129_caldero_tome2_group_guard.inc",
]
Path("sql/data/129_caldero_tome2_merge.inc").write_text("\n".join(lines) + "\n", encoding="utf-8")
