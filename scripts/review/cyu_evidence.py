"""Collect CYU catalogue links and local covers for review, with optional OCR."""
import argparse
import json
import subprocess
from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import unquote


class Guide(HTMLParser):
    def __init__(self, hosts):
        super().__init__()
        self.hosts = hosts
        self.link = None
        self.items = {}

    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        if tag == "a":
            self.link = attrs.get("href")
        if tag == "img" and self.link and attrs.get("alt") and attrs.get("src"):
            if any(host in self.link for host in self.hosts):
                self.items[attrs["alt"], self.link, attrs["src"]] = None

    def handle_endtag(self, tag):
        if tag == "a":
            self.link = None


def extract(*hosts):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("html", type=Path)
    parser.add_argument("--ocr", action="store_true")
    args = parser.parse_args()
    guide = Guide(hosts)
    guide.feed(args.html.read_text(encoding="utf-8"))
    for title, link, src in guide.items:
        cover = args.html.parent / unquote(src)
        if not cover.is_file():
            continue
        record = {"title": title, "catalogue": link, "cover": str(cover)}
        if args.ocr:
            result = subprocess.run(["tesseract", str(cover), "stdout", "--psm", "11"],
                                    capture_output=True, text=True)
            record.update(ocr=result.stdout.strip(), ocr_exit=result.returncode)
        print(json.dumps(record, ensure_ascii=False))
