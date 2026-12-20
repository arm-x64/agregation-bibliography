import json
import sys
from pathlib import Path

wanted = {943, 2916}
rows = {}
for line in Path(sys.argv[1]).read_text(encoding="utf-8").splitlines():
    fields = line.split("|")
    if len(fields) == 5 and fields[0].isdecimal() and int(fields[0]) in wanted:
        rows[int(fields[0])] = [json.loads(v) if v else None for v in fields[1:]]
assert set(rows) == wanted
assert all(len(row[3]) == 1 for row in rows.values())
assert rows[943][2][0]["copies"] == 2 and rows[2916][2] is None
assert rows[943][1][0]["author_id"] == rows[2916][1][0]["author_id"] == 980
quote = lambda s: "'" + s.replace("'", "''") + "'"
reason = ("Merged 2916. Les deux citations associent le même titre à André Warusfel et "
          "Classiques Hachette. BnF et CiNii identifient le volume de 1971. Le dépôt légal "
          "de 1973 relevé dans l'autorité Persée concerne Aleph1 Algèbre / Géométrie, "
          "un autre titre. Aucun ISBN n'est attribué.")
lines = [
    "CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 943 AS keep, 2916 AS retire, 2398 AS total,",
    "  1971::integer AS yr, NULL::text AS code, " + quote(reason) + " AS reason;",
    "CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;",
    "INSERT INTO reviewed VALUES",
    ",\n".join(f"({k}, {quote(json.dumps(rows[k], ensure_ascii=False))}::jsonb)" for k in sorted(rows)) + ";",
    "\\ir verified_print_pair.inc",
]
Path("sql/data/115_warusfel_merge.inc").write_text("\n".join(lines) + "\n", encoding="utf-8")
