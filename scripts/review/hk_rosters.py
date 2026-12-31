"""Generate the H&K contributor batches from the publisher rosters."""
import csv
from pathlib import Path

from metadata_sql import SHARED, write_pair


def row(*values):
    def literal(value):
        return str(value) if isinstance(value, int) else "'" + value.replace("'", "''") + "'"

    return "(" + ",".join(map(literal, values)) + ")"


def build(batch, step, authors, links):
    targets, credits = [], []
    source = Path(f"data/review/metadata/{batch:03}_hk_rosters.tsv")
    with source.open(encoding="utf-8", newline="") as stream:
        for record in csv.DictReader(stream, delimiter="\t"):
            book = int(record["book_id"])
            names = [name.split("|") for name in record["authors"].split(";")]
            original = ["Antoine", "BARRIER"]
            if names.count(original) != 1:
                raise ValueError(f"{book}: expected Antoine BARRIER exactly once")
            targets.append(row(book, record["title"], record["isbn"], int(record["year"]),
                               names.index(original) + 1))
            credits.extend(row(book, pos, first, last)
                           for pos, (first, last) in enumerate(names, 1))

    values = ",\n"
    sql = f"""BEGIN;
CREATE TEMP TABLE roster_target(id bigint PRIMARY KEY,title text,isbn text,year int,barrier_position int) ON COMMIT DROP;
INSERT INTO roster_target VALUES
{values.join(targets)};
CREATE TEMP TABLE roster_credit(id bigint,position int,first_name text,last_name text,PRIMARY KEY(id,position)) ON COMMIT DROP;
INSERT INTO roster_credit VALUES
{values.join(credits)};
{(SHARED / 'snapshot_authors_and_credits.inc').read_text(encoding='utf-8')}DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>{authors} OR (SELECT count(*) FROM book_author)<>{links} THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF NOT EXISTS(SELECT FROM authors WHERE author_id=67 AND first_name='Antoine' AND last_name='BARRIER' AND suffix IS NULL) THEN RAISE EXCEPTION 'Original authority changed'; END IF;
 IF EXISTS(SELECT FROM roster_target v LEFT JOIN book_record b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.isbn IS DISTINCT FROM v.isbn OR b.publication_year IS DISTINCT FROM v.year OR b.publisher IS DISTINCT FROM 'H&K' OR NOT b.additional_authors OR b.unresolved_authors IS NOT NULL OR (SELECT count(*) FROM book_author a WHERE a.book_id=v.id)<>1 OR NOT EXISTS(SELECT FROM book_author a WHERE a.book_id=v.id AND a.author_id=67 AND a.position=1)) THEN RAISE EXCEPTION 'Roster precondition failed'; END IF;
 IF EXISTS(SELECT FROM roster_credit v WHERE (SELECT count(*) FROM authors a WHERE a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL)>1) THEN RAISE EXCEPTION 'Exact-author ambiguity'; END IF;
END $$;
{(SHARED / 'apply_hk_roster.inc').read_text(encoding='utf-8')}COMMIT;
"""
    write_pair(f"sql/data/{step}_metadata_hk_rosters.sql", sql)
    print(len(targets), "records", len(credits), "total links")
