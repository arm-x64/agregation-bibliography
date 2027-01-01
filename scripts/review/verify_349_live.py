"""Verify live checkpoint 349 and every untouched catalogue field against the locally verified 348 projection (derived from live 347 and the exact 348 lot)."""
import csv
import hashlib
import json
from pathlib import Path
import sys
import urllib.request

root = Path(__file__).resolve().parents[2]
manifest = json.loads((root / "catalogue-latest.json").read_text())
assert manifest["checkpoint"] == 349
assert len(sys.argv) > 2, "Specify the verified checkpoint 348 catalogue JSON and deployment origin(s)"
baseline_bytes = Path(sys.argv[1]).read_bytes()
assert hashlib.sha256(baseline_bytes).hexdigest() == "003fb83120ca5a1b6f263a1c5c177595ef41ac05d96595bb7bf6a2911889811b"
baseline = json.loads(baseline_bytes)
assert baseline["version"] == 348
with (root / "data/review/editions-349.csv").open(newline="", encoding="utf-8") as f:
    decisions = {int(row["book_id"]): row for row in csv.DictReader(f)}
expected_books = {b["book_id"]: dict(b) for b in baseline["books"]}
changes = {"isbn":0, "publication_year":0, "edition_label":0}


def value(field, raw):
    return (int(raw) if field == "publication_year" else raw) if raw else None


for i, row in decisions.items():
    b = expected_books[i]
    changed = False
    for field in changes:
        old = value(field, row[field])
        next_value = value(field, row["proposed_" + field])
        assert b[field] == old
        if next_value != old:
            assert old is None and next_value is not None, "Only fill missing metadata"
            b[field] = next_value
            changes[field] += 1
            changed = True
    assert changed
assert changes["isbn"] == 7 and changes["publication_year"] == 0
assert changes["edition_label"] == 0
assert len(decisions) == sum(changes.values())


def read(host, path, *, decode=True):
    with urllib.request.urlopen(urllib.request.Request(
        host.rstrip("/") + path, headers={"User-Agent": "Catalogue349Verification/1.0"}
    ), timeout=20) as response:
        assert response.status == 200
        raw = response.read()
    return (json.loads(raw) if decode else raw.decode("utf-8")), hashlib.sha256(raw).hexdigest()


def verify(host):
    publication, _ = read(host, "/api/publication")
    assert publication["publicationBranch"] == "main"
    assert publication["deployedCheckpoint"] == 349 == publication["deployedStep"]
    assert publication["deployedCommit"] == manifest["source_commit"] == publication["source_commit"]
    assert publication["sha256"] == manifest["sha256"] and publication["updateAvailable"] is False
    catalogue, cat_sha = read(host, "/catalogue.json")
    graph, graph_sha = read(host, "/graph.json")
    assert catalogue["version"] == graph["checkpoint"] == 349
    assert catalogue["commit"] == graph["commit"] == manifest["source_commit"]
    books = {b["book_id"]: b for b in catalogue["books"]}
    assert books == expected_books
    assert catalogue["sources"] == baseline["sources"]
    assert catalogue["dependencies"] == graph["dependencies"] == baseline["dependencies"]
    assert graph["pairs"] == 267 and graph["depth"] == 6
    assert len(books) == 2320 and len(catalogue["sources"]) == 3221 and len(graph["dependencies"]) == 107
    assert sum(b["isbn"] is not None for b in books.values()) == 679+changes["isbn"]
    assert sum(b["publication_year"] is not None for b in books.values()) == 992+changes["publication_year"]
    assert sum(b["subject"] is None for b in books.values()) == 64
    assert sum(b["edition_label"] is None for b in books.values()) == 1960-changes["edition_label"]
    model, _ = read(host, "/model.mjs", decode=False)
    assert "338_study_paths.md" in model and "'generalistes','Mathématiques générales'" in model
    print(host, "verified", cat_sha, graph_sha)
    return cat_sha, graph_sha


if __name__ == "__main__":
    hashes = [verify(host) for host in sys.argv[2:]]
    assert len(set(hashes)) == 1, "Deployed projections differ"
