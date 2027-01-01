"""Verify live checkpoint 339 and every untouched catalogue field against 338."""
import csv
import hashlib
import json
from pathlib import Path
import sys
import urllib.request

root = Path(__file__).resolve().parents[2]
manifest = json.loads((root / "catalogue-latest.json").read_text())
assert manifest["checkpoint"] == 339
assert len(sys.argv) > 2, "Specify the verified checkpoint 338 catalogue JSON and deployment origin(s)"
baseline_bytes = Path(sys.argv[1]).read_bytes()
assert hashlib.sha256(baseline_bytes).hexdigest() == "95de4541d91c66a848f67d0229ad5534f59e6ca686b1d351a19fa2763fb3565c"
baseline = json.loads(baseline_bytes)
assert baseline["version"] == 338
with (root / "data/review/editions-339.csv").open(newline="", encoding="utf-8") as f:
    decisions = {int(row["book_id"]): row for row in csv.DictReader(f)}
assert len(decisions) == 13
expected_books = {b["book_id"]: dict(b) for b in baseline["books"]}
for i, row in decisions.items():
    b = expected_books[i]
    assert b["isbn"] is None and not row["isbn"] and row["proposed_isbn"]
    assert (str(b["publication_year"]) if b["publication_year"] is not None else "") == row["proposed_publication_year"]
    assert (b["edition_label"] or "") == row["proposed_edition_label"]
    b["isbn"] = row["proposed_isbn"]
assert sum(b["isbn"] is None for b in expected_books.values()) == 1727


def read(host, path, *, decode=True):
    with urllib.request.urlopen(urllib.request.Request(
        host.rstrip("/") + path, headers={"User-Agent": "Catalogue339Verification/1.0"}
    ), timeout=20) as response:
        assert response.status == 200
        raw = response.read()
    return (json.loads(raw) if decode else raw.decode("utf-8")), hashlib.sha256(raw).hexdigest()


def verify(host):
    publication, _ = read(host, "/api/publication")
    assert publication["publicationBranch"] == "main"
    assert publication["deployedCheckpoint"] == 339 == publication["deployedStep"]
    assert publication["deployedCommit"] == manifest["source_commit"] == publication["source_commit"]
    assert publication["sha256"] == manifest["sha256"] and publication["updateAvailable"] is False
    catalogue, cat_sha = read(host, "/catalogue.json")
    graph, graph_sha = read(host, "/graph.json")
    assert catalogue["version"] == graph["checkpoint"] == 339
    assert catalogue["commit"] == graph["commit"] == manifest["source_commit"]
    books = {b["book_id"]: b for b in catalogue["books"]}
    assert books == expected_books
    assert catalogue["sources"] == baseline["sources"]
    assert catalogue["dependencies"] == graph["dependencies"] == baseline["dependencies"]
    assert graph["pairs"] == 267 and graph["depth"] == 6
    assert len(books) == 2320 and len(catalogue["sources"]) == 3221 and len(graph["dependencies"]) == 107
    assert sum(b["isbn"] is not None for b in books.values()) == 593
    model, _ = read(host, "/model.mjs", decode=False)
    assert "338_study_paths.md" in model and "'generalistes','Mathématiques générales'" in model
    print(host, "verified", cat_sha, graph_sha)
    return cat_sha, graph_sha


if __name__ == "__main__":
    hashes = [verify(host) for host in sys.argv[2:]]
    assert len(set(hashes)) == 1, "Deployed projections differ"
