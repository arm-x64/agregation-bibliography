"""Build the latest manifest or print a historical one on a full Git checkout."""
import datetime
import hashlib
import json
from pathlib import Path
import re
import subprocess
import sys

# PR #2 grouped the original commits. Resolve old paths in the frozen history,
# never at the moving tip of either branch. A full checkout includes both.
LEGACY_TIP = "cecf5541f55ef061d5806270e51f69f30ef8f5b4"
LEGACY_LAST = 330


def latest(checkpoint=None):
    releases = {}
    for archive in Path("dump").glob("agregation-enriched-*-*.dump"):
        match = re.fullmatch(r"agregation-enriched-([1-9]\d*)-([1-9]\d*)\.dump", archive.name)
        if not match:
            continue
        books, step = map(int, match.groups())
        checksum = archive.with_suffix(".dump.sha256")
        fingerprints = archive.with_suffix(".fingerprints.txt")
        if not (checksum.is_file() and fingerprints.is_file()):
            continue
        if step in releases:
            raise ValueError(f"Ambiguous checkpoint {step}")
        releases[step] = books, archive, checksum, fingerprints

    step = max(releases) if checkpoint is None else checkpoint
    if step not in releases:
        raise ValueError(f"No complete release for checkpoint {step}")
    books, archive, checksum, fingerprints = releases[step]
    sha = hashlib.sha256(archive.read_bytes()).hexdigest()
    if checksum.read_text().split() != [sha, archive.name]:
        raise ValueError(f"Invalid digest or filename for {archive}")
    rows = [line.split("|") for line in fingerprints.read_text().splitlines()]
    for table in ("book", "book_record"):
        if [row[1] for row in rows if row[0] == table] != [str(books)]:
            raise ValueError(f"Unexpected {table} count")
    paths = [archive, checksum, fingerprints]
    subprocess.run(["git", "ls-files", "--error-unmatch", "--", *paths],
                   stdout=subprocess.DEVNULL, check=True)
    subprocess.run(["git", "diff", "--quiet", "HEAD", "--", *paths], check=True)
    history = LEGACY_TIP if step <= LEGACY_LAST else "HEAD"
    # Refuse missing or replaced legacy files even when a newer release exists.
    subprocess.run(["git", "diff", "--quiet", "--no-renames", "--diff-filter=DMT",
                    LEGACY_TIP, "HEAD", "--", "dump"], check=True)
    commit, timestamp = subprocess.check_output(
        ["git", "log", "-1", "--format=%H %ct", history, "--", *paths], text=True
    ).split()
    subprocess.run(["git", "diff", "--quiet", commit, "HEAD", "--", *paths], check=True)
    published = datetime.datetime.fromtimestamp(int(timestamp), datetime.timezone.utc)
    return dict(schema_version=1, checkpoint=step, archive=archive.as_posix(), sha256=sha,
                fingerprints=fingerprints.as_posix(), books=books, postgresql_major=17,
                published_at=published.strftime("%Y-%m-%dT%H:%M:%SZ"), source_commit=commit)


if __name__ == "__main__":
    # Historical exports are stdout-only. Keep the downgrade guard for latest.
    if len(sys.argv) == 3 and sys.argv[1] == "--checkpoint":
        print(json.dumps(latest(int(sys.argv[2])), indent=2))
        sys.exit(0)
    data = latest()
    path = Path("catalogue-latest.json")
    if path.exists():
        previous = json.loads(path.read_text())
        if previous["checkpoint"] > data["checkpoint"]:
            raise ValueError("Refusing to downgrade the manifest")
        if previous["checkpoint"] == data["checkpoint"] and previous != data:
            raise ValueError("Refusing to replace a published checkpoint")
    output = json.dumps(data, indent=2) + "\n"
    if sys.argv[1:] == ["--stdout"]:
        print(output, end="")
    elif len(sys.argv) == 1:
        path.write_text(output)
    else:
        raise SystemExit("usage: catalogue_manifest.py [--stdout | --checkpoint N]")
