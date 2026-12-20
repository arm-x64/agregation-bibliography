"""Merge duplicate books listed in a CSV (default: data/review/duplicate_merges.csv).

The CSV comes from scripts/python/find_duplicate_books.py; delete the rows you
disagree with before applying it. Columns used: survivor_id, duplicate_id.

For each pair, in ONE transaction (all or nothing):
  * the survivor keeps its own values and takes the duplicate's value for every
    field it lacks (subtitle, authors, publisher, edition, volume, year,
    language, ISBN, subject);
  * the duplicate's staging links (book_source) move to the survivor, so every
    source row that described either book still points to the merged book;
  * the duplicate's availability rows (copies per location) move to the survivor;
  * the duplicate's notes are kept and the survivor's notes get the line
    "Merged duplicate book(s): <ids>.";
  * the duplicate book is deleted.
The script REFUSES (and changes nothing) if both books have an availability row
at the same location, if either has dependencies, if an id is both a survivor
and a duplicate, or if a book no longer exists.

By default it only reports what it would do. Add --apply to write.

    $env:DATABASE_URL = 'postgresql://<user>@localhost:5432/<database>'
    $env:PGPASSWORD = '<password>'
    uv run python scripts/python/merge_duplicate_books.py            # dry run
    uv run python scripts/python/merge_duplicate_books.py --apply
"""

import argparse
import csv
import os
import sys
from collections import defaultdict
from pathlib import Path

import psycopg

ROOT = Path(__file__).resolve().parents[2]
DEFAULT_CSV = ROOT / "data" / "review" / "duplicate_merges.csv"

FILL_FIELDS = ["subtitle", "authors", "publisher", "edition_label", "volume",
               "publication_year", "language", "isbn", "subject"]


class DryRun(Exception):
    """Raised to roll the transaction back after a dry run."""


def merge(url: str, pairs: list[tuple[int, int]], apply: bool) -> tuple[int, int]:
    """Merge the pairs; returns (source links moved, availability rows moved)."""
    survivors = {s for s, _ in pairs}
    duplicates = {d for _, d in pairs}
    if survivors & duplicates:
        sys.exit(f"Ids that are both survivor and duplicate: {sorted(survivors & duplicates)}")
    if len(duplicates) != len(pairs):
        sys.exit("A duplicate appears in more than one pair.")

    by_survivor: dict[int, list[int]] = defaultdict(list)
    for survivor, duplicate in pairs:
        by_survivor[survivor].append(duplicate)

    moved_sources = moved_availability = 0
    assignments = ", ".join(f"{f} = COALESCE(s.{f}, d.{f})" for f in FILL_FIELDS)

    try:
        with psycopg.connect(url) as connection:
            with connection.transaction():
                linked = connection.execute("SELECT to_regclass('book_author') IS NOT NULL").fetchone()[0]
                if linked:
                    assignments = ", ".join(f"{f} = COALESCE(s.{f}, d.{f})" for f in FILL_FIELDS if f != "authors")
                existing = {r[0] for r in connection.execute(
                    "SELECT book_id FROM book WHERE book_id = ANY(%s)", (list(survivors | duplicates),))}
                missing = (survivors | duplicates) - existing
                if missing:
                    sys.exit(f"Books not found: {sorted(missing)[:20]}")

                for survivor, dups in by_survivor.items():
                    for duplicate in dups:
                        if linked and connection.execute(
                            "SELECT 1 FROM book s, book d WHERE s.book_id=%s AND d.book_id=%s "
                            "AND (s.authors IS DISTINCT FROM d.authors OR "
                            "ARRAY(SELECT author_id FROM book_author WHERE book_id=s.book_id ORDER BY position) <> "
                            "ARRAY(SELECT author_id FROM book_author WHERE book_id=d.book_id ORDER BY position))", (survivor, duplicate)).fetchone():
                            sys.exit(f"Review differing author links before merging {survivor}/{duplicate}.")
                        in_graph = connection.execute(
                            "SELECT 1 FROM dependency WHERE book_id = ANY(%s) OR prerequisite_id = ANY(%s) LIMIT 1",
                            ([survivor, duplicate], [survivor, duplicate])).fetchone()
                        if in_graph:
                            sys.exit(f"Books {survivor}/{duplicate} have dependencies; merge them by hand.")

                        overlap = connection.execute(
                            """SELECT a.location_id FROM book_availability a
                               JOIN book_availability b ON b.location_id = a.location_id
                               WHERE a.book_id = %s AND b.book_id = %s""", (survivor, duplicate)).fetchone()
                        if overlap:
                            sys.exit(f"Books {survivor}/{duplicate} are both available at location {overlap[0]}.")

                        connection.execute(
                            f"UPDATE book s SET {assignments} FROM book d WHERE s.book_id = %s AND d.book_id = %s",
                            (survivor, duplicate))
                        connection.execute(
                            """UPDATE book s SET notes = concat_ws(E'\\n', s.notes, d.notes)
                               FROM book d
                               WHERE s.book_id = %s AND d.book_id = %s
                                 AND d.notes IS NOT NULL AND s.notes IS DISTINCT FROM d.notes""",
                            (survivor, duplicate))
                        connection.execute(
                            """DELETE FROM book_source
                               WHERE book_id = %s AND import_row_id IN
                                     (SELECT import_row_id FROM book_source WHERE book_id = %s)""",
                            (duplicate, survivor))
                        moved_sources += connection.execute(
                            "UPDATE book_source SET book_id = %s WHERE book_id = %s", (survivor, duplicate)).rowcount
                        moved_availability += connection.execute(
                            "UPDATE book_availability SET book_id = %s WHERE book_id = %s",
                            (survivor, duplicate)).rowcount
                        connection.execute("DELETE FROM book WHERE book_id = %s", (duplicate,))

                    connection.execute(
                        "UPDATE book SET notes = concat_ws(E'\\n', notes, %s::text) WHERE book_id = %s",
                        (f"Merged duplicate book(s): {', '.join(map(str, sorted(dups)))}.", survivor))

                if not apply:
                    raise DryRun()
    except DryRun:
        pass

    return moved_sources, moved_availability


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--csv", type=Path, default=DEFAULT_CSV, help="CSV of merges to apply.")
    parser.add_argument("--apply", action="store_true", help="Write the changes (default: dry run).")
    args = parser.parse_args()

    sys.stdout.reconfigure(encoding="utf-8")
    url = os.environ.get("DATABASE_URL")
    if not url:
        sys.exit("Set DATABASE_URL (see the header of this script).")

    with open(args.csv, encoding="utf-8", newline="") as handle:
        pairs = [(int(r["survivor_id"]), int(r["duplicate_id"])) for r in csv.DictReader(handle)]

    moved_sources, moved_availability = merge(url, pairs, args.apply)

    verb = "merged" if args.apply else "would merge (dry run, nothing written)"
    print(f"{verb}: {len(pairs)} duplicate books into {len({s for s, _ in pairs})} survivors")
    print(f"source links moved: {moved_sources}; availability rows moved: {moved_availability}")


if __name__ == "__main__":
    main()
