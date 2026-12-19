# scripts/import_csv.py

import argparse
import csv
import hashlib
import io
import json
import os
import sys
from pathlib import Path

import psycopg
from psycopg.types.json import Jsonb


def detect_delimiter(text: str) -> str:
    """Detect a common CSV delimiter, falling back to comma."""
    sample = text[:8192]

    try:
        return csv.Sniffer().sniff(
            sample,
            delimiters=",;\t|"
        ).delimiter
    except csv.Error:
        return ","


def read_csv_file(
    file_path: Path,
    encoding: str,
    delimiter: str | None
) -> tuple[list[str], list[dict[str, str]]]:
    """Read CSV data while preserving cell values as strings."""

    raw_bytes = file_path.read_bytes()
    text = raw_bytes.decode(encoding)

    if not text:
        raise ValueError("The CSV file is empty.")

    if delimiter is None:
        delimiter = detect_delimiter(text)

    reader = csv.reader(
        io.StringIO(text, newline=""),
        delimiter=delimiter
    )

    try:
        headers = next(reader)
    except StopIteration:
        raise ValueError("The CSV file has no header row.")

    if not headers:
        raise ValueError("The CSV header row is empty.")

    if any(header == "" for header in headers):
        raise ValueError("The CSV contains an empty column name.")

    if len(headers) != len(set(headers)):
        raise ValueError("The CSV contains duplicate column names.")

    rows = []

    for row_number, values in enumerate(reader, start=1):
        if not values:
            raise ValueError(
                f"Blank CSV row encountered near physical line "
                f"{reader.line_num}. Remove it or review the source file."
            )

        if len(values) != len(headers):
            raise ValueError(
                f"Malformed CSV row {row_number}, near physical line "
                f"{reader.line_num}: expected {len(headers)} columns, "
                f"found {len(values)}."
            )

        # Keep every cell exactly as read: including empty strings.
        rows.append(dict(zip(headers, values)))

    return headers, rows


def import_csv(
    file_path: Path,
    database_url: str,
    encoding: str,
    delimiter: str | None,
    description: str | None,
    allow_duplicate: bool = False
) -> tuple[str, int]:

    raw_bytes = file_path.read_bytes()
    checksum = hashlib.sha256(raw_bytes).hexdigest()

    headers, rows = read_csv_file(
        file_path=file_path,
        encoding=encoding,
        delimiter=delimiter
    )

    with psycopg.connect(database_url) as connection:
        with connection.transaction():

            if not allow_duplicate:
                already = connection.execute(
                    """
                    SELECT source_filename
                    FROM import_batch
                    WHERE file_checksum = %s OR source_filename = %s
                    LIMIT 1
                    """,
                    (checksum, file_path.name)
                ).fetchone()
                if already:
                    raise ValueError(
                        f"Already imported as '{already[0]}'. "
                        "Use --allow-duplicate to import it again."
                    )

            batch = connection.execute(
                """
                INSERT INTO import_batch (
                    source_filename,
                    source_format,
                    source_description,
                    file_checksum,
                    batch_status
                )
                VALUES (%s, 'CSV', %s, %s, 'PENDING')
                RETURNING batch_id
                """,
                (
                    file_path.name,
                    description,
                    checksum
                )
            ).fetchone()

            batch_id = batch[0]

            if rows:
                connection.cursor().executemany(
                    """
                    INSERT INTO import_row (
                        batch_id,
                        source_row_number,
                        raw_data
                    )
                    VALUES (%s, %s, %s)
                    """,
                    [
                        (batch_id, row_number, Jsonb(row))
                        for row_number, row in enumerate(rows, start=1)
                    ]
                )

            connection.execute(
                """
                UPDATE import_batch
                SET batch_status = 'IMPORTED'
                WHERE batch_id = %s
                """,
                (batch_id,)
            )

    return str(batch_id), len(rows)


def main():
    parser = argparse.ArgumentParser(
        description="Import a CSV file into the PostgreSQL staging tables."
    )

    parser.add_argument(
        "csv_file",
        type=Path,
        help="Path to the CSV file to import."
    )

    parser.add_argument(
        "--encoding",
        default="utf-8-sig",
        help="CSV file encoding (default: utf-8-sig)."
    )

    parser.add_argument(
        "--delimiter",
        default=None,
        help="CSV delimiter. If omitted, the script tries to detect it."
    )

    parser.add_argument(
        "--description",
        default=None,
        help="Optional description of the source file."
    )

    parser.add_argument(
        "--allow-duplicate",
        action="store_true",
        help="Import even if a file with the same checksum or name was already imported."
    )

    args = parser.parse_args()

    database_url = os.environ.get("DATABASE_URL")

    if not database_url:
        print(
            "Error: DATABASE_URL environment variable is not set.",
            file=sys.stderr
        )
        sys.exit(1)

    if not args.csv_file.is_file():
        print(
            f"Error: CSV file not found: {args.csv_file}",
            file=sys.stderr
        )
        sys.exit(1)

    try:
        batch_id, row_count = import_csv(
            file_path=args.csv_file,
            database_url=database_url,
            encoding=args.encoding,
            delimiter=args.delimiter,
            description=args.description,
            allow_duplicate=args.allow_duplicate
        )

        print("CSV import completed successfully.")
        print(f"File: {args.csv_file.name}")
        print(f"Rows imported: {row_count}")
        print(f"Batch ID: {batch_id}")

    except Exception as error:
        print(f"Import failed: {error}", file=sys.stderr)
        sys.exit(1)


if __name__ == "__main__":
    main()