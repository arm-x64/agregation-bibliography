import json
import sys
from pathlib import Path

wanted = {765, 2775}
rows = {}
for line in Path(sys.argv[1]).read_text(encoding="utf-8").splitlines():
    fields = line.split("|")
    if len(fields) == 5 and fields[0].isdecimal() and int(fields[0]) in wanted:
        rows[int(fields[0])] = [json.loads(v) if v else None for v in fields[1:]]
assert set(rows) == wanted
assert all(len(row[3]) == 1 for row in rows.values())
assert rows[765][2][0]["copies"] == 1 and rows[2775][2] is None
assert [[c["author_id"] for c in rows[k][1]] for k in sorted(rows)] == [[564, 479], [564, 479]]
quote = lambda s: "'" + s.replace("'", "''") + "'"
reason = ("Merged 2775. Les deux citations donnent le titre, Hémery et Jacques Gabay. Le jury donne Lebossé C., la citation ancienne S. par erreur. Gabay identifie son fac-similé du Nathan 1961 par le même ISBN. Les mentions 1990 et 1997 sont des réimpressions du même texte et les citations ne datent pas leur tirage. Le Nathan original reste distinct.")
lines = [
    "CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 765 AS keep, 2775 AS retire, 2393 AS total,",
    "  NULL::integer AS yr, '9782876470774'::text AS code, " + quote(reason) + " AS reason;",
    "CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;",
    "INSERT INTO reviewed VALUES",
    ",\n".join(f"({k}, {quote(json.dumps(rows[k], ensure_ascii=False))}::jsonb)" for k in sorted(rows)) + ";",
    "\\ir verified_print_pair.inc",
]
Path("sql/data/120_lebosse_hemery_merge.inc").write_text("\n".join(lines) + "\n", encoding="utf-8")
