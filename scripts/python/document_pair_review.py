"""Publish the reviewed decisions for this specific 127-pair snapshot.

Run after check_likely_sources.py, from the repository root. This is a review
record, not a merge plan. The recorded exceptions are tied to both book IDs.
"""
from collections import Counter, defaultdict

from check_likely_sources import OUT, REPORT, read, write
from find_duplicate_books import normalise, normalise_publisher
from review_remaining_duplicates import isbn13


# Layout exceptions checked against the originals. Positions are one-based.
MANUAL = {
    1038: ("jury PDF", 163), 1039: ("jury PDF", 163),
    2640: ("Rennes HTML", 210), 2641: ("Rennes HTML", 210),
    2626: ("Rennes HTML", 3800),
}
ISBN_PAIRS = {
    (1004, 1105): ("9782759819263", "2016", "4", "Keep 1105 with the ISBN-13. Exclude the earlier editions."),
    (1014, 1350): ("9782729834180", "2007", "2", "Keep Bertrand Hauchecorne despite one D. initial. Preserve the ISBN-13 and the full edition label."),
}
TITLE_EDITIONS = {(540, 2601): "3eme edition", (782, 2793): "2eme edition"}
HOLDINGS = {
    (509, 2584): "Both lists also describe the subtitled volume. Check 505 (Cédic/Nathan) and 509 (Nathan), one copy each, before combining anything.",
    (548, 2235): "547 and 548 each show three copies. Riche lists a two-volume set. Check the inventory before treating 2235 as a specific edition.",
}
NOTES = {
    (1038, 2640): "First item in the joint entry. Keep separate from the exercises in 1039.",
    (1039, 2641): "Second item in the joint entry. Keep separate from the textbook in 1038.",
    (582, 2626): "The archived spelling K¨onisberg was regularized to Königsberg in the CSV.",
    (616, 2658): "The five sources of 616 do not establish the edition. Two copies belong to 616 in total.",
}


def check(condition, message):
    if not condition:
        raise ValueError(message)


def position(row):
    i = int(row["book_id"])
    method, pos = row["checked_against"], row["page_line_or_row"]
    if i in MANUAL:
        ref, pos = MANUAL[i]
        check(method == ref, f"Changed evidence for {i}")
    check(bool(pos), f"Missing source location for {i}")
    if method == "jury PDF":
        return f"2026 p. {pos}"
    if method == "Rennes HTML":
        section = row["source_filename"].split("--")[-1].split(".")[0]
        return f"2007 {section} line {pos}"
    if i == 2235:
        return "Riche p. 1"
    return ""


def decide(pair, record, links):
    a, b = pair
    titles = [normalise(record[s + "_title"]) for s in ("a", "b")]
    check(titles[0] == titles[1], f"Different titles for {pair}")
    check(normalise_publisher(record["a_publisher"]) == normalise_publisher(record["b_publisher"]),
          f"Different publishers for {pair}")
    if pair in ISBN_PAIRS:
        code, year, number, note = ISBN_PAIRS[pair]
        for s in ("a", "b"):
            check(isbn13(record[s + "_isbn"]) == code and record[s + "_year"] == year,
                  f"ISBN or date changed for {pair}")
            check(record[s + "_edition"] in {number, number + "e édition"}, f"Check edition of {pair}")
        for row in links[a] + links[b]:
            check(not row["isbn_raw"] or isbn13(row["isbn_raw"]) == code, f"Check ISBN of {pair}")
            check(row["publication_year_raw"] in {"", year}, f"Check date of {pair}")
            check(row["edition_raw"] in {"", number, number + "e édition"}, f"Check edition of {pair}")
        return "RECOMMEND", f"Equivalent ISBNs, {year}, edition {number}.", note
    check(not any(r[k] for r in links[a] + links[b]
                  for k in ("edition_raw", "isbn_raw", "publication_year_raw")),
          f"Check new structured metadata for {pair}")
    if pair in TITLE_EDITIONS:
        label = TITLE_EDITIONS[pair]
        check(all(label in normalise(r["title_raw"]) for r in links[a] + links[b]),
              f"Check edition in source titles for {pair}")
        return ("RECOMMEND", f"Both titles specify edition {label[0]}.",
                f"Preserve the {label[0]}e édition label and the jury holding on {a}.")
    if pair == (556, 2611):
        check(all("1971" in r["title_raw"] for r in links[a] + links[b]), "Check Cartan date")
        return "CHECK YEAR", "Both titles include 1971.", "Verify the title page against 555 (Cours de calcul différentiel). Keep its one copy separate from the five on 556."
    if pair in HOLDINGS:
        return "CHECK HOLDINGS", "Another volume 2 at the same location.", HOLDINGS[pair]
    note = NOTES.get(pair, "")
    if not note and any(r["processing_status"] == "REVIEWED" for r in links[a]):
        note = "Checked the individual title in the PDF after splitting a combined source row."
    return "HOLD", "Same work likely. No edition identifier in either listing.", note


def main():
    links = defaultdict(list)
    for row in read(OUT / "linked_evidence.csv"):
        links[int(row["book_id"])].append(row)
    check({i for i in links for row in links[i] if not row["page_line_or_row"]} == set(MANUAL),
          "Manual exceptions have changed")
    holdings = {int(r["book_id"]): (r["location_id"], int(r["copies"]))
                for r in read(OUT / "volume_checks.csv")}
    for i, count in {505: 1, 509: 1, 547: 3, 548: 3, 555: 1, 556: 5}.items():
        check(holdings[i] == ("1", count), f"Check inventory for {i}")

    # Show other records for inspection only. Never transfer their dates to an undated pair.
    related = defaultdict(set)
    for path in ("review.csv", "conflicts.csv"):
        for r in read(REPORT / path):
            if r["match"] == "title" and r["authors"] == "same tokens":
                for left, right in (("a", "b"), ("b", "a")):
                    if any(r[right + "_" + k] for k in ("year", "edition", "isbn")):
                        related[int(r[left + "_id"])].add(int(r[right + "_id"]))
    out = []
    for r in read(REPORT / "likely.csv"):
        a, b = pair = int(r["a_id"]), int(r["b_id"])
        for s, i in (("a", a), ("b", b)):
            check(len(links[i]) == int(r[s + "_sources"]), f"Check source count for {i}")
        decision, reason, note = decide(pair, r, links)
        refs = [position(row) for row in links[a] + links[b]]
        related_ids = sorted((related[a] | related[b]) - set(pair))
        out.append(dict(decision=decision, a_id=a, b_id=b, title=r["a_title"],
                        authors=r["a_authors"], publisher=r["a_publisher"], evidence=reason,
                        source_locations=" / ".join(filter(None, refs)) or isbn13(r["a_isbn"]),
                        source_links=len(refs), other_edition_leads=" ".join(map(str, related_ids)),
                        review_note=note))
    counts = Counter(r["decision"] for r in out)
    check(len(out) == 127 and len({r[k] for r in out for k in ("a_id", "b_id")}) == 254,
          "Review coverage changed")
    check(sum(r["source_links"] for r in out) == 275, "Source coverage changed")
    order = ["RECOMMEND", "CHECK YEAR", "CHECK HOLDINGS", "HOLD"]
    out.sort(key=lambda r: (order.index(r["decision"]), normalise(r["title"]), r["a_id"]))
    write(REPORT / "decisions.csv", out)
    print("Reviewed 127 disjoint pairs, 254 records, 275 source links.", dict(counts))
    print("Recommended pairs:", [(r["a_id"], r["b_id"]) for r in out if r["decision"] == "RECOMMEND"])
    print("Held pairs with related dated or edition-specific entries:",
          sum(r["decision"] == "HOLD" and bool(r["other_edition_leads"]) for r in out))


if __name__ == "__main__":
    main()
