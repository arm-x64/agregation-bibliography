import json
import sys
from pathlib import Path

wanted = {1063, 2863}
rows = {}
for line in Path(sys.argv[1]).read_text(encoding="utf-8").splitlines():
    fields = line.split("|")
    if len(fields) == 5 and fields[0].isdecimal() and int(fields[0]) in wanted:
        rows[int(fields[0])] = [json.loads(v) if v else None for v in fields[1:]]
assert set(rows) == wanted
assert len(rows[1063][3]) == 2 and len(rows[2863][3]) == 1
assert rows[1063][2][0]["copies"] == 2 and rows[2863][2] is None
assert rows[1063][1][0]["author_id"] == rows[2863][1][0]["author_id"] == 790
quote = lambda s: "'" + s.replace("'", "''") + "'"
reason = ("Merged 2863. Le jury 2026 sépare clairement Rideau de Remmert. Le catalogue "
          "universitaire (1979) et Hermann (1997) donnent le même ISBN 9782705658625 "
          "pour les Exercices de calcul différentiel de François Rideau. Aucun numéro "
          "d'édition distinct n'a été établi pour les deux citations. Les deux dates "
          "sont conservées en note, sans assigner d'année au tirage du jury.")
lines = [
    "CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 1063 AS keep, 2863 AS retire, 2399 AS total,",
    "  NULL::integer AS yr, '9782705658625'::text AS code, " + quote(reason) + " AS reason;",
    "CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;",
    "INSERT INTO reviewed VALUES",
    ",\n".join(f"({k}, {quote(json.dumps(rows[k], ensure_ascii=False))}::jsonb)" for k in sorted(rows)) + ";",
    "\\ir verified_print_pair.inc",
]
Path("sql/data/114_rideau_merge.inc").write_text("\n".join(lines) + "\n", encoding="utf-8")
