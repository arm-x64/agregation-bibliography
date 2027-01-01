"""Rehearse the transition from PR #2 without changing the current checkout."""
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import tempfile

root = Path(__file__).resolve().parents[2]
generator = root / "scripts/review/catalogue_manifest.py"
baseline = "47fabcf581330d55361afff6aa2cf7fbe3b4755a"
(root / "tmp").mkdir(exist_ok=True)
repo = Path(tempfile.mkdtemp(prefix="catalog-manifest-", dir=root / "tmp"))
print("Local fixture retained in", repo, flush=True)


def git(*args):
    return subprocess.check_output(["git", *args], cwd=repo, text=True).strip()


def generate(*args, reject=None):
    before = manifest.read_bytes()
    result = subprocess.run([sys.executable, "-B", generator, *args], cwd=repo,
                            stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    if reject:
        assert result.returncode and reject in result.stderr.decode(), result.stderr
    else:
        result.check_returncode()
    if args or reject:
        assert manifest.read_bytes() == before
    return result.stdout


def commit(message):
    git("add", "dump", "catalogue-latest.json")
    git("-c", "user.name=Test", "-c", "user.email=test@example.invalid", "commit", "-qm", message)
    return git("rev-parse", "HEAD")


git("clone", "--quiet", "--shared", "--no-checkout", str(root), ".")
git("checkout", "--quiet", "--detach", baseline)
manifest = repo / "catalogue-latest.json"
original = manifest.read_bytes()
assert generate("--stdout") == generate("--checkpoint", "330") == original
assert generate("--checkpoint", "327") == (repo / "dump/catalogue-327.json").read_bytes()
for step in (320, 324, 325, 326, 329):
    release = json.loads(generate("--checkpoint", str(step)))
    git("merge-base", "--is-ancestor", release["source_commit"], "cecf5541f55ef061d5806270e51f69f30ef8f5b4")
generate()
assert manifest.read_bytes() == original
print("PASS historical 320–330, exact 327 and 330, idempotent publication")

# A synthetic triplet exercises Git provenance only. No database or remote writes.
archive = repo / "dump/agregation-enriched-1-331.dump"
archive.write_bytes(b"fixture")
assert generate("--stdout") == original
checksum = archive.with_suffix(".dump.sha256")
checksum.write_text(f"{hashlib.sha256(archive.read_bytes()).hexdigest()}  {archive.name}\n")
fingerprints = archive.with_suffix(".fingerprints.txt")
fingerprints.write_text("book|1|test\nbook_record|1|test\n")
generate(reject="ls-files")
pin = commit("Synthetic export")
generate()
new = json.loads(manifest.read_bytes())
assert new["checkpoint"] == 331 and new["source_commit"] == pin
commit("Synthetic release")
assert generate("--stdout") == manifest.read_bytes()
assert generate("--checkpoint", "330") == original
manifest.write_text(json.dumps({**new, "checkpoint": 332}))
generate(reject="downgrade")
manifest.write_text(json.dumps({**new, "source_commit": "0"*40}))
generate(reject="replace")
manifest.write_text(json.dumps(new, indent=2) + "\n")
archive.write_bytes(b"changed")
generate(reject="Invalid digest")
archive.write_bytes(b"fixture")
fingerprints.write_text("book|2|test\nbook_record|1|test\n")
generate(reject="Unexpected book count")
fingerprints.write_text("book|1|test\nbook_record|1|test\n")
(repo / "dump/catalogue-327.json").write_text("{}")
commit("Corrupt historical manifest")
generate(reject="--diff-filter=DMT")
print("PASS synthetic 331, incomplete and untracked files, rollback, replacement, digest, counts and history")
