"""Read-only comparison of the pre-merge backup, merged DB and restored dump.

Uses libpq environment variables for connection settings. Supply database
names as positional arguments in the order above. Run from repository root.
"""
import argparse
import csv
from pathlib import Path

import psycopg
from psycopg import sql

MOVED = {2601: 540, 2793: 782, 1350: 1014, 1004: 1105}


def require(condition, message):
    if not condition:
        raise ValueError(message)


def snapshot(name):
    with psycopg.connect(dbname=name) as db:
        db.read_only = True
        db.isolation_level = psycopg.IsolationLevel.REPEATABLE_READ
        tables = db.execute("SELECT tablename FROM pg_tables WHERE schemaname = 'public' ORDER BY 1")
        result = {}
        for (table,) in tables:
            query = sql.SQL("SELECT to_jsonb(t) FROM public.{} t ORDER BY 1").format(sql.Identifier(table))
            result[table] = [row for (row,) in db.execute(query)]
        return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("before")
    parser.add_argument("merged")
    parser.add_argument("restored")
    args = parser.parse_args()
    before = snapshot(args.before)
    after = snapshot(args.merged)
    require(after == snapshot(args.restored), "The delivered restore differs from the merged catalog")
    require(before.keys() == after.keys(), "Unexpected table list")
    for name in after:
        if name not in ("book", "book_source"):
            require(before[name] == after[name], f"Unexpected changes to {name}")
    print(f"Restored data matches all {len(after)} public tables of the merged catalog.")
    print("Unchanged tables:", ", ".join(sorted(after.keys() - {"book", "book_source"})))

    old = {r["book_id"]: r for r in before["book"]}
    new = {r["book_id"]: r for r in after["book"]}
    require(len(old) == 2513 and new.keys() == old.keys() - MOVED.keys(), "Unexpected ID changes")
    changed = {i for i in new if old[i] != new[i]}
    require(changed == set(MOVED.values()), "Unexpected survivor changes")
    with Path("data/review/second_pass/decisions.csv").open(encoding="utf-8", newline="") as stream:
        decisions = list(csv.DictReader(stream))
    recommended = {frozenset((int(r["a_id"]), int(r["b_id"]))) for r in decisions
                   if r["decision"] == "RECOMMEND"}
    require(recommended == {frozenset(p) for p in MOVED.items()}, "Mismatch with the review")
    held = {int(r[side]) for r in decisions if r["decision"] != "RECOMMEND"
            for side in ("a_id", "b_id")}
    require(len(held) == 246 and all(new[i] == old[i] for i in held), "A held record changed")

    for duplicate, survivor in MOVED.items():
        book = new[survivor]
        for prior in (old[duplicate], old[survivor]):
            require((prior["notes"] or "") in book["notes"], "Lost earlier notes")
            require((prior["subject"] or "") in (book["subject"] or ""), "Lost subject")
            require(prior["isbn"] in (None, book["isbn"]) or prior["isbn"] in book["notes"],
                    "Lost ISBN")
    def links(data, mapping):
        return sorted((mapping.get(r["book_id"], r["book_id"]), r["import_row_id"])
                      for r in data["book_source"])

    require(links(before, MOVED) == links(after, {}), "Source mapping changed beyond the four pairs")
    moved = sum(r["book_id"] in MOVED for r in before["book_source"])
    print(f"Books: {len(old)} to {len(new)}. Only the four reviewed IDs were removed.")
    print(f"Only survivors {sorted(changed)} changed. All {len(held)} held records are unchanged.")
    print(f"Preserved {len(after['book_source'])} source links, {moved} reassigned.")
    print(f"Preserved {len(after['book_availability'])} holdings and all earlier notes, subjects and ISBNs.")


if __name__ == "__main__":
    main()
