"""List the rows of CSV files whose number of columns differs from the header.

Read-only. Use it to find rows broken by unquoted commas or missing fields,
which scripts/python/import_csv.py refuses to import.

    uv run python scripts/python/check_csv_columns.py <file.csv> [<file.csv> ...]
"""

import csv
import io
import sys
from pathlib import Path


def main() -> None:
    sys.stdout.reconfigure(encoding="utf-8")
    for name in sys.argv[1:]:
        path = Path(name)
        text = path.read_bytes().decode("utf-8-sig")
        delimiter = ";" if text.splitlines()[0].count(";") > text.splitlines()[0].count(",") else ","
        reader = csv.reader(io.StringIO(text, newline=""), delimiter=delimiter)
        header = next(reader)
        print(f"\n##### {path.name}  ({len(header)} columns: {', '.join(header)})")
        bad = 0
        for number, row in enumerate(reader, start=1):
            if len(row) != len(header):
                bad += 1
                print(f"row {number} (line {reader.line_num}): {len(row)} columns -> {row}")
        if not bad:
            print("all rows have the right number of columns")


if __name__ == "__main__":
    main()
