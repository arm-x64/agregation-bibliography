"""Find books that are probably the same edition (read-only).

Nothing is modified in the database. Two CSV files are written to data/review/:

  duplicate_merges.csv   proposed merges, one row per duplicate:
                         survivor_id, duplicate_id, reason, and both records.
                         Review it, delete the rows you disagree with, then
                         apply it with scripts/python/merge_duplicate_books.py.
  duplicate_review.csv   groups NOT proposed for merging because the evidence is
                         weaker (same title but an author is missing, or the
                         records conflict), for manual review.

Two books are proposed for merging only if ALL of these hold:
  * same normalised title (case, accents, punctuation ignored);
  * the author lists are compatible: every surname of the shorter list appears
    in the longer one ("PERRIN D." = "Daniel Perrin" = "Perrin, Daniel";
    "Foata" = "Foata; Fuchs; Franchi"; "Arnaudiès; Bertin" is not
    "Arnaudiès; Fraysse");
  * no conflict: volume, publication year, ISBN, publisher and edition label
    must be equal when both are known (a missing value is not a conflict,
    except for the volume: a set and one of its volumes are different books);
  * the books are not both available at the same location, and none has
    dependencies (so that nothing has to be combined).
Editions are never merged on a title alone: different years, publishers or
edition labels keep books apart.

    $env:DATABASE_URL = 'postgresql://<user>@localhost:5432/<database>'
    $env:PGPASSWORD = '<password>'
    uv run python scripts/python/find_duplicate_books.py
"""

import argparse
import csv
import os
import re
import sys
import unicodedata
from collections import defaultdict
from pathlib import Path

import psycopg

ROOT = Path(__file__).resolve().parents[2]
REVIEW_DIR = ROOT / "data" / "review"

PUBLISHER_NOISE = {"editions", "edition", "ed", "eds", "les", "la", "le", "de", "des", "du", "et", "the"}
AUTHOR_STOP = {"et", "al", "and", "von", "van", "der", "den", "dir", "direction", "sous", "par", "ed", "eds"}


def unaccent(text: str) -> str:
    decomposed = unicodedata.normalize("NFKD", text)
    return "".join(c for c in decomposed if not unicodedata.combining(c))


def normalise(text: str | None) -> str:
    if not text:
        return ""
    text = unaccent(text).lower().replace("œ", "oe").replace("æ", "ae")
    return re.sub(r"[^a-z0-9]+", " ", text).strip()


def normalise_publisher(text: str | None) -> str:
    return " ".join(w for w in normalise(text).split() if w not in PUBLISHER_NOISE)


def normalise_isbn(text: str | None) -> str:
    return re.sub(r"[^0-9X]", "", (text or "").upper())


def surnames(authors: str | None) -> set[str]:
    """Surnames found in a free-text author field."""
    found: set[str] = set()
    if not authors:
        return found
    for chunk in re.split(r";|&|\bet\b|\band\b|/", authors):
        chunk = chunk.strip()
        if not chunk:
            continue
        if "," in chunk:
            found.add(normalise(chunk.split(",")[0]))
            continue
        words = [w for w in re.split(r"[\s]+", chunk) if w]
        names = []
        for word in words:
            bare = re.sub(r"[.\-]", "", unaccent(word))
            # initials ("D.", "J.-M.", "J-M.") and abbreviations ("Ph.", "al.")
            is_initial = re.fullmatch(r"[A-Z]\.?(?:-[A-Z]\.?)*", word) is not None
            is_abbreviation = word.endswith(".") and len(bare) <= 3
            if len(bare) <= 1 or is_initial or is_abbreviation:
                continue
            names.append(word)
        upper = [w for w in names if w.upper() == w and len(w) > 1]
        chosen = upper if upper else names[-1:]
        surname = normalise(" ".join(chosen))
        if surname and surname not in AUTHOR_STOP:
            found.add(surname)
    return found


def compatible(a: dict, b: dict) -> bool:
    """No conflicting known value between two books."""
    if a["volume"] != b["volume"]:
        return False
    for key in ("year", "isbn", "publisher", "edition"):
        if a[key] and b[key] and a[key] != b[key]:
            return False
    return True


def same_authors(a: set[str], b: set[str]) -> bool:
    """Both known, and every surname of the shorter list is in the longer one."""
    if not a or not b:
        return False
    return a <= b or b <= a


def completeness(book: dict) -> int:
    return sum(1 for key in ("year", "isbn", "publisher", "edition", "authors_raw", "subject") if book[key])


def main() -> None:
    parser = argparse.ArgumentParser(description="Find books that are probably the same edition (read-only).")
    parser.add_argument("--output-dir", type=Path, default=REVIEW_DIR,
                        help="Where to write the two CSV files (default: data/review).")
    args = parser.parse_args()
    review_dir: Path = args.output_dir

    sys.stdout.reconfigure(encoding="utf-8")
    url = os.environ.get("DATABASE_URL")
    if not url:
        sys.exit("Set DATABASE_URL (see the header of this script).")

    with psycopg.connect(url) as connection:
        rows = connection.execute(
            """
            SELECT b.book_id, b.title, b.volume, b.authors, b.publisher,
                   b.edition_label, b.publication_year, b.isbn, b.subject,
                   COALESCE((SELECT array_agg(a.location_id) FROM book_availability a
                             WHERE a.book_id = b.book_id), '{}'),
                   EXISTS (SELECT 1 FROM dependency d
                           WHERE d.book_id = b.book_id OR d.prerequisite_id = b.book_id)
            FROM book b ORDER BY b.book_id
            """
        ).fetchall()

    books = []
    for (book_id, title, volume, authors, publisher, edition, year, isbn, subject, locations, has_dep) in rows:
        books.append({
            "id": book_id, "title": title, "title_key": normalise(title),
            "volume": normalise(volume), "authors_raw": authors, "surnames": surnames(authors),
            "publisher_raw": publisher, "publisher": normalise_publisher(publisher),
            "edition_raw": edition, "edition": normalise(edition),
            "year": year, "isbn": normalise_isbn(isbn), "subject": subject,
            "locations": set(locations), "has_dependency": has_dep,
        })

    by_title: dict[str, list[dict]] = defaultdict(list)
    for book in books:
        if book["title_key"]:
            by_title[book["title_key"]].append(book)

    merges: list[dict] = []
    review: list[dict] = []

    for title_key, group in by_title.items():
        if len(group) < 2:
            continue

        # Clusters: every member must match every other member of its cluster.
        clusters: list[list[dict]] = []
        for book in sorted(group, key=lambda b: (-completeness(b), b["id"])):
            for cluster in clusters:
                if all(
                    same_authors(book["surnames"], other["surnames"])
                    and compatible(book, other)
                    and not (book["locations"] & other["locations"])
                    and not (book["has_dependency"] or other["has_dependency"])
                    for other in cluster
                ):
                    cluster.append(book)
                    break
            else:
                clusters.append([book])

        for cluster in clusters:
            if len(cluster) > 1:
                survivor = cluster[0]
                for duplicate in cluster[1:]:
                    merges.append({"survivor": survivor, "duplicate": duplicate,
                                   "reason": "same title, compatible authors, no conflict"})

        # Weaker evidence: same title where an author is missing on one side only.
        authored = [b for b in group if b["surnames"]]
        unauthored = [b for b in group if not b["surnames"]]
        if authored and unauthored:
            for anon in unauthored:
                for other in authored:
                    if compatible(anon, other):
                        review.append({"a": other, "b": anon, "reason": "same title, author missing on one record"})

    review_dir.mkdir(parents=True, exist_ok=True)

    def describe(prefix: str, book: dict) -> dict:
        return {
            f"{prefix}_id": book["id"], f"{prefix}_title": book["title"],
            f"{prefix}_volume": book["volume"] or "", f"{prefix}_authors": book["authors_raw"] or "",
            f"{prefix}_publisher": book["publisher_raw"] or "", f"{prefix}_year": book["year"] or "",
            f"{prefix}_edition": book["edition_raw"] or "", f"{prefix}_isbn": book["isbn"],
        }

    with open(review_dir / "duplicate_merges.csv", "w", encoding="utf-8", newline="") as out:
        fieldnames = ["survivor_id", "duplicate_id", "reason"]
        fieldnames += [f"{p}_{f}" for p in ("survivor", "duplicate")
                       for f in ("title", "volume", "authors", "publisher", "year", "edition", "isbn")]
        writer = csv.DictWriter(out, fieldnames=fieldnames, extrasaction="ignore")
        writer.writeheader()
        for merge in sorted(merges, key=lambda m: (m["survivor"]["id"], m["duplicate"]["id"])):
            writer.writerow({"survivor_id": merge["survivor"]["id"], "duplicate_id": merge["duplicate"]["id"],
                             "reason": merge["reason"], **describe("survivor", merge["survivor"]),
                             **describe("duplicate", merge["duplicate"])})

    with open(review_dir / "duplicate_review.csv", "w", encoding="utf-8", newline="") as out:
        fieldnames = ["a_id", "b_id", "reason"] + [f"{p}_{f}" for p in ("a", "b")
                       for f in ("title", "volume", "authors", "publisher", "year", "edition", "isbn")]
        writer = csv.DictWriter(out, fieldnames=fieldnames, extrasaction="ignore")
        writer.writeheader()
        for item in review:
            writer.writerow({"a_id": item["a"]["id"], "b_id": item["b"]["id"], "reason": item["reason"],
                             **describe("a", item["a"]), **describe("b", item["b"])})

    duplicates = {m["duplicate"]["id"] for m in merges}
    print(f"books: {len(books)}")
    print(f"proposed merges: {len(merges)} (books that would disappear: {len(duplicates)}; "
          f"books left: {len(books) - len(duplicates)})")
    print(f"pairs to review (author missing on one side): {len(review)}")
    print(f"written: {review_dir / 'duplicate_merges.csv'}")
    print(f"written: {review_dir / 'duplicate_review.csv'}")


if __name__ == "__main__":
    main()
