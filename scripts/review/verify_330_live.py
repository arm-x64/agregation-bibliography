"""Verify the public Worker against a locally restored and tested checkpoint 330."""
from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import sys
import time


def check(condition, message):
    if not condition:
        raise ValueError(message)


def fetch(host, path, nonce):
    url = f"https://{host}/{path}?verify={nonce}"
    return subprocess.check_output([
        "curl", "--fail", "--silent", "--show-error", "--max-time", "40",
        "--compressed", "--header", "Cache-Control: no-cache", url,
    ])


def verify(host, manifest, expected):
    nonce = time.time_ns()
    publication = json.loads(fetch(host, "api/publication", nonce))
    deployed = publication.get("deployedCheckpoint")
    check(deployed == 330, f"{host} deployed checkpoint {deployed}")
    for key in ("checkpoint", "books", "archive", "source_commit", "sha256", "fingerprints"):
        check(publication.get(key) == manifest[key], f"{host} mismatched {key}")
    check(publication.get("deployedStep") == 330 and
          publication.get("deployedCommit") == manifest["source_commit"] and
          publication.get("updateAvailable") is False, f"{host} inconsistent publication")
    for path, digest in expected.items():
        actual = sha256(fetch(host, path, nonce)).hexdigest()
        check(actual == digest, f"{host} different {path} digest {actual}")
    return f"{host} OK 330 | 2320 books | 3221 sources | 38 edges | 90 pairs | depth 6"


def main(explorer):
    manifest = json.loads(Path("catalogue-latest.json").read_bytes())
    check(manifest["checkpoint"] == 330, "Expected checkpoint 330")
    check(sha256(Path(manifest["archive"]).read_bytes()).hexdigest() == manifest["sha256"],
          "Local archive differs from manifest")
    assets = {name: (explorer / "client" / name).read_bytes()
              for name in ("catalogue.json", "graph.json")}
    books = json.loads(assets["catalogue.json"])
    graph = json.loads(assets["graph.json"])
    check(books["version"] == graph["checkpoint"] == graph["step"] == 330 and
          books["commit"] == graph["commit"] == manifest["source_commit"] and
          books["sha256"] == manifest["sha256"], "Wrong local projections")
    edges = books["dependencies"]
    check(len(books["books"]) == manifest["books"] == 2320 and len(books["sources"]) == 3221
          and edges == graph["dependencies"] and len(edges) == 38
          and all(sum(d["kind"] == k for d in edges) == 19 for k in ("ESSENTIAL", "RECOMMENDED"))
          and graph["pairs"] == 90 and graph["depth"] == 6, "Unexpected local totals")
    expected = {name: sha256(data).hexdigest() for name, data in assets.items()}
    print("Validated local projections", expected, flush=True)
    failures = []
    with ThreadPoolExecutor(max_workers=2) as pool:
        jobs = {host: pool.submit(verify, host, manifest, expected)
                for host in ("invariant.fun", "www.invariant.fun")}
        for host, job in jobs.items():
            try:
                print(job.result())
            except (OSError, ValueError, subprocess.CalledProcessError) as error:
                failures.append(f"{host} failed — {error}")
    if failures:
        raise SystemExit("\n".join(failures))


if __name__ == "__main__":
    main(Path(sys.argv[1]))
