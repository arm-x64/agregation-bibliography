import json
import sys
from pathlib import Path

groups = [
    (546, [34, 1114, 1462, 1597], [547, 548, 549, 1102, 2237], 2378, 2013, "9782916352312",
     "Tome premier de la série originale, confirmé par l’auteur et daté de 2013 par les citations 1462 et 1597. Les titres abrégés 34 et 1114 désignent ce tome et non les Nouvelles histoires. Quatre exemplaires inchangés."),
    (2237, [314], [292, 546, 547, 548, 549, 1102, 2936], 2374, 2018, "9782916352671",
     "Tome second des Nouvelles histoires (2018), distinct d’Encores (2015). Les deux citations donnent le titre Nouvelles histoires et le tome 2 ; aucun exemplaire n’est déclaré sur ces deux fiches."),
]
all_ids = {k for a, b, c, *_ in groups for k in [a, *b, *c]}
rows = {}
for line in Path(sys.argv[1]).read_text(encoding="utf-8").splitlines():
    fields = line.split("|")
    if len(fields) == 5 and fields[0].isdecimal() and int(fields[0]) in all_ids:
        rows[int(fields[0])] = [json.loads(v) if v else None for v in fields[1:]]
assert set(rows) == all_ids
assert rows[546][2][0]["copies"] == 4 and rows[2237][2] is None
assert len(rows[1462][3]) == 4
quote = lambda s: "'" + s.replace("'", "''") + "'"
for idx, (keep, retire, protected, total, year, isbn, reason) in enumerate(groups, start=1):
    assert all([a["author_id"] for a in rows[k][1]] == [158, 390] for k in [keep, *retire])
    assert all(rows[k][2] is None for k in retire)
    ids = sorted([keep, *retire, *(k for k in protected if k != 546)])
    lines = [
        f"CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT {keep} AS keep, ARRAY{retire} AS retire, {total} AS total,",
        f"  {year}::integer AS yr, '{isbn}'::text AS code, " + quote(reason) + " AS reason;",
        "CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;",
        "INSERT INTO reviewed VALUES",
        ",\n".join(f"({k}, {quote(json.dumps(rows[k], ensure_ascii=False))}::jsonb)" for k in ids) + ";",
        "\\ir 129_caldero_tome2_group_guard.inc",
    ]
    Path(f"sql/data/130_caldero_series_part{idx}.inc").write_text("\n".join(lines) + "\n", encoding="utf-8")
