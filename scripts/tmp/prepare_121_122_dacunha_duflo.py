import json
import sys
from pathlib import Path

wanted = {1038, 1039, 2640, 2641}
rows = {}
for line in Path(sys.argv[1]).read_text(encoding="utf-8").splitlines():
    fields = line.split("|")
    if len(fields) == 5 and fields[0].isdecimal() and int(fields[0]) in wanted:
        rows[int(fields[0])] = [json.loads(v) if v else None for v in fields[1:]]
assert set(rows) == wanted
assert all(len(row[3]) == 1 for row in rows.values())
assert all([a["author_id"] for a in row[1]] == [243, 303] for row in rows.values())
assert rows[1038][2][0]["copies"] == 2 and rows[1039][2][0]["copies"] == 1
assert rows[2640][2] is None and rows[2641][2] is None
assert rows[1038][3] == rows[1039][3]

def quote(s):
    return "'" + s.replace("'", "''") + "'"

def build(key, keep, retire, total, code, reason):
    inc = f"{key}_merge.inc"
    lines = [
        f"CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT {keep} AS keep, {retire} AS retire, {total} AS total,",
        f"  1982::integer AS yr, {quote(code)}::text AS code, {quote(reason)} AS reason;",
        "CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;",
        "INSERT INTO reviewed VALUES",
        ",\n".join(f"({k}, {quote(json.dumps(rows[k], ensure_ascii=False))}::jsonb)" for k in (keep, retire)) + ";",
        "\\ir verified_print_pair.inc",
    ]
    Path(f"sql/data/{inc}").write_text("\n".join(lines) + "\n", encoding="utf-8")
    for mode, end in (("preview", "ROLLBACK"), ("apply", "COMMIT")):
        Path(f"sql/data/{key}_{mode}.sql").write_text(f"BEGIN;\n\\ir {inc}\n{end};\n", encoding="utf-8")

build("121_dacunha_duflo_cours", 1038, 2640, 2392, "9782225745478",
      "Merged 2640. Les deux citations identifient le cours tome 1 : Problèmes à temps fixe. La BnF et la bibliographie de Dacunha-Castelle identifient le Masson 1982. Le volume d'exercices 1039 garde ses liens et sa fiche propres.")
build("122_dacunha_duflo_exercices", 1039, 2641, 2391, "9782225779022",
      "Merged 2641. Les deux citations nomment le recueil d'exercices, tome 1 : Problèmes à temps fixe. Les catalogues ENSEA et ENP identifient le Masson 1982 et son ISBN. Le cours 1038 conserve la citation partagée et ses deux exemplaires.")
