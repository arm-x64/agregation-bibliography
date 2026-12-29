"""Share SQL between metadata previews and commits. Run from the repository root."""
import argparse
import json
import re
import subprocess
from pathlib import Path

DATA = Path("sql/data")
SHARED = DATA / "metadata/shared"


def read_sql(path):
    """Expand the relative includes used by these batches for the original builders."""
    path = Path(path)
    return "".join(
        read_sql(path.parent / line[4:].strip()) if line.startswith("\\ir ") else line
        for line in path.read_text(encoding="utf-8").splitlines(keepends=True)
    )


def read_audit_evidence(path):
    evidence = {}
    for line in Path(path).read_text().splitlines():
        if 'evidence = "{' in line:
            record = json.loads(line.split('evidence = "', 1)[1].rsplit('"\t', 1)[0])
            evidence[record['book_id']] = record
    return evidence


def sql_tuple(*values):
    def literal(v):
        return 'NULL' if v is None else str(v) if isinstance(v, int) else "'" + v.replace("'", "''") + "'"
    return '(' + ','.join(map(literal, values)) + ')'


def credit_template(new_names, credits, fields):
    template = read_sql('sql/data/218_metadata_new_authorities.sql')
    for table, vals, next_table in [('new_author', [sql_tuple(*n) for n in new_names], 'credit_review'),
                                   ('credit_review', credits, 'field_review'), ('field_review', fields, 'old_books')]:
        template = re.sub(r'(INSERT INTO '+table+r' VALUES)\s+.*?(\nCREATE TEMP TABLE '+next_table+r')',
                          lambda m: m[1]+'\n'+',\n'.join(vals)+';'+m[2], template, count=1, flags=re.S)
    return template


def replace_target_values(sql, values, end_marker="CREATE TEMP TABLE old_books"):
    """Replace the target insert block without rebuilding the surrounding guards."""
    start_marker = values.split("\n", 1)[0]
    return sql[:sql.index(start_marker)] + values + sql[sql.index(end_marker):]


def preview(path):
    return path.with_name(path.stem + "_preview.sql")


def write_pair(path, sql):
    """Keep transaction boundaries visible and share only exact, complete SQL blocks."""
    path = Path(path)
    sql = sql.rstrip("\n")
    if not sql.startswith("BEGIN;\n") or not sql.endswith("\nCOMMIT;"):
        raise ValueError(f"{path}: expected an explicit transaction")
    body = sql.removeprefix("BEGIN;\n").removesuffix("COMMIT;")
    if any(line in {"BEGIN;", "COMMIT;", "ROLLBACK;"} for line in body.splitlines()):
        raise ValueError(f"{path}: unexpected transaction boundary")
    for fragment in sorted(SHARED.glob("*.inc")):
        block = fragment.read_text(encoding="utf-8")
        body = body.replace(block, f"\\ir shared/{fragment.name}\n")
    batch = Path("metadata") / path.with_suffix(".inc").name
    (path.parent / batch).write_text(body, encoding="utf-8")
    start = f"BEGIN;\n\\ir {batch.as_posix()}\n"
    preview(path).write_text(start + "ROLLBACK;\n", encoding="utf-8")
    path.write_text(start + "COMMIT;\n", encoding="utf-8")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("revision", help="Git revision with original standalone SQL")
    parser.add_argument("--factor", action="store_true", help="rewrite matching pairs before checking")
    args = parser.parse_args()
    paths = [p for p in sorted(DATA.glob("[0-9][0-9][0-9]_metadata_*.sql"))
             if not p.stem.endswith("_preview") and 214 <= int(p.name[:3]) <= 320]
    if [int(p.name[:3]) for p in paths] != list(range(214, 321)):
        raise ValueError("Expected one pair per step 214–320")
    for path in paths:
        sql = read_sql(path)
        if read_sql(preview(path)).rstrip("\n") != sql.rstrip("\n").removesuffix("COMMIT;") + "ROLLBACK;":
            raise ValueError(f"Different preview for {path}")
        if args.factor:
            write_pair(path, sql)
        for file in (path, preview(path)):
            original = subprocess.check_output(["git", "show", f"{args.revision}:{file.as_posix()}"])
            if read_sql(file).rstrip("\n") != original.decode("utf-8").rstrip("\n"):
                raise ValueError(f"Expanded SQL differs from {args.revision} in {file}")
    print(f"Verified {len(paths)} transaction pairs against {args.revision} (ignoring final newlines)")


if __name__ == "__main__":
    main()
