"""Reconcile the second-pass shortlist against PostgreSQL, the CSVs and original lists.

Requires pdftotext (Poppler). Writes audit evidence only. Run from the repository root.
"""
import csv
import html
import os
import re
import subprocess
from collections import Counter
from functools import cache
from pathlib import Path

import psycopg
from psycopg.rows import dict_row

from find_duplicate_books import normalise
from import_csv import read_csv_file
from review_remaining_duplicates import FIELDS, QUERY, audit, prepare

REPORT = Path("data/review/second_pass")
OUT = Path("tmp/second_pass")
JURY = "agreg.org__data__uploads__rapports__rapport_2026.csv"
SOURCES = """
SELECT s.book_id, c.source_filename, c.source_row_number, c.original_data,
       c.title_raw, c.author_raw, c.publisher_raw, c.publication_year_raw,
       c.edition_raw, c.isbn_raw, c.processing_status
FROM book_source s JOIN import_book_candidate c USING (import_row_id)
WHERE s.book_id = ANY(%s)
ORDER BY s.book_id, c.source_filename, c.source_row_number
"""
HOLDINGS = """
SELECT b.book_id, b.title, b.volume, b.authors, b.publisher, a.location_id, a.copies
FROM book b JOIN book_availability a USING (book_id)
ORDER BY b.book_id, a.location_id
"""


def read(path):
    with path.open(encoding="utf-8-sig", newline="") as stream:
        return list(csv.DictReader(stream))


def write(path, rows):
    with path.open("w", encoding="utf-8", newline="") as stream:
        writer = csv.DictWriter(stream, list(rows[0]), lineterminator="\n")
        writer.writeheader()
        writer.writerows(rows)


@cache
def original_csv(filename):
    path = Path("data/csv_repaired") / filename
    if not path.exists():
        path = Path("data/csv") / filename
    return read_csv_file(path, "utf-8-sig", None)[1]


def key(value):
    return normalise(value).replace(" ", "")


@cache
def jury_pages():
    pdf = (Path("data/original/pdf") / JURY).with_suffix(".pdf")
    text = subprocess.check_output(["pdftotext", "-raw", str(pdf), "-"], encoding="utf-8")
    return {i: key(page) for i, page in enumerate(text.split("\f"), 1) if i >= 150}


@cache
def archive_rows(filename):
    path = (Path("data/original/html") / filename).with_suffix(".html")
    raw = path.read_text(encoding="cp1252", errors="replace")
    return [(raw.count("\n", 0, m.start()) + 1,
             key(html.unescape(re.sub("<[^>]+>", " ", m[0]))))
            for m in re.finditer(r"<tr\b.*?</tr>", raw, re.I | re.S)]


def evidence(source, book, holding):
    filename = source["source_filename"]
    if filename == JURY:
        # Match the entire printed entry including copy count, even for split OCR rows.
        copies = holding["copies"] if holding else None
        pattern = key(f"{book['authors']} {book['title']} {copies} ex {book['publisher']}")
        pages = [str(n) for n, page in jury_pages().items() if pattern in page]
        return "jury PDF", ", ".join(pages)
    if "agreg-maths.univ-rennes1.fr__bibli.htm" in filename:
        pattern = key(" ".join(source[f + "_raw"] for f in ("author", "title", "publisher")))
        lines = [str(n) for n, row in archive_rows(filename) if pattern == row]
        return "Rennes HTML", ", ".join(lines)
    return "CSV", str(source["source_row_number"])


def main():
    pairs = read(REPORT / "likely.csv")
    ids = [int(p[s + "_id"]) for p in pairs for s in ("a", "b")]
    if len(pairs) != 127 or len(set(ids)) != 254:
        raise ValueError("Expected the original 127 disjoint pairs")
    with psycopg.connect(os.environ["DATABASE_URL"], row_factory=dict_row) as db:
        db.read_only = True
        db.isolation_level = psycopg.IsolationLevel.REPEATABLE_READ
        books = {r["id"]: prepare(r) for r in db.execute(QUERY)}
        sources = db.execute(SOURCES, (ids,)).fetchall()
        holdings = db.execute(HOLDINGS).fetchall()
    if len(books) != 2513:
        raise ValueError("Wrong catalog size")
    expected = {(int(p["a_id"]), int(p["b_id"])) for p in pairs}
    found = {(r["a_id"], r["b_id"]) for status, r in audit(books, {}, {}) if status == "likely"}
    if found != expected:
        raise ValueError("The likely pairs changed since the scan")
    for p in pairs:
        for side in ("a", "b"):
            book = books[int(p[side + "_id"])]
            for field in FIELDS:
                if str(book[field] or "") != p[side + "_" + field]:
                    raise ValueError(f"Stale book {book['id']}, field {field}")

    expected_links = Counter((int(r["book_id"]), r["source_filename"], int(r["source_row_number"]))
                             for r in read(REPORT / "likely_sources.csv"))
    links = Counter((r["book_id"], r["source_filename"], r["source_row_number"]) for r in sources)
    if expected_links != links or set(ids) != {r["book_id"] for r in sources}:
        raise ValueError("Source links have changed")
    by_id = {h["book_id"]: h for h in holdings if h["book_id"] in ids}
    if len(by_id) != sum(h["book_id"] in ids for h in holdings):
        raise ValueError("Review all locations for books with multiple holdings")
    output = []
    for row in sources:
        i, filename, n = row["book_id"], row["source_filename"], row["source_row_number"]
        if row.pop("original_data") != original_csv(filename)[n - 1]:
            raise ValueError(f"Changed CSV row {filename} {n}")
        source, position = evidence(row, books[i], by_id.get(i))
        output.append(dict(row, checked_against=source, page_line_or_row=position,
                           copies=by_id.get(i, {}).get("copies")))
    OUT.mkdir(exist_ok=True, parents=True)
    write(OUT / "linked_evidence.csv", output)
    # Check nearby holdings where the volume is in a separate field or in the title.
    selected = [h for h in holdings if h["book_id"] in {505, 509, 547, 548, 555, 556}]
    write(OUT / "volume_checks.csv", selected)
    print(f"{len(books)} books. Reproduced {len(pairs)} pairs, {len(ids)} IDs.")
    print(f"{len(links)} links checked against {len({x[1] for x in links})} source files.")
    print(Counter(r["checked_against"] for r in output))
    print("Check original layout manually for IDs:", [r["book_id"] for r in output
          if not r["page_line_or_row"].isdigit()])
    print("Wrote linked_evidence.csv and volume_checks.csv in", OUT)


if __name__ == "__main__":
    main()
