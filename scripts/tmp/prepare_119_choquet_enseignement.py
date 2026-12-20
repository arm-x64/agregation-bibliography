import json
import sys
from pathlib import Path

wanted = {579, 2621}
rows = {}
for line in Path(sys.argv[1]).read_text(encoding="utf-8").splitlines():
    fields = line.split("|")
    if len(fields) == 5 and fields[0].isdecimal() and int(fields[0]) in wanted:
        rows[int(fields[0])] = [json.loads(v) if v else None for v in fields[1:]]
assert set(rows) == wanted
assert all(len(row[3]) == 1 for row in rows.values())
assert rows[579][2][0]["copies"] == 4 and rows[2621][2] is None
assert rows[579][1][0]["author_id"] == rows[2621][1][0]["author_id"] == 192
quote = lambda s: "'" + s.replace("'", "''") + "'"
reason = ("Merged 2621. Les citations donnent Gustave Choquet, le titre français et Hermann. La BnF et les catalogues institutionnels décrivent le volume de 1964, 168 pages. La fiche de Mostaganem indiquant 1971 dans le champ éditeur laisse la date de publication vide et donne la même pagination. Aucun tirage ou nouvelle édition distincte ne peut être attribué à cette mention. La traduction anglaise n’est pas concernée.")
lines = [
    "CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 579 AS keep, 2621 AS retire, 2394 AS total,",
    "  1964::integer AS yr, NULL::text AS code, " + quote(reason) + " AS reason;",
    "CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;",
    "INSERT INTO reviewed VALUES",
    ",\n".join(f"({k}, {quote(json.dumps(rows[k], ensure_ascii=False))}::jsonb)" for k in sorted(rows)) + ";",
    "\\ir verified_print_pair.inc",
]
Path("sql/data/119_choquet_enseignement_merge.inc").write_text("\n".join(lines) + "\n", encoding="utf-8")
