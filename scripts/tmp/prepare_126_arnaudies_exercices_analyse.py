import json
import sys
from pathlib import Path

wanted = {467, 2551}
rows = {}
for line in Path(sys.argv[1]).read_text(encoding="utf-8").splitlines():
    fields = line.split("|")
    if len(fields) == 5 and fields[0].isdecimal() and int(fields[0]) in wanted:
        rows[int(fields[0])] = [json.loads(v) if v else None for v in fields[1:]]
assert set(rows) == wanted
assert all(len(row[3]) == 1 and row[0]["publisher"] == "Dunod" for row in rows.values())
assert rows[467][2][0]["copies"] == 9 and rows[2551][2] is None
assert all([a["author_id"] for a in row[1]] == [32, 268, 362] for row in rows.values())
quote = lambda s: "'" + s.replace("'", "''") + "'"
reason = ("Merged 2551. Les citations nomment le recueil Exercices résolus d’analyse et le trio Arnaudiès, Delezoide et Fraysse, Dunod. L’éditeur et Blida identifient le tome Analyse de 1993, distinct des Compléments d’analyse de 1995 et du Cours.")
lines = [
    "CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 467 AS keep, 2551 AS retire, 2387 AS total,",
    "  1993::integer AS yr, '9782100014712'::text AS code, " + quote(reason) + " AS reason;",
    "CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;",
    "INSERT INTO reviewed VALUES",
    ",\n".join(f"({k}, {quote(json.dumps(rows[k], ensure_ascii=False))}::jsonb)" for k in sorted(rows)) + ";",
    "\\ir verified_print_pair.inc",
]
Path("sql/data/126_arnaudies_exercices_analyse_merge.inc").write_text("\n".join(lines) + "\n", encoding="utf-8")
