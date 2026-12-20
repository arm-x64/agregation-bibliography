import json
import sys
from pathlib import Path

wanted = {537, 2599}
rows = {}
for line in Path(sys.argv[1]).read_text(encoding="utf-8").splitlines():
    fields = line.split("|")
    if len(fields) == 5 and fields[0].isdecimal() and int(fields[0]) in wanted:
        rows[int(fields[0])] = [json.loads(v) if v else None for v in fields[1:]]
assert set(rows) == wanted
assert all(len(row[3]) == 1 for row in rows.values())
assert rows[537][2][0]["copies"] == 1 and rows[2599][2] is None
assert rows[537][1][0]["author_id"] == rows[2599][1][0]["author_id"] == 147
quote = lambda s: "'" + s.replace("'", "''") + "'"
reason = ("Merged 2599. Les deux citations donnent Pierre Brémaud, Introduction aux probabilités et Springer. USTO et Lyon 1 identifient le volume Modélisation des phénomènes aléatoires (1984), réimprimé sous le même ISBN. Le tirage des exemplaires n’est pas fixé. Initiation aux probabilités et aux chaînes de Markov est un autre ouvrage.")
lines = [
    "CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 537 AS keep, 2599 AS retire, 2390 AS total,",
    "  1984::integer AS yr, '9783540136125'::text AS code, " + quote(reason) + " AS reason;",
    "CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;",
    "INSERT INTO reviewed VALUES",
    ",\n".join(f"({k}, {quote(json.dumps(rows[k], ensure_ascii=False))}::jsonb)" for k in sorted(rows)) + ";",
    "\\ir verified_print_pair.inc",
]
Path("sql/data/123_bremaud_introduction_merge.inc").write_text("\n".join(lines) + "\n", encoding="utf-8")
