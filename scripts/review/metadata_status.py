"""Reproduce the metadata status table used for batches 005–022."""
import re
from pathlib import Path


def update(batch, summary, *, isbn, year, edition, publisher, blank, partial, advice=""):
    path = Path("data/review/metadata/README.md")
    text = path.read_text(encoding="utf-8")
    metrics = {
        "Records": 2310, "Blank ISBN": isbn, "Non-empty ISBN failing format/checksum": 0,
        "Missing publication year": year, "Unspecified edition label": edition,
        "Missing publisher": publisher, "Blank displayed author": blank,
        "Partial author list": partial, "Unresolved author credits": 7,
    }
    # Batch 019 documents two migrations. Preserve both in the replay instructions.
    steps = [int(x) for x in re.findall(r"sql/data/(\d+)_", summary)]
    first = steps[0]
    old = f"{first - 2} and {first - 1}, in that order"
    if old not in text or f"After batch {batch - 1:03} |\n" not in text:
        raise ValueError(f"Expected the status immediately before batch {batch:03}")
    order = ", ".join(map(str, [first - 2, first - 1, *steps[:-1]]))
    text = text.replace(old, f"{order} and {steps[-1]}, in that order")
    text = text.replace("Restore the baseline", f"{batch}. {summary}\n\nRestore the baseline")
    if advice:
        anchor = "Prioritize the remaining dated edition candidates"
        text = text.replace(anchor, f"{advice} {anchor}")
    lines = text.splitlines()
    for i, line in enumerate(lines):
        if line.startswith("| Metric |"):
            lines[i] += f" After batch {batch:03} |"
        elif line.startswith("|---|"):
            lines[i] += "---:|"
        elif line.startswith("| "):
            key = line.split("|")[1].strip()
            if key in metrics:
                lines[i] += f" {metrics[key]} |"
    path.write_text("\n".join(lines) + "\n", encoding="utf-8")
