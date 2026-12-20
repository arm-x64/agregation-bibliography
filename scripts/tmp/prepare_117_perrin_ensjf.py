import json
import sys
from pathlib import Path

wanted = {840, 3088}
rows = {}
for line in Path(sys.argv[1]).read_text(encoding="utf-8").splitlines():
    fields = line.split("|")
    if len(fields) == 5 and fields[0].isdecimal() and int(fields[0]) in wanted:
        rows[int(fields[0])] = [json.loads(v) if v else None for v in fields[1:]]
assert set(rows) == wanted
assert all(len(row[3]) == 1 for row in rows.values())
assert rows[840][2][0]["copies"] == 2 and rows[3088][2] is None
assert rows[840][1][0]["author_id"] == rows[3088][1][0]["author_id"] == 730
quote = lambda s: "'" + s.replace("'", "''") + "'"
reason = ("Merged 3088. Le titre, Daniel Perrin et la diffusion ENSJF concordent. BnF 1981 et citations universitaires de 1982 identifient le numéro 18 de la même collection ENSJF. La fiche de référence retient 1981 de la BnF ; le millésime 1982 est conservé dans la citation et cette note. Les éditions commerciales Ellipses restent distinctes.")
lines = [
    "CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 840 AS keep, 3088 AS retire, 2396 AS total,",
    "  1981::integer AS yr, NULL::text AS code, " + quote(reason) + " AS reason;",
    "CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;",
    "INSERT INTO reviewed VALUES",
    ",\n".join(f"({k}, {quote(json.dumps(rows[k], ensure_ascii=False))}::jsonb)" for k in sorted(rows)) + ";",
    "\\ir verified_print_pair.inc",
]
Path("sql/data/117_perrin_ensjf_merge.inc").write_text("\n".join(lines) + "\n", encoding="utf-8")
