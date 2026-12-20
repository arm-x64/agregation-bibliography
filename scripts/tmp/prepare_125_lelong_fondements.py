import json
import sys
from pathlib import Path

wanted = {777, 2785}
rows = {}
for line in Path(sys.argv[1]).read_text(encoding="utf-8").splitlines():
    fields = line.split("|")
    if len(fields) == 5 and fields[0].isdecimal() and int(fields[0]) in wanted:
        rows[int(fields[0])] = [json.loads(v) if v else None for v in fields[1:]]
assert set(rows) == wanted
assert all(len(row[3]) == 1 for row in rows.values())
assert rows[777][2][0]["copies"] == 2 and rows[2785][2] is None
assert rows[777][1][0]["author_id"] == rows[2785][1][0]["author_id"] == 578
quote = lambda s: "'" + s.replace("'", "''") + "'"
reason = ("Merged 2785. Les deux citations donnent Jacqueline Lelong-Ferrand, Les fondements de la géométrie, PUF. Le NII et la SMF confirment 1985, 287 pages; la date commerciale 1986 désigne le même ISBN. Le tirage des deux exemplaires reste indéterminé.")
lines = [
    "CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 777 AS keep, 2785 AS retire, 2388 AS total,",
    "  1985::integer AS yr, '9782130388517'::text AS code, " + quote(reason) + " AS reason;",
    "CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;",
    "INSERT INTO reviewed VALUES",
    ",\n".join(f"({k}, {quote(json.dumps(rows[k], ensure_ascii=False))}::jsonb)" for k in sorted(rows)) + ";",
    "\\ir verified_print_pair.inc",
]
Path("sql/data/125_lelong_fondements_merge.inc").write_text("\n".join(lines) + "\n", encoding="utf-8")
