import json
import sys
from pathlib import Path

wanted = {776, 2786}
rows = {}
for line in Path(sys.argv[1]).read_text(encoding="utf-8").splitlines():
    fields = line.split("|")
    if len(fields) == 5 and fields[0].isdecimal() and int(fields[0]) in wanted:
        rows[int(fields[0])] = [json.loads(v) if v else None for v in fields[1:]]
assert set(rows) == wanted
assert all(len(row[3]) == 1 for row in rows.values())
assert rows[776][2][0]["copies"] == 3 and rows[2786][2] is None
assert rows[776][1][0]["author_id"] == rows[2786][1][0]["author_id"] == 578
quote = lambda s: "'" + s.replace("'", "''") + "'"
reason = ("Merged 2786. Les deux citations associent le titre court à Jacqueline Lelong-Ferrand et Masson. Les catalogues ISAE-ENSMA et USTO identifient le volume de 1963, Tenseurs, formes différentielles. Le rapport du jury interne emploie aussi ce titre court. Aucun tirage précis ne peut être assigné aux exemplaires.")
lines = [
    "CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 776 AS keep, 2786 AS retire, 2397 AS total,",
    "  1963::integer AS yr, '9782225539886'::text AS code, " + quote(reason) + " AS reason;",
    "CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;",
    "INSERT INTO reviewed VALUES",
    ",\n".join(f"({k}, {quote(json.dumps(rows[k], ensure_ascii=False))}::jsonb)" for k in sorted(rows)) + ";",
    "\\ir verified_print_pair.inc",
]
Path("sql/data/116_lelong_ferrand_merge.inc").write_text("\n".join(lines) + "\n", encoding="utf-8")
