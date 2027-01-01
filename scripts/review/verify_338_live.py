"""Verify deployed checkpoint 338 against its manifest, metadata CSV and graph lot."""
import csv
import hashlib
import json
from pathlib import Path
import sys
import urllib.request

root = Path(__file__).resolve().parents[2]
manifest = json.loads((root / "catalogue-latest.json").read_text())
assert manifest["checkpoint"] == 338
with (root / "data/review/editions-338.csv").open(newline="", encoding="utf-8") as f:
    decisions = {int(row["book_id"]): row for row in csv.DictReader(f)}
isbn_updates = {i:r["proposed_isbn"] for i,r in decisions.items() if not r["isbn"] and r["proposed_isbn"]}
year_updates = {i:int(r["proposed_publication_year"]) for i,r in decisions.items()
                if not r["publication_year"] and r["proposed_publication_year"]}
assert len(isbn_updates) == 14 and year_updates == {1075:2011}
with (root / "data/review/domaines-337-hold.csv").open(newline="", encoding="utf-8") as f:
    held = {int(row["book_id"]) for row in csv.DictReader(f)}
assert len(held) == 64
expected_edges = {(1104,557,"RECOMMENDED"),(557,2350,"RECOMMENDED"),
                  (1349,670,"ESSENTIAL"),(1064,670,"ESSENTIAL"),(557,670,"RECOMMENDED"),
                  (1481,895,"ESSENTIAL"),(453,895,"ESSENTIAL"),(670,895,"RECOMMENDED")}


def read(host, path, *, decode=True):
    with urllib.request.urlopen(urllib.request.Request(
        host.rstrip("/") + path, headers={"User-Agent": "Catalogue338Verification/1.0"}
    ), timeout=20) as response:
        assert response.status == 200
        raw = response.read()
    return (json.loads(raw) if decode else raw.decode("utf-8")), hashlib.sha256(raw).hexdigest()


def verify(host):
    publication, _ = read(host, "/api/publication")
    assert publication["publicationBranch"] == "main"
    assert publication["deployedCheckpoint"] == 338 == publication["deployedStep"]
    assert publication["deployedCommit"] == manifest["source_commit"] == publication["source_commit"]
    assert publication["sha256"] == manifest["sha256"] and publication["updateAvailable"] is False
    catalogue, cat_sha = read(host, "/catalogue.json")
    graph, graph_sha = read(host, "/graph.json")
    assert catalogue["version"] == graph["checkpoint"] == 338
    assert catalogue["commit"] == manifest["source_commit"]
    books = {b["book_id"]: b for b in catalogue["books"]}
    assert len(books) == 2320
    assert {i for i,b in books.items() if b["subject"] is None} == held
    assert sum(b["isbn"] is None for b in books.values()) == 1754 - len(isbn_updates)
    assert sum(b["publication_year"] is None for b in books.values()) == 1332 - len(year_updates)
    assert all(books[i]["isbn"] == isbn for i,isbn in isbn_updates.items())
    assert all(books[i]["publication_year"] == year for i,year in year_updates.items())
    for i, isbn in isbn_updates.items():
        assert [b["book_id"] for b in books.values() if b["isbn"] == isbn] == [i]
    assert len(catalogue["sources"]) == 3221
    edges = catalogue["dependencies"]
    assert len(edges) == 107 and sum(e["kind"] == "ESSENTIAL" for e in edges) == 50
    new = [e for e in edges if e.get("note", "").startswith("[338 ")]
    assert {(e["prerequisite_id"],e["book_id"],e["kind"]) for e in new} == expected_edges
    assert all(books[i]["subject"] for e in new for i in [e["book_id"], e["prerequisite_id"]])
    assert graph["pairs"] == 267 and graph["depth"] == 6
    model, _ = read(host, "/model.mjs", decode=False)
    assert "338_study_paths.md" in model and "'generalistes','Mathématiques générales'" in model
    print(host, "verified", cat_sha, graph_sha)
    return cat_sha, graph_sha


if __name__ == "__main__":
    assert len(sys.argv) > 1, "Specify one or more deployment origins"
    hashes = [verify(host) for host in sys.argv[1:]]
    assert len(set(hashes)) == 1, "Deployed projections differ"
