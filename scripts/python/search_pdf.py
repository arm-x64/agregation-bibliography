"""Search a PDF for terms and print the matching lines with their context.

Matching ignores case, accents, spaces and punctuation, because the library
list was extracted with words stuck together ("Agrégationinterne:Algèbre...").

Run without adding pypdf to the project:

    uv run --with pypdf python scripts/python/search_pdf.py <pdf> <term> [<term> ...]
"""

import argparse
import re
import sys
import unicodedata
from pathlib import Path

from pypdf import PdfReader


def normalise(text: str) -> str:
    decomposed = unicodedata.normalize("NFKD", text)
    letters = "".join(c for c in decomposed if not unicodedata.combining(c))
    return re.sub(r"[^a-z0-9]", "", letters.lower())


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("pdf", type=Path)
    parser.add_argument("terms", nargs="*", help="Terms to search for.")
    parser.add_argument("--context", type=int, default=2,
                        help="Lines shown before and after each match.")
    parser.add_argument("--info", action="store_true",
                        help="Only print the number of pages and characters.")
    args = parser.parse_args()

    # Make accents printable on a Windows console.
    sys.stdout.reconfigure(encoding="utf-8")

    reader = PdfReader(args.pdf)
    pages = [page.extract_text() or "" for page in reader.pages]

    if args.info:
        print(f"{args.pdf.name}: {len(pages)} pages, "
              f"{sum(len(p) for p in pages)} characters")
        return

    for term in args.terms:
        key = normalise(term)
        print(f"\n##### {term}")
        found = 0
        for page_number, text in enumerate(pages, start=1):
            lines = text.splitlines()
            for index, line in enumerate(lines):
                if key and key in normalise(line):
                    found += 1
                    start = max(0, index - args.context)
                    end = min(len(lines), index + args.context + 1)
                    print(f"--- page {page_number}, line {index + 1}")
                    for number in range(start, end):
                        marker = ">>" if number == index else "  "
                        print(f"{marker} {lines[number]}")
        if not found:
            print("(no match)")


if __name__ == "__main__":
    main()
