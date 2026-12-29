"""One-off exact factoring of historical read-only merge inspection queries.

Only rewrite reports that expand byte-for-byte to the checked-in query bodies.
Verification and migration scripts are deliberately outside this glob.
"""
import re
from pathlib import Path

DIRECTORY = Path("sql/diagnostics")
BOOKS = """SELECT b.book_id,b.title,b.authors,b.publisher,b.publication_year,b.edition_label,b.isbn,b.volume,b.subtitle,b.notes
FROM book b WHERE b.book_id IN (:merge_inspect_ids):merge_inspect_extra ORDER BY b.book_id;
SELECT * FROM book_author WHERE book_id IN (:merge_inspect_ids) ORDER BY book_id,position;
SELECT s.book_id,count(*) AS sources FROM book_source s WHERE s.book_id IN (:merge_inspect_ids) GROUP BY s.book_id ORDER BY s.book_id;
SELECT count(*) AS shared_sources FROM book_source a JOIN book_source b USING(import_row_id) WHERE a.book_id=:merge_inspect_left AND b.book_id=:merge_inspect_right;
SELECT * FROM book_availability WHERE book_id IN (:merge_inspect_ids) ORDER BY book_id,location_id;
SELECT * FROM dependency WHERE book_id IN (:merge_inspect_ids) OR prerequisite_id IN (:merge_inspect_ids) ORDER BY book_id,prerequisite_id;
"""
CITATIONS = """SELECT s.book_id,s.import_row_id,r.raw_data AS original_citation
FROM book_source s JOIN import_row r USING(import_row_id)
WHERE s.book_id IN (:merge_inspect_ids) ORDER BY s.book_id,s.import_row_id;
"""


def var(name, value):
    return "\\set merge_inspect_" + name + " '" + value.replace("\\", "\\\\").replace("'", "\\'") + "'\n"


def main():
    candidates = []
    for path in sorted(DIRECTORY.glob("inspect_*_merge.sql")):
        text = path.read_text(encoding="utf-8")
        rows = text.splitlines()
        first = re.fullmatch(r"FROM book b WHERE b.book_id IN \(([0-9,]+)\)(.*) ORDER BY b.book_id;", rows[1])
        pair = re.fullmatch(r"SELECT count\(\*\) AS shared_sources FROM book_source a JOIN book_source b USING\(import_row_id\) WHERE a.book_id=([0-9]+) AND b.book_id=([0-9]+);", rows[4])
        if not first or not pair:
            print("SKIP outside known structure", path.name)
            continue
        ids, extra = first.groups()
        left, right = pair.groups()
        expanded = BOOKS.replace(":merge_inspect_ids", ids).replace(":merge_inspect_extra", extra)
        expanded = expanded.replace(":merge_inspect_left", left).replace(":merge_inspect_right", right)
        if not text.startswith(expanded):
            print("SKIP different query", path.name)
            continue
        remainder = text[len(expanded):]
        citations = CITATIONS.replace(":merge_inspect_ids", ids)
        has_citations = remainder.startswith(citations)
        if has_citations:
            remainder = remainder[len(citations):]
        # Preserve the single special report's additional SQL literally; no changes to it.
        if remainder and path.name != "inspect_blanchard_corps_merge.sql":
            print("SKIP extra SQL", path.name)
            continue
        wrapper = var("ids", ids) + var("extra", extra) + var("left", left) + var("right", right)
        wrapper += "\\ir inspect_merge_books.inc\n"
        if has_citations:
            wrapper += "\\ir inspect_merge_citations.inc\n"
        candidates.append((path, wrapper + remainder))
    if len(candidates) != 52:
        raise ValueError(f"Expected 52 exact inspection reports; got {len(candidates)}")
    (DIRECTORY / "inspect_merge_books.inc").write_text(BOOKS, encoding="utf-8")
    (DIRECTORY / "inspect_merge_citations.inc").write_text(CITATIONS, encoding="utf-8")
    for path, wrapper in candidates:
        path.write_text(wrapper, encoding="utf-8")
    print(f"Factored {len(candidates)} read-only inspection reports")


if __name__ == "__main__":
    main()
