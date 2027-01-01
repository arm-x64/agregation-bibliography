"""Verify deployed checkpoint 336 against the published manifest and reviewed CSV."""
import csv
import hashlib
import json
from pathlib import Path
import sys
import urllib.request

root = Path(__file__).resolve().parents[2]
manifest = json.loads((root / "catalogue-latest.json").read_text())
assert manifest["checkpoint"] == 336
with (root / "data/review/domaines-336.csv").open(newline="", encoding="utf-8") as f:
    decisions = {int(row["book_id"]): row["proposed_subject"] for row in csv.DictReader(f)}
assert len(decisions) == 151


def read(host, path):
    with urllib.request.urlopen(urllib.request.Request(
        host.rstrip("/") + path, headers={"User-Agent": "Catalogue336Verification/1.0"}
    ), timeout=20) as response:
        assert response.status == 200
        raw = response.read()
    return json.loads(raw), hashlib.sha256(raw).hexdigest()


def verify(host):
    publication, _ = read(host, "/api/publication")
    assert publication["publicationBranch"] == "main"
    assert publication["deployedCheckpoint"] == 336 == publication["deployedStep"]
    assert publication["deployedCommit"] == manifest["source_commit"]
    assert publication["source_commit"] == manifest["source_commit"]
    assert publication["sha256"] == manifest["sha256"]
    assert publication["updateAvailable"] is False
    catalogue, cat_sha = read(host, "/catalogue.json")
    graph, graph_sha = read(host, "/graph.json")
    assert catalogue["version"] == graph["checkpoint"] == 336
    assert catalogue["commit"] == manifest["source_commit"]
    books = {b["book_id"]: b for b in catalogue["books"]}
    assert len(books) == 2320
    assert sum(b["subject"] is None for b in books.values()) == 254 - len(decisions)
    assert all(books[i]["subject"] == subject for i, subject in decisions.items())
    generalists = {i for i,b in books.items() if b["subject"] in {"Mathématiques générales", "General mathematics", "General mathematics; Agrégation preparation"}}
    assert len(generalists) == 16 + sum(s == "Mathématiques générales" for s in decisions.values())
    assert not any(books[i]["subject"] is None for i in generalists)
    with urllib.request.urlopen(urllib.request.Request(host.rstrip("/") + "/model.mjs", headers={"User-Agent": "Catalogue336Verification/1.0"}), timeout=20) as response:
        assert response.status == 200
        model_source = response.read().decode("utf-8")
    assert "'generalistes','Mathématiques générales'" in model_source
    assert "336_study_paths.md" in model_source
    edges = catalogue["dependencies"]
    assert len(edges) == 87 and sum(e["kind"] == "ESSENTIAL" for e in edges) == 40
    assert len(catalogue["sources"]) == 3221
    assert graph["pairs"] == 209 and graph["depth"] == 6
    new = [e for e in edges if e.get("note", "").startswith("[336 ")]
    assert len(new) == 11
    assert all(books[i]["subject"] for e in new for i in (e["book_id"], e["prerequisite_id"]))
    print(host, "verified", cat_sha, graph_sha)
    return cat_sha, graph_sha


if __name__ == "__main__":
    assert len(sys.argv) > 1, "Specify one or more deployment origins"
    hashes = [verify(host) for host in sys.argv[1:]]
    assert len(set(hashes)) == 1, "Deployed projections differ"
