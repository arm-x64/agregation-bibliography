"""Audit the read-only finder results and search for overlooked pairs.

Run find_duplicate_books.py first, against the same snapshot. Output is
pairwise evidence for human review, never input to merge_duplicate_books.py.
"""
import argparse
import csv
import os
import re
from collections import Counter, defaultdict
from difflib import SequenceMatcher
from itertools import combinations
from pathlib import Path

import psycopg
from psycopg.rows import dict_row

from find_duplicate_books import (
    normalise, normalise_isbn, normalise_publisher, same_authors, surnames,
)

QUERY = """
SELECT b.book_id AS id, b.title, b.authors, b.publisher, b.publication_year AS year,
       b.edition_label AS edition, b.volume, b.isbn, b.subtitle, b.language,
       ARRAY(SELECT a.location_id FROM book_availability a
             WHERE a.book_id = b.book_id ORDER BY a.location_id) AS locations,
       EXISTS (SELECT 1 FROM dependency d
               WHERE b.book_id IN (d.book_id, d.prerequisite_id)) AS dependency,
       (SELECT count(*) FROM book_source s WHERE s.book_id = b.book_id) AS sources
FROM book b ORDER BY b.book_id
"""
SOURCE_QUERY = """
SELECT s.book_id, b.source_filename, r.source_row_number
FROM book_source s
JOIN import_row r USING (import_row_id)
JOIN import_batch b USING (batch_id)
WHERE s.book_id = ANY(%s)
ORDER BY s.book_id, b.source_filename, r.source_row_number
"""
FIELDS = ("id", "title", "authors", "publisher", "year", "edition", "volume",
          "isbn", "subtitle", "language", "sources")
DETAILS = ("volume", "year", "edition", "isbn", "publisher", "subtitle", "language")
IGNORE = {"et", "and", "al", "dir", "direction", "collectif", "auteurs", "divers"}
TITLE_MARKERS = {
    "subject": {"analyse", "algebre", "geometrie", "probabilites"},
    "track": {"mp", "mpsi", "mp2i", "pc", "pcsi", "psi", "pt", "ptsi", "bcpst"},
    "exam": {"interne", "externe"},
    "programming language": {"c", "ml", "java", "python", "ocaml"},
}


def isbn13(value):
    """Match only checksum-valid ISBNs, converting ISBN-10 to 978 form."""
    digits = normalise_isbn(value)
    if re.fullmatch(r"[0-9]{9}[0-9X]", digits):
        if sum((10 - i) * (10 if c == "X" else int(c)) for i, c in enumerate(digits)) % 11:
            return ""
        prefix = "978" + digits[:9]
    elif re.fullmatch(r"97[89][0-9]{10}", digits):
        prefix = digits[:12]
    else:
        return ""
    check = -sum(int(c) * (3 if i % 2 else 1) for i, c in enumerate(prefix)) % 10
    result = prefix + str(check)
    return result if len(digits) == 10 or result == digits else ""


def prepare(row):
    """Keep original values for inspection alongside comparison keys."""
    keys = {k: normalise(row[k]) for k in ("title", "volume", "edition", "subtitle", "language")}
    # Fold unqualified ordinal labels only. Preserve "revue", years and other qualifiers.
    edition = re.fullmatch(r"(\d{1,2})(?:e|eme|re|ere|er|st|nd|rd|th)?(?: ed| edition)?", keys["edition"])
    if edition:
        keys["edition"] = edition[1]
    valid = isbn13(row["isbn"])
    keys.update(year=row["year"], publisher=normalise_publisher(row["publisher"]),
                isbn=valid or normalise_isbn(row["isbn"]))
    tokens = sorted(w for w in normalise(row["authors"]).split() if w not in IGNORE)
    names = surnames(row["authors"]) - IGNORE - {""}
    return dict(row, keys=keys, valid=valid, tokens=tokens, names=names)


def conflicts(a, b):
    # A missing volume may identify a whole set rather than a single volume.
    x, y = a["keys"], b["keys"]
    diff = [k for k in DETAILS if x[k] != y[k] and (k == "volume" or (x[k] and y[k]))]
    # In the French syllabus, M and M′ designate different tracks.
    track = r"\b[Mm]['’′](?!\w)"
    if bool(re.search(track, a["title"])) != bool(re.search(track, b["title"])):
        diff.append("M prime")
    if x["title"] != y["title"]:
        # A long series title can differ by only a subject, track, or part number.
        left, right = set(x["title"].split()), set(y["title"].split())
        for label, markers in TITLE_MARKERS.items():
            if left & markers and right & markers and left & markers != right & markers:
                diff.append(label)
        roman = r"\b(?:I{1,3}|IV|VI{0,3}|IX|XI{0,3})\b"
        if re.findall(roman, a["title"]) != re.findall(roman, b["title"]):
            diff.append("Roman numeral")
    return diff


def name_evidence(a, b):
    if not a["tokens"] or not b["tokens"]:
        return "missing"
    if a["tokens"] == b["tokens"] and any(len(t) > 2 for t in a["tokens"]):
        return "same tokens"
    if same_authors(a["names"], b["names"]):
        return "surname match" if a["names"] == b["names"] else "partial list"
    # Rescue differences in comma-separated lists and surname-first ordering.
    shared = set(a["tokens"]) & set(b["tokens"])
    if any(w in shared and len(w) >= 3 for w in a["names"] | b["names"]):
        return "partial name"
    return "different"


def candidates(books):
    """Block by title, verified ISBN or surname before comparing variants."""
    indexes = [defaultdict(list) for _ in range(3)]
    for i, b in books.items():
        indexes[0][b["keys"]["title"]].append(i)
        indexes[1][b["valid"]].append(i)
        for name in b["names"]:
            if len(name) >= 3:
                indexes[2][name].append(i)
    for index in indexes:
        index.pop("", None)
    pairs = {pair for index in indexes for group in index.values()
             for pair in combinations(sorted(group), 2)}
    for i, j in sorted(pairs):
        a, b = books[i], books[j]
        x, y = a["keys"]["title"], b["keys"]["title"]
        if a["valid"] and a["valid"] == b["valid"]:
            yield i, j, "ISBN"
        elif x and x == y and name_evidence(a, b) != "different":
            yield i, j, "title"
        elif (x != y and min(len(x), len(y)) >= 15
              and same_authors(a["names"], b["names"])
              and re.findall(r"\d+", x) == re.findall(r"\d+", y)
              and SequenceMatcher(None, x, y, autojunk=False).ratio() >= 0.94):
            yield i, j, "similar title"


def read_finder(directory, books):
    labels, roots = {}, {}
    for filename, left, right, label in (
        ("duplicate_merges.csv", "survivor", "duplicate", "proposal"),
        ("duplicate_review.csv", "a", "b", "missing author"),
    ):
        with (directory / filename).open(encoding="utf-8-sig", newline="") as stream:
            for row in csv.DictReader(stream):
                a, b = (int(row[s + "_id"]) for s in (left, right))
                for side, i in ((left, a), (right, b)):
                    fields = {k: str(books[i][k] or "") for k in
                              ("title", "authors", "publisher", "year", "edition")}
                    fields["volume"] = normalise(books[i]["volume"])
                    fields["isbn"] = normalise_isbn(books[i]["isbn"])
                    for k, expected in fields.items():
                        if expected != row[side + "_" + k]:
                            raise ValueError(f"Stale {filename} for book {i}, field {k}")
                pair = tuple(sorted((a, b)))
                if a == b or pair in labels:
                    raise ValueError(f"Invalid pair {pair} in {filename}")
                labels[pair] = label
                if label == "proposal":
                    roots[b] = roots[a] = a
    return labels, roots


def audit(books, labels, roots):
    pairs = {(i, j): reason for i, j, reason in candidates(books)}
    for pair in labels:
        pairs.setdefault(pair, "finder only")

    # A sparse record may match two incompatible editions. Keep both options visible.
    neighbors = defaultdict(set)
    for (i, j), reason in pairs.items():
        a, b = books[i], books[j]
        if reason != "finder only" and not conflicts(a, b):
            if b["tokens"]:
                neighbors[i].add(j)
            if a["tokens"]:
                neighbors[j].add(i)
    ambiguous = {i for i, ids in neighbors.items()
                 if any(conflicts(books[x], books[y]) for x, y in combinations(ids, 2))}

    for (i, j), reason in sorted(pairs.items()):
        a, b = books[i], books[j]
        origin = labels.get((i, j), "additional")
        if origin == "additional" and i in roots and roots[i] == roots.get(j):
            origin = "within proposal group"
        author = name_evidence(a, b)
        diff = conflicts(a, b)
        flags = []
        if i in ambiguous or j in ambiguous:
            flags.append("competing editions")
        if a["keys"]["title"] != b["keys"]["title"]:
            flags.append("title variation")
        if author != "same tokens":
            flags.append("check authors")
        if any(book["isbn"] and not book["valid"] for book in (a, b)):
            flags.append("invalid ISBN")
        if set(a["locations"]) & set(b["locations"]):
            flags.append("shared location")
        if a["dependency"] or b["dependency"]:
            flags.append("dependency")
        shared = [k for k in DETAILS if a["keys"][k] and a["keys"][k] == b["keys"][k]]
        gaps = [k for k in DETAILS if bool(a["keys"][k]) != bool(b["keys"][k])]
        if not ({"publisher", "isbn"} & set(shared) or {"year", "edition"} <= set(shared)):
            flags.append("limited edition evidence")
        status = "conflicts" if diff else ("review" if flags or gaps else "likely")
        result = dict(origin=origin, match=reason, authors=author, shared=", ".join(shared),
                      missing_on_one_side=", ".join(gaps), conflicts=", ".join(diff),
                      cautions=", ".join(flags))
        for side, book in (("a", a), ("b", b)):
            result.update({side + "_" + k: book[k] for k in FIELDS})
        yield status, result


def trace_likely(db, books, rows):
    pairs = [(r["a_id"], r["b_id"]) for status, r in rows if status == "likely"]
    ids = {i for pair in pairs for i in pair}
    sources = defaultdict(list)
    for row in db.execute(SOURCE_QUERY, (sorted(ids),)):
        sources[row["book_id"]].append((row["source_filename"], row["source_row_number"]))
    if any(len(sources[i]) != books[i]["sources"] for i in ids):
        raise ValueError("Source counts changed during the scan")
    for a, b in pairs:
        for i in (a, b):
            for filename, number in sources[i]:
                yield a, b, i, filename, number


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--finder-dir", required=True, type=Path)
    parser.add_argument("--output-dir", required=True, type=Path)
    args = parser.parse_args()
    with psycopg.connect(os.environ["DATABASE_URL"], row_factory=dict_row) as db:
        db.read_only = True
        db.isolation_level = psycopg.IsolationLevel.REPEATABLE_READ
        books = {r["id"]: prepare(r) for r in db.execute(QUERY)}
        labels, roots = read_finder(args.finder_dir, books)
        rows = list(audit(books, labels, roots))
        sources = list(trace_likely(db, books, rows))
    print(f"{len(books)} books, {len(roots)} IDs in {len(set(roots.values()))} proposed groups")
    print(f"Valid ISBNs: {sum(bool(b['valid']) for b in books.values())}. "
          f"Matching ISBN pairs: {sum(r['match'] == 'ISBN' for _, r in rows)}")
    args.output_dir.mkdir(parents=True, exist_ok=True)
    with (args.output_dir / "likely_sources.csv").open("w", encoding="utf-8", newline="") as out:
        writer = csv.writer(out, lineterminator="\n")
        writer.writerow(["a_id", "b_id", "book_id", "source_filename", "source_row_number"])
        writer.writerows(sources)
    print(f"Traced {len(sources)} source links for {len({s[2] for s in sources})} likely-match IDs.")
    fields = ["origin", "match", "authors", "shared", "missing_on_one_side", "conflicts",
              "cautions"] + [s + "_" + k for s in ("a", "b") for k in FIELDS]
    for status in ("likely", "review", "conflicts"):
        group = [r for s, r in rows if s == status]
        group.sort(key=lambda r: (r["match"] != "ISBN", r["origin"] != "proposal",
                                  normalise(r["a_title"]), r["a_id"], r["b_id"]))
        with (args.output_dir / (status + ".csv")).open("w", encoding="utf-8", newline="") as out:
            writer = csv.DictWriter(out, fields, lineterminator="\n")
            writer.writeheader()
            writer.writerows(group)
        ids = {r[k] for r in group for k in ("a_id", "b_id")}
        print(f"{status}: {len(group)} pairs, {len(ids)} books. "
              f"{dict(Counter(r['origin'] for r in group))}, {dict(Counter(r['match'] for r in group))}")


if __name__ == "__main__":
    main()
