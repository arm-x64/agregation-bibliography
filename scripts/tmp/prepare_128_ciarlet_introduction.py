import json
import sys
from pathlib import Path

wanted = {581, 2625}
rows = {}
for line in Path(sys.argv[1]).read_text(encoding="utf-8").splitlines():
    fields = line.split("|")
    if len(fields) == 5 and fields[0].isdecimal() and int(fields[0]) in wanted:
        rows[int(fields[0])] = [json.loads(v) if v else None for v in fields[1:]]
assert set(rows) == wanted
assert all(len(row[3]) == 1 for row in rows.values())
assert rows[581][2][0]["copies"] == 2 and rows[2625][2] is None
assert rows[581][1][0]["author_id"] == rows[2625][1][0]["author_id"] == 202
quote = lambda s: "'" + s.replace("'", "''") + "'"
reason = ("Merged 2625. Les deux citations identifient le manuel de Philippe Ciarlet chez Masson. Les tirages de 1982 et 1990 ont le même ISBN et 279 pages ; la date de référence est 1982, pas la date des exemplaires. La présentation Dunod de 2006 et les recueils d’exercices ne sont pas inclus.")
lines = [
    "CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 581 AS keep, 2625 AS retire, 2383 AS total,",
    "  1982::integer AS yr, '9782225688935'::text AS code, " + quote(reason) + " AS reason;",
    "CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;",
    "INSERT INTO reviewed VALUES",
    ",\n".join(f"({k}, {quote(json.dumps(rows[k], ensure_ascii=False))}::jsonb)" for k in sorted(rows)) + ";",
    "\\ir verified_print_pair.inc",
]
Path("sql/data/128_ciarlet_introduction_merge.inc").write_text("\n".join(lines) + "\n", encoding="utf-8")
