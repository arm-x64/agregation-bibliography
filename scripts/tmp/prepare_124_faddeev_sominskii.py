import json
import sys
from pathlib import Path

wanted = {644, 2677}
rows = {}
for line in Path(sys.argv[1]).read_text(encoding="utf-8").splitlines():
    fields = line.split("|")
    if len(fields) == 5 and fields[0].isdecimal() and int(fields[0]) in wanted:
        rows[int(fields[0])] = [json.loads(v) if v else None for v in fields[1:]]
assert set(rows) == wanted
assert all(len(row[3]) == 1 and row[0]["publisher"] == "MIR" for row in rows.values())
assert rows[644][2][0]["copies"] == 3 and rows[2677][2] is None
assert all([a["author_id"] for a in row[1]] == [1026, 1027] for row in rows.values())
quote = lambda s: "'" + s.replace("'", "''") + "'"
reason = ("Merged 2677. Même citation française du Recueil d’exercices d’algèbre supérieure de Faddéev et Sominski chez Mir. "
          "Les catalogues décrivent la même traduction Der-Megréditchian mais des tirages ou dates différents; rien ne signale une révision dans les deux citations. "
          "Année et ISBN non attribués. La publication Ellipses/MIR reste hors de ce rapprochement.")
lines = [
    "CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 644 AS keep, 2677 AS retire, 2389 AS total,",
    "  NULL::integer AS yr, NULL::text AS code, " + quote(reason) + " AS reason;",
    "CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;",
    "INSERT INTO reviewed VALUES",
    ",\n".join(f"({k}, {quote(json.dumps(rows[k], ensure_ascii=False))}::jsonb)" for k in sorted(rows)) + ";",
    "\\ir verified_print_pair.inc",
]
Path("sql/data/124_faddeev_sominskii_merge.inc").write_text("\n".join(lines) + "\n", encoding="utf-8")
