"""Repair CSV files whose rows have the wrong number of columns.

The originals in data/csv/ are never modified. Repaired copies are written to
data/csv_repaired/ under the same file name (so import_batch.source_filename
still names the original source), together with repair_report.txt listing every
changed row, before and after, for manual review.

Only the structure is repaired; values are never altered, except that fields
which a stray comma had split are joined back with a comma.

Rules, chosen per file (see RULES):
  pad              a row with too few fields gets empty fields at the end.
  merge_into_last  extra fields are joined (with a comma) into the last
                   column (a subject list containing commas).
  merge_into_title extra fields are joined (with a comma) into the title,
                   column 2; the last (columns - 2) fields stay as they are
                   (publisher, year, edition, which follow the title).
  classify_middle  (lauragaymath file) a row with extra fields is rebuilt as
                   author, title, publisher, year, ISBN, edition, subject: the
                   non-empty values between year and subject go to ISBN when
                   they start with "ISBN", otherwise to edition. It refuses
                   rows with two values of the same kind.
Every file also gets "pad". A row that no rule can repair stops the script.
A few rows that no rule can repair are listed in OVERRIDES, each guarded by
the value it expects in the first column, and shown in the report.

    uv run python scripts/python/repair_csv.py
"""

import csv
import io
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "data" / "csv"
TARGET = ROOT / "data" / "csv_repaired"

RULES = {
    "animathor.fr__blog__bibliographie-mathematique-l3-magistere.csv": "merge_into_last",
    "megamathsblog.blogspot.com__2018__05__ils-ont-reussi-lagregation-interne-2018.csv": "pad",
    "perso.ens-rennes.fr__pierre.le-barbenchon__ref.csv": "pad",
    "sites.google.com__site__lauragaymath__agregation__bibliographie.csv": "classify_middle",
    "sites.google.com__view__newmegamaths__agregation.csv": "merge_into_title",
    "www.agregorio.net__biblio.php.csv": "merge_into_title",
}

# (file, data row number) -> (expected first field, repaired row).
OVERRIDES = {
    # Title "..., Licence, prépas, CAPES" lost its publisher/year/edition; the
    # following row of the file ("2022,") is an orphan and is left as it is.
    ("sites.google.com__view__newmegamaths__agregation.csv", 116): (
        "J.-E. Rombaldi; O. Rodot",
        ["J.-E. Rombaldi; O. Rodot",
         "Formulaire de maths : avec résumés de cours : Licence, prépas, CAPES",
         "", "", ""],
    ),
}


def repair_row(row: list[str], columns: int, rule: str) -> list[str]:
    extra = len(row) - columns
    if extra == 0:
        return row
    if extra < 0:
        return row + [""] * -extra
    if rule == "merge_into_last":
        return row[: columns - 1] + [",".join(row[columns - 1:])]
    if rule == "merge_into_title":
        tail = columns - 2
        return [row[0], ",".join(row[1: len(row) - tail])] + row[len(row) - tail:]
    if rule == "classify_middle":
        isbn, edition = [], []
        for value in row[4:-1]:
            if value:
                (isbn if value.startswith("ISBN") else edition).append(value)
        if len(isbn) > 1 or len(edition) > 1:
            raise ValueError(f"ambiguous middle values in {row}")
        return row[:4] + [isbn[0] if isbn else "", edition[0] if edition else "", row[-1]]
    raise ValueError(f"rule '{rule}' cannot repair {len(row)} fields into {columns}: {row}")


def main() -> None:
    sys.stdout.reconfigure(encoding="utf-8")
    TARGET.mkdir(exist_ok=True)
    report: list[str] = []

    for name, rule in RULES.items():
        text = (SOURCE / name).read_bytes().decode("utf-8-sig")
        reader = csv.reader(io.StringIO(text, newline=""))
        header = next(reader)
        rows = []
        report.append(f"##### {name}  (rule: {rule}, {len(header)} columns)")
        for number, row in enumerate(reader, start=1):
            fixed = repair_row(row, len(header), rule)
            override = OVERRIDES.get((name, number))
            if override:
                expected_first, replacement = override
                if row[0] != expected_first:
                    raise ValueError(f"override for {name} row {number} no longer matches: {row}")
                fixed = replacement
                report.append(f"row {number}  (explicit override)")
            if fixed != row:
                if not override:
                    report.append(f"row {number}")
                report.append(f"   before ({len(row)}): {row}")
                report.append(f"   after  ({len(fixed)}): {fixed}")
            rows.append(fixed)
        with open(TARGET / name, "w", encoding="utf-8", newline="") as out:
            writer = csv.writer(out)
            writer.writerow(header)
            writer.writerows(rows)
        report.append("")

    (TARGET / "repair_report.txt").write_text("\n".join(report), encoding="utf-8")
    print("\n".join(report))
    print(f"Repaired copies written to {TARGET}")


if __name__ == "__main__":
    main()
